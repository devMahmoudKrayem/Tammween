

import UIKit
import IBAnimatable

class AccountVC: UIViewController {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var notificationsSwitch: UISwitch!

    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.isNavigationBarHidden = true
    }


    @IBAction func notificationButtonTapped(_ sender: UIButton) {
    }

    @IBAction func accountDataTapped(_ sender: UIButton) {
    }

    @IBAction func changePasswordTapped(_ sender: UIButton) {
    }

    @IBAction func languageTapped(_ sender: UIButton) {
    }

    @IBAction func registerMerchantTapped(_ sender: UIButton) {
    }

    @IBAction func notificationsToggleChanged(_ sender: UISwitch) {
    }

    @IBAction func contactUsTapped(_ sender: UIButton) {
    }

    @IBAction func faqTapped(_ sender: UIButton) {
    }

    @IBAction func aboutAppTapped(_ sender: UIButton) {
    }

    @IBAction func termsTapped(_ sender: UIButton) {
    }

    @IBAction func logoutButtonTapped(_ sender: UIButton) {
        let st = UIStoryboard(name: "Registration", bundle: nil)
        if let vc = st.instantiateInitialViewController() {
            vc.modalPresentationStyle = .fullScreen
            self.present(vc, animated: true)
        }
    }
}
