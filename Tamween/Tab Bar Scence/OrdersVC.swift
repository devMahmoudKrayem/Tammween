

import UIKit
import IBAnimatable

class OrdersVC: UIViewController {

    private enum OrdersTab {
        case current
        case completed

        var emptyImageName: String {
            switch self {
            case .current:   return "img_emptyCart"
            case .completed: return "img_empty_cart"
            }
        }

        var emptyTitle: String {
            switch self {
            case .current:   return "لا يوجد طلبات حالية"
            case .completed: return "لا توجد طلبات مكتملة"
            }
        }

        var emptySubTitle: String {
            switch self {
            case .current:   return "ابدأ التسوق و الطلب الان"
            case .completed: return "سيتم عرض الطلبات المكتملة هنا"
            }
        }

        var actionTitle: String {
            switch self {
            case .current:   return "ابدأ التسوق الان"
            case .completed: return "تصفح المنتجات"
            }
        }
    }

    @IBOutlet weak var currentOrdersButton: UIButton!
    @IBOutlet weak var completedOrdersButton: UIButton!
    @IBOutlet weak var indicatorView: UIView!
    @IBOutlet var indicatorCurrentTabConstraint: NSLayoutConstraint!
    @IBOutlet var indicatorCompletedTabConstraint: NSLayoutConstraint!
    @IBOutlet weak var emptyOrdersImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var startShoppingButton: UIButton!

    private var selectedTab: OrdersTab = .current

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.isNavigationBarHidden = true
        applySelection(animated: false)
    }


    private func select(_ tab: OrdersTab) {
        guard tab != selectedTab else { return }
        selectedTab = tab
        applySelection(animated: true)
    }

    private func applySelection(animated: Bool) {
        moveIndicator(animated: animated)
        updateTabTitles()
        updateContent(animated: animated)
    }

    private func moveIndicator(animated: Bool) {
        let (constraintToActivate, constraintToDeactivate) = selectedTab == .current
            ? (indicatorCurrentTabConstraint!, indicatorCompletedTabConstraint!)
            : (indicatorCompletedTabConstraint!, indicatorCurrentTabConstraint!)

        constraintToDeactivate.isActive = false
        constraintToActivate.isActive = true

        guard animated else {
            view.layoutIfNeeded()
            return
        }

        UIView.animate(withDuration: 0.3,
                       delay: 0,
                       usingSpringWithDamping: 0.9,
                       initialSpringVelocity: 0,
                       options: [.curveEaseInOut, .beginFromCurrentState]) {
            self.view.layoutIfNeeded()
        }
    }

    private func updateTabTitles() {
        let selectedButton = selectedTab == .current ? currentOrdersButton : completedOrdersButton
        let deselectedButton = selectedTab == .current ? completedOrdersButton : currentOrdersButton
        let deselectedColor = UIColor(named: "8D979EColor") ?? .lightGray

        selectedButton?.setTitleColor(Constants.appPrimaryColor, for: .normal)
        selectedButton?.titleLabel?.font = Constants.appFontBold(16)

        deselectedButton?.setTitleColor(deselectedColor, for: .normal)
        deselectedButton?.titleLabel?.font = Constants.appFont(16)
    }

    private func updateContent(animated: Bool) {
        let tab = selectedTab

        titleLabel.text = tab.emptyTitle
        subTitleLabel.text = tab.emptySubTitle


        var configuration = startShoppingButton.configuration ?? .plain()
        configuration.attributedTitle = AttributedString(
            tab.actionTitle,
            attributes: AttributeContainer([.font: Constants.appFont(16)])
        )
        startShoppingButton.configuration = configuration

        let image = UIImage(named: tab.emptyImageName)
        guard animated else {
            emptyOrdersImageView.image = image
            return
        }
        UIView.transition(with: emptyOrdersImageView,
                          duration: 0.25,
                          options: .transitionCrossDissolve) {
            self.emptyOrdersImageView.image = image
        }
    }


    @IBAction func currentOrdersTapped(_ sender: UIButton) {
        select(.current)
    }

    @IBAction func completedOrdersTapped(_ sender: UIButton) {
        select(.completed)
    }

    @IBAction func startShoppingButtonTapped(_ sender: UIButton) {
        self.tabBarController?.selectedIndex = 0
    }
}
