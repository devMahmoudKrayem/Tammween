

import UIKit

class StoreCategoryCVC: UICollectionViewCell {

    static let horizontalPadding: CGFloat = 14
    static let iconSize: CGFloat = 20
    static let iconSpacing: CGFloat = 6

    @IBOutlet weak var containerStackView: UIStackView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var indicatorView: UIView!

    override func awakeFromNib() {
        super.awakeFromNib()
    
        containerStackView.semanticContentAttribute = .forceRightToLeft
    }

    func setUp(name: String, imageName: String?, isActive: Bool) {
        nameLabel.text = name

        if let imageName, let image = UIImage(named: imageName) {
            iconImageView.image = image.withRenderingMode(.alwaysTemplate)
            iconImageView.isHidden = false
        } else {
            iconImageView.image = nil
            iconImageView.isHidden = true
        }

        nameLabel.textColor = isActive ? Constants.appPrimaryColor : Constants.BlackColor
        nameLabel.font = isActive ? Constants.appFontBold(15) : Constants.appFont(15)
        iconImageView.tintColor = isActive ? Constants.appPrimaryColor : Constants.BlackColor
        indicatorView.isHidden = !isActive
    }


    static func width(for name: String, hasImage: Bool) -> CGFloat {
        let titleWidth = (name as NSString)
            .size(withAttributes: [.font: Constants.appFontBold(15)])
            .width
        let iconWidth = hasImage ? iconSize + iconSpacing : 0
        return ceil(titleWidth + iconWidth + horizontalPadding * 2)
    }
}
