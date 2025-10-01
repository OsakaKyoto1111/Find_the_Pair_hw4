import UIKit

class MainViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Find Pair"
    }

    @IBAction func level1Tapped(_ sender: UIButton) {
        openGame(level: 1)
    }

    @IBAction func level2Tapped(_ sender: UIButton) {
        openGame(level: 2)
    }

    @IBAction func level3Tapped(_ sender: UIButton) {
        openGame(level: 3)
    }

    private func openGame(level: Int) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let vc = storyboard.instantiateViewController(withIdentifier: "GameViewController") as? GameViewController else { return }
        vc.selectedLevel = level
        navigationController?.pushViewController(vc, animated: true)
    }
}
