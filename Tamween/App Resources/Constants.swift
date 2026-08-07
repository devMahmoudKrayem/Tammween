

import Foundation
import UIKit

class Constants {
    
    static let appFontRegular = UIFont(name: "DINNextLTArabic-Regular", size: 20)
    static let appPrimaryColor  = UIColor(named: "primary_color")
    static let BlackColor =  UIColor(named: "black_color")
    static let Categories_default = UIColor(named: "Categories_default")
    static let eyeShow = UIImage(named: "ic_eye_enabled")
    static let eyeHide = UIImage(named: "ic_eye")

    static func appFont(_ size: CGFloat) -> UIFont {
        UIFont(name: "DINNextLTArabic-Regular", size: size) ?? .systemFont(ofSize: size)
    }

    static func appFontBold(_ size: CGFloat) -> UIFont {
        UIFont(name: "DINNextLTArabic-Bold", size: size) ?? .boldSystemFont(ofSize: size)
    }

    static var disclosureChevron: UIImage? { chevron(pointingRight: false) }

    static var backChevron: UIImage? { chevron(pointingRight: true) }


    private static func chevron(pointingRight: Bool) -> UIImage? {
        let image = UIImage(named: "ic_row")
        return (pointingRight ? image : image?.withHorizontallyFlippedOrientation())?
            .withRenderingMode(.alwaysTemplate)
    }
 }
