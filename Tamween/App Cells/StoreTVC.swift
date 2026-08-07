

import UIKit

class StoreTVC: UITableViewCell {

    @IBOutlet weak var rate_lbl: UILabel!
    @IBOutlet weak var storeName_lbl: UILabel!
    @IBOutlet weak var store_imgV: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    
    func setUpStore (store:Store) {
        
        rate_lbl.text = "\(store.rate)"
        storeName_lbl.text = store.name
        store_imgV.image = UIImage(named: store.imageName)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }

}
