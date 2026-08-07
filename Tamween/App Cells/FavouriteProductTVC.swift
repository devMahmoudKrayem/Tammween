

import UIKit
import IBAnimatable

class FavouriteProductTVC: UITableViewCell {

    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var favButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var oldPriceLabel: UILabel!
    @IBOutlet weak var addToCartButton: UIButton!

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    func configure(title: String, weight: String, price: String, oldPrice: String, imageName: String) {
        titleLabel.text = title
        weightLabel.text = weight
        priceLabel.text = "\(price) ريال"
        
        let attributeString: NSMutableAttributedString = NSMutableAttributedString(string: "\(oldPrice) ريال")
        attributeString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: 2, range: NSRange(location: 0, length: attributeString.length))
        oldPriceLabel.attributedText = attributeString
        
        if let img = UIImage(named: imageName) {
            productImageView.image = img
        } else {
            productImageView.image = UIImage(named: "pngwing")
        }
    }
}
