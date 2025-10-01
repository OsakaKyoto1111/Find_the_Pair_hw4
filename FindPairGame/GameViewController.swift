import UIKit

class GameViewController: UIViewController {
    var selectedLevel: Int = 1
    
    private var gridSize: (rows: Int, cols: Int) {
        switch selectedLevel {
        case 1: return (2, 2)
        case 2: return (2, 4)
        default: return (4, 4)
        }
    }
    
    private var emojis = ["🐶","🐱","🐭","🐹","🐰","🦊","🐻","🐼","🐨","🐯","🦁","🐮","🐷","🐸","🐵","🐔"]
    private var cards: [String] = []
    private var buttons: [UIButton] = []
    private var openedIndices: [Int] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Level \(selectedLevel)"
        
        setupGame()
    }
    
    private func setupGame() {
        let (rows, cols) = gridSize
        let total = rows * cols
        
        let chosen = Array(emojis.shuffled().prefix(total/2))
        cards = (chosen + chosen).shuffled()
        
        let grid = UIStackView()
        grid.axis = .vertical
        grid.spacing = 10
        grid.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(grid)
        
        NSLayoutConstraint.activate([
            grid.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            grid.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        for r in 0..<rows {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 10
            grid.addArrangedSubview(rowStack)
            
            for c in 0..<cols {
                let index = r * cols + c
                let button = UIButton(type: .system)
                button.tag = index
                button.setTitle("❓", for: .normal)
                button.titleLabel?.font = .systemFont(ofSize: 40)
                button.widthAnchor.constraint(equalToConstant: 70).isActive = true
                button.heightAnchor.constraint(equalToConstant: 70).isActive = true
                button.addTarget(self, action: #selector(cardTapped), for: .touchUpInside)
                rowStack.addArrangedSubview(button)
                buttons.append(button)
            }
        }
    }
    
    @objc private func cardTapped(_ sender: UIButton) {
        let index = sender.tag
        
        guard sender.currentTitle == "❓" else { return }
        
        sender.setTitle(cards[index], for: .normal)
        openedIndices.append(index)
        
        if openedIndices.count == 3 {
            let first = openedIndices[0]
            let second = openedIndices[1]
            
            if cards[first] != cards[second] {
                buttons[first].setTitle("❓", for: .normal)
                buttons[second].setTitle("❓", for: .normal)
            }
            
            openedIndices = [openedIndices[2]]
        }
        
        checkWin()
    }
    
    private func checkMatch() {
        let first = openedIndices[0]
        let second = openedIndices[1]
        
        if cards[first] == cards[second] {
            openedIndices.removeAll()
            checkWin()
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.buttons[first].setTitle("❓", for: .normal)
                self.buttons[second].setTitle("❓", for: .normal)
                self.openedIndices.removeAll()
            }
        }
    }
    
    private func checkWin() {
        let allOpened = buttons.allSatisfy { $0.currentTitle != "❓" }
        if allOpened {
            let alert = UIAlertController(
                title: "🎉 Победа!",
                message: "Ты открыл все пары 👏",
                preferredStyle: .alert
            )
            
            alert.addAction(UIAlertAction(title: "🔄 Рестарт", style: .default, handler: { _ in
                self.restartGame()
            }))
            
            alert.addAction(UIAlertAction(title: "⬅️ Назад", style: .cancel, handler: { _ in
                self.navigationController?.popViewController(animated: true)
            }))
            
            present(alert, animated: true)
        }
    }

    private func restartGame() {
        for button in buttons {
            button.removeFromSuperview()
        }
        buttons.removeAll()
        cards.removeAll()
        openedIndices.removeAll()
        
        setupGame()
    }
}
