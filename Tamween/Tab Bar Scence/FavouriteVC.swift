

import UIKit

class FavouriteVC: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var searchTextField: UITextField!

    let favouriteProducts = [
        (title: "برتقال أبو", weight: "01 كجم", price: "89.50", oldPrice: "150.50", imageName: "pngwing"),
        (title: "برتقال أبو", weight: "01 كجم", price: "89.50", oldPrice: "150.50", imageName: "pngwing"),
        (title: "برتقال أبو", weight: "01 كجم", price: "89.50", oldPrice: "150.50", imageName: "pngwing"),
        (title: "برتقال أبو", weight: "01 كجم", price: "89.50", oldPrice: "150.50", imageName: "pngwing"),
        (title: "برتقال أبو", weight: "01 كجم", price: "89.50", oldPrice: "150.50", imageName: "pngwing"),
        (title: "برتقال أبو", weight: "01 كجم", price: "89.50", oldPrice: "150.50", imageName: "pngwing")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.isNavigationBarHidden = true
        TableView()
    }

    private func TableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
    }
}

extension FavouriteVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favouriteProducts.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "FavouriteProductTVC", for: indexPath) as? FavouriteProductTVC else {
            return UITableViewCell()
        }
        let item = favouriteProducts[indexPath.row]
        cell.configure(title: item.title, weight: item.weight, price: item.price, oldPrice: item.oldPrice, imageName: item.imageName)
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 160
    }
}
