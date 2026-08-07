

import UIKit
import IBAnimatable

class StoreDetailsVC: UIViewController {

    private struct Category {
        let name: String
        let imageName: String?
    }

    private struct Product {
        let title: String
        let weight: String
        let price: String
        let oldPrice: String
        let imageName: String
        
        
    }

    @IBOutlet weak var storeNameLabel: UILabel!
    @IBOutlet weak var categoriesCollectionView: UICollectionView!
    @IBOutlet weak var tableView: UITableView!

    
    var store: Store?


    private let categories = [
        Category(name: "سناكس", imageName: "food"),
        Category(name: "الخضراوات", imageName: "broccoli"),
        Category(name: "الكل", imageName: nil)
    ]

    private let products: [Product] = Array(
        repeating: Product(title: "برتقال أبو ",
                           weight: "01 كجم",
                           price: "89.50",
                           oldPrice: "150.50",
                           imageName: "pngwing"),
        count: 6
    )

    private lazy var selectedCategoryIndex = categories.count - 1
    private var hasRevealedSelectedCategory = false

    override func viewDidLoad() {
        super.viewDidLoad()
        storeNameLabel.text = store?.name ?? "كارفور"
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.isNavigationBarHidden = true
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasRevealedSelectedCategory else { return }
        hasRevealedSelectedCategory = true
        categoriesCollectionView.scrollToItem(at: IndexPath(item: selectedCategoryIndex, section: 0),at: .centeredHorizontally,animated: false)
    }

    @IBAction func backButtonTapped(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }

    @IBAction func searchButtonTapped(_ sender: UIButton) {
    }

    @IBAction func storeInfoTapped(_ sender: UIButton) {
    }

    @IBAction func filterButtonTapped(_ sender: UIButton) {
    }
}


extension StoreDetailsVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categories.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "StoreCategoryCVC", for: indexPath) as! StoreCategoryCVC
        let category = categories[indexPath.item]
        cell.setUp(name: category.name,
                   imageName: category.imageName,
                   isActive: indexPath.item == selectedCategoryIndex)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let category = categories[indexPath.item]
        let width = StoreCategoryCVC.width(for: category.name, hasImage: category.imageName != nil)
        return CGSize(width: width, height: collectionView.bounds.height)
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard indexPath.item != selectedCategoryIndex else { return }
        selectedCategoryIndex = indexPath.item
        collectionView.reloadData()
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
        tableView.reloadData()
    }
}

extension StoreDetailsVC: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return products.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "FavouriteProductTVC", for: indexPath) as? FavouriteProductTVC else {
            return UITableViewCell()
        }
        let product = products[indexPath.row]
        cell.configure(title: product.title,
                       weight: product.weight,
                       price: product.price,
                       oldPrice: product.oldPrice,
                       imageName: product.imageName)
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 160
    }
}
