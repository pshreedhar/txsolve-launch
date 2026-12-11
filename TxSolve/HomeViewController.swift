import UIKit
import WebKit

final class HomeViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "TxSolve Apps"
        view.backgroundColor = .systemBackground

        let heading = UILabel()
        heading.text = "TxSolve Apps"
        heading.font = .systemFont(ofSize: 30, weight: .bold)
        heading.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = "Choose an application"
        subtitle.textColor = .secondaryLabel
        subtitle.textAlignment = .center

        let stock = makeButton("StockRoI", UIColor(red: 0.09, green: 0.39, blue: 0.68, alpha: 1))
        stock.addTarget(self, action: #selector(openStock), for: .touchUpInside)
        let dp = makeButton("DeepPocket", UIColor(red: 0.12, green: 0.49, blue: 0.34, alpha: 1))
        dp.addTarget(self, action: #selector(openDP), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [heading, subtitle, stock, dp])
        stack.axis = .vertical
        stack.spacing = 22
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 28),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -28),
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stock.heightAnchor.constraint(equalToConstant: 62),
            dp.heightAnchor.constraint(equalToConstant: 62)
        ])
    }

    private func makeButton(_ title: String, _ color: UIColor) -> UIButton {
        let b = UIButton(type: .system)
        b.setTitle(title, for: .normal)
        b.setTitleColor(.white, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 20, weight: .semibold)
        b.backgroundColor = color
        b.layer.cornerRadius = 14
        return b
    }

    @objc private func openStock() {
        navigationController?.pushViewController(WebViewController(url: "https://www.txsolve.com/stockroi99", titleText: "StockRoI"), animated: true)
    }
    @objc private func openDP() {
        navigationController?.pushViewController(WebViewController(url: "https://www.txsolve.com/testdp", titleText: "DeepPocket"), animated: true)
    }
}
