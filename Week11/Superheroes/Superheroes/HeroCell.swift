import UIKit


final class HeroCell: UITableViewCell {
    @IBOutlet private weak var cardView: UIView!
    @IBOutlet private weak var genderImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!


    func configure(with hero: Hero) {
        nameLabel.text = hero.name

        switch hero.gender {
        case .male:
            genderImageView.image = UIImage(systemName: "m.circle.fill")
            genderImageView.tintColor = .systemBlue
            genderImageView.accessibilityLabel = "Male"
        case .female:
            genderImageView.image = UIImage(systemName: "f.circle.fill")
            genderImageView.tintColor = .systemPink
            genderImageView.accessibilityLabel = "Female"
        case .unknown:
            genderImageView.image = UIImage(systemName: "questionmark.circle.fill")
            genderImageView.tintColor = .systemGray
            genderImageView.accessibilityLabel = "Unknown gender"
        }
    }


    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)

        UIView.animate(
            withDuration: 0.3,
            delay: 0,
            usingSpringWithDamping: 0.6,
            initialSpringVelocity: 0,
            options: [.allowUserInteraction, .beginFromCurrentState]
        ) {
            self.cardView.transform = highlighted ? CGAffineTransform(scaleX: 0.96, y: 0.96) : .identity
            self.cardView.backgroundColor = highlighted ? .systemGray4 : .secondarySystemBackground
        }
    }


    override func prepareForReuse() {
        super.prepareForReuse()
        cardView.transform = .identity
        cardView.backgroundColor = .secondarySystemBackground
    }
}
