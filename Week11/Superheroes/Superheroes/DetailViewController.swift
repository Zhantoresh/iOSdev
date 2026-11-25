import UIKit


final class DetailViewController: UIViewController {
    
    var hero: Hero?

    // MARK: - Outlets: шапка

    @IBOutlet private weak var heroImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var alignmentBadgeLabel: UILabel!
    @IBOutlet private weak var publisherLabel: UILabel!
    @IBOutlet private weak var sectionControl: UISegmentedControl!

    // MARK: - Outlets: карточки

    @IBOutlet private weak var statsCard: UIView!
    @IBOutlet private weak var appearanceCard: UIView!
    @IBOutlet private weak var bioCard: UIView!

    // MARK: - Outlets: Stats

    @IBOutlet private weak var intelligenceValueLabel: UILabel!
    @IBOutlet private weak var intelligenceBar: UIProgressView!
    @IBOutlet private weak var strengthValueLabel: UILabel!
    @IBOutlet private weak var strengthBar: UIProgressView!
    @IBOutlet private weak var speedValueLabel: UILabel!
    @IBOutlet private weak var speedBar: UIProgressView!
    @IBOutlet private weak var durabilityValueLabel: UILabel!
    @IBOutlet private weak var durabilityBar: UIProgressView!
    @IBOutlet private weak var powerValueLabel: UILabel!
    @IBOutlet private weak var powerBar: UIProgressView!
    @IBOutlet private weak var combatValueLabel: UILabel!
    @IBOutlet private weak var combatBar: UIProgressView!

    // MARK: - Outlets: Appearance

    @IBOutlet private weak var raceLabel: UILabel!
    @IBOutlet private weak var heightLabel: UILabel!
    @IBOutlet private weak var weightLabel: UILabel!
    @IBOutlet private weak var eyeColorLabel: UILabel!

    // MARK: - Outlets: Bio

    @IBOutlet private weak var fullNameLabel: UILabel!
    @IBOutlet private weak var placeOfBirthLabel: UILabel!
    @IBOutlet private weak var firstAppearanceLabel: UILabel!

    // MARK: - State

    private let service: HeroServicing = HeroService()
    private var imageTask: URLSessionDataTask?

    
    private struct StatRow {
        let bar: UIProgressView
        let valueLabel: UILabel
        let value: Int?
        let color: UIColor
    }

    private var statRows: [StatRow] {
        guard let stats = hero?.powerstats else { return [] }
        return [
            StatRow(bar: intelligenceBar, valueLabel: intelligenceValueLabel, value: stats.intelligence, color: .systemBlue),
            StatRow(bar: strengthBar, valueLabel: strengthValueLabel, value: stats.strength, color: .systemRed),
            StatRow(bar: speedBar, valueLabel: speedValueLabel, value: stats.speed, color: .systemYellow),
            StatRow(bar: durabilityBar, valueLabel: durabilityValueLabel, value: stats.durability, color: .systemGreen),
            StatRow(bar: powerBar, valueLabel: powerValueLabel, value: stats.power, color: .systemPurple),
            StatRow(bar: combatBar, valueLabel: combatValueLabel, value: stats.combat, color: .systemOrange)
        ]
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let hero else { return }

        title = hero.name
        fillHeader(with: hero)
        fillStats()
        fillAppearance(with: hero)
        fillBio(with: hero)
        showSection(at: 0, animated: false)
        loadImage(from: hero.imageURL)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        animateStats()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        imageTask?.cancel()
    }

    // MARK: - Actions

    @IBAction private func sectionChanged(_ sender: UISegmentedControl) {
        showSection(at: sender.selectedSegmentIndex, animated: true)
    }

    // MARK: - Filling

    private func fillHeader(with hero: Hero) {
        nameLabel.text = hero.name
        publisherLabel.text = hero.publisherText

        alignmentBadgeLabel.text = hero.alignmentText
        switch hero.biography.alignment?.lowercased() {
        case "good": alignmentBadgeLabel.backgroundColor = .systemGreen
        case "bad": alignmentBadgeLabel.backgroundColor = .systemRed
        case "neutral": alignmentBadgeLabel.backgroundColor = .systemGray
        default: alignmentBadgeLabel.backgroundColor = .systemGray2
        }
    }

    private func fillStats() {
        for row in statRows {
            row.valueLabel.text = row.value.map(String.init) ?? Hero.unknownText
            row.bar.progressTintColor = row.color
            row.bar.trackTintColor = .systemGray5
            row.bar.setProgress(0, animated: false)
        }
    }

    private func fillAppearance(with hero: Hero) {
        raceLabel.text = hero.raceText
        heightLabel.text = hero.heightText
        weightLabel.text = hero.weightText
        eyeColorLabel.text = hero.eyeColorText
    }

    private func fillBio(with hero: Hero) {
        fullNameLabel.text = hero.fullNameText
        placeOfBirthLabel.text = hero.placeOfBirthText
        firstAppearanceLabel.text = hero.firstAppearanceText
    }

    // MARK: - Interactivity

   
    private func showSection(at index: Int, animated: Bool) {
        let cards: [UIView] = [statsCard, appearanceCard, bioCard]

        let changes = {
            for (cardIndex, card) in cards.enumerated() {
                let shouldHide = cardIndex != index
                
                if card.isHidden != shouldHide {
                    card.isHidden = shouldHide
                }
                card.alpha = shouldHide ? 0 : 1
            }
            self.view.layoutIfNeeded()
        }

        if animated {
            UIView.animate(withDuration: 0.3, animations: changes)
        } else {
            changes()
        }

        if index == 0 && animated {
            animateStats()
        }
    }

        private func animateStats() {
        let rows = statRows
        rows.forEach { $0.bar.setProgress(0, animated: false) }
        view.layoutIfNeeded()

        for (index, row) in rows.enumerated() {
            let value = min(max(row.value ?? 0, 0), 100)
            let progress = Float(value) / 100
            UIView.animate(withDuration: 0.8, delay: 0.08 * Double(index), options: .curveEaseOut) {
                row.bar.setProgress(progress, animated: true)
                row.bar.layoutIfNeeded()
            }
        }
    }

    // MARK: - Image

    
    private func loadImage(from url: URL?) {
        heroImageView.contentMode = .center
        heroImageView.tintColor = .tertiaryLabel
        heroImageView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 64)
        heroImageView.image = UIImage(systemName: "person.crop.rectangle")

        guard let url else { return }

        imageTask = service.fetchImageData(from: url) { [weak self] data in
            
            guard let data, let image = UIImage(data: data) else { return }

            
            DispatchQueue.main.async {
                guard let self else { return }
                self.heroImageView.contentMode = .scaleAspectFill
                UIView.transition(with: self.heroImageView, duration: 0.3, options: .transitionCrossDissolve) {
                    self.heroImageView.image = image
                }
            }
        }
    }
}
