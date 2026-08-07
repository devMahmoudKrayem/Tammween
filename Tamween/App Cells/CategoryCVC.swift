

import UIKit

class CategoryCVC: UICollectionViewCell {
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var cat_name_lbl: UILabel!
    @IBOutlet weak var cat_imgV: UIImageView!
    
    
    
    func setUpCategoryCell (name:String, imageName:String) {
        cat_name_lbl.text = name
        cat_imgV.image = UIImage(named: imageName)
    
    
    }
    
        
    override var isSelected: Bool {
        
        
        didSet {
            containerView.backgroundColor = Constants.appPrimaryColor
            cat_imgV.tintColor = .white
            
        }
    }
    
 
}
