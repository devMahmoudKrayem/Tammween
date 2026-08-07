
import UIKit
import ImageSlideshow
import CHIPageControl
class HomeVC: UIViewController {

  
    
   
    
    @IBOutlet weak var stores_tableView: UITableView!
    @IBOutlet weak var categoriesCollectionView: UICollectionView!
    @IBOutlet weak var pageControl: CHIPageControlJaloro!
    @IBOutlet weak var slider: ImageSlideshow!

    var selectedItem = 0
    
    let categories = ["All", "Vegetables", "Snacks", "Meat","Vegetables", "Snacks", "Meat"]
    let categories_img = ["ic_all", "broccoli", "food", "chicken", "broccoli", "food", "chicken"]
    
    let stores: [Store] = [
        Store(imageName: "store", name: "Fresh Market", rate: 4.5),
        Store(imageName: "store", name: "Daily Mart", rate: 4.2),
        Store(imageName: "store", name: "Green Basket", rate: 4.8),
        Store(imageName: "store", name: "Snack World", rate: 3.9),
        Store(imageName: "store", name: "Main Dich", rate: 3.9)
        
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
      
        setUpSlider ()
        categoriesCollectionView.reloadData()
      
        
      
    }
    
   
    
    private func setUpSlider () {
        slider.delegate = self
        let  input_items = [
            ImageSource(image: UIImage(named: "Instagold Banner")!),
            ImageSource(image: UIImage(named: "Instagold Banner")!),
            ImageSource(image: UIImage(named: "Instagold Banner")!),
            ImageSource(image: UIImage(named: "Instagold Banner")!)
       ]
        slider.setImageInputs(input_items)
        slider.activityIndicator = .none
        slider.slideshowInterval = 5
        slider.pageIndicator = nil
        pageControl.numberOfPages = input_items.count
        
    }
  
 
}



extension HomeVC : ImageSlideshowDelegate {
    
    func imageSlideshow(_ imageSlideshow: ImageSlideshow, didChangeCurrentPageTo page: Int) {
        pageControl.set(progress: page, animated: true)
    }
    
}


extension  HomeVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return stores.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "StoreTVC") as! StoreTVC
        cell.setUpStore(store: stores[indexPath.row])
        return cell
        
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 140
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let st = UIStoryboard(name: "Main", bundle: nil)
        let vc = st.instantiateViewController(identifier: "StoreDetailsVC")  as!  StoreDetailsVC
        vc.store = stores[indexPath.row]
        self.navigationController?.pushViewController(vc, animated: true)
      
    }
    
    
    
    
}
extension HomeVC :UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categories.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell
    {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryCell", for: indexPath) as! CategoryCVC
        let name = categories[indexPath.item]
        let img = categories_img[indexPath.item]
        cell.setUpCategoryCell(name: name, imageName: img)
        
        if selectedItem == indexPath.item {
            cell.cat_imgV.tintColor = .white
            cell.containerView.backgroundColor = Constants.appPrimaryColor
            
        }else {
            cell.cat_imgV.tintColor = Constants.BlackColor
            cell.containerView.backgroundColor = Constants.Categories_default
        }
        
        return cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedItem = indexPath.item
        
        for cell in categoriesCollectionView.visibleCells{
            
            let cell = cell as!  CategoryCVC
            cell.containerView.backgroundColor = Constants.Categories_default
            cell.cat_imgV.tintColor = Constants.BlackColor
        }
        let cell = collectionView.cellForItem(at: indexPath )as! CategoryCVC
        cell.containerView.backgroundColor = Constants.appPrimaryColor
        cell.cat_imgV.tintColor = .white
      
    }
   
    
}
