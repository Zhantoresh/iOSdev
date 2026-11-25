import UIKit


final class ViewController: UIViewController {
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    private let service: HeroServicing = HeroService()
    private let cellIdentifier = "HeroCell"
    private let detailSegueIdentifier = "showDetail"
    private var heroes: [Hero] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        loadHeroes()
    }

    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let selectedIndexPath = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: selectedIndexPath, animated: animated)
        }
    }

    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)

        guard segue.identifier == detailSegueIdentifier,
              let detailViewController = segue.destination as? DetailViewController,
              let selectedIndexPath = tableView.indexPathForSelectedRow else {
            return
        }

        detailViewController.hero = heroes[selectedIndexPath.row]
    }

    // MARK: - Loading

    
    private func loadHeroes() {
        activityIndicator.startAnimating()

        service.fetchHeroes { [weak self] result in
            
            DispatchQueue.main.async {
                guard let self else { return }
                self.activityIndicator.stopAnimating()

                switch result {
                case .success(let heroes):
                    self.heroes = heroes
                    self.tableView.reloadData()
                case .failure(let error):
                    self.showError(error)
                }
            }
        }
    }

    
    private func showError(_ error: Error) {
        let alert = UIAlertController(
            title: "Couldn't load heroes",
            message: error.localizedDescription,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { [weak self] _ in
            self?.loadHeroes()
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDataSource

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        heroes.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as? HeroCell else {
            fatalError("Проверь Class и Identifier у прототипа HeroCell")
        }
        cell.configure(with: heroes[indexPath.row])
        return cell
    }
}
