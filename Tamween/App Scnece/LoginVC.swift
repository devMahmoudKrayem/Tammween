

import UIKit
import IBAnimatable

class LoginVC: UIViewController, UIAdaptivePresentationControllerDelegate {

    @IBOutlet weak var pwdMsgLbl: UILabel!
    @IBOutlet weak var eyePwdBtn: UIButton!
    @IBOutlet weak var pwdView: AnimatableView!
    @IBOutlet weak var pwdTF: AnimatableTextField!
    @IBOutlet weak var emailMobileView: AnimatableView!
    @IBOutlet weak var emailMobileTF: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        emailMobileTF.delegate = self
        pwdTF.delegate = self
    }
    
    
    @IBAction func forgetPwdAction(_ sender: Any) {
        let st = UIStoryboard(name: "Registration", bundle: nil)
        let vc = st.instantiateViewController(withIdentifier: "ForgetPwdVC") as! ForgetPwdVC
        
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        vc.sourceVC = self
        
        self.present(vc, animated: true)
    }
    
    
    @IBAction func showHidePwd(_ sender: Any) {
        
        pwdTF.isSecureTextEntry.toggle()
        
        eyePwdBtn.setImage(
            pwdTF.isSecureTextEntry ? Constants.eyeHide : Constants.eyeShow,
            for: .normal
        )
    }
    
    
    @IBAction func login_bt(_ sender: Any) {
        let st = UIStoryboard(name: "Main", bundle: nil)
        
        if let vc = st.instantiateInitialViewController() {
            
            if let window = self.view.window {
                
                window.rootViewController = vc
                
                UIView.transition(
                    with: window,
                    duration: 0.3,
                    options: .transitionCrossDissolve,
                    animations: nil,
                    completion: nil
                )
                
            } else {
                
                vc.modalPresentationStyle = .fullScreen
                self.present(vc, animated: true)
            }
        }
    }
        
    }




extension LoginVC: UITextFieldDelegate {
    
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
        switch textField {
            
        case emailMobileTF:
            
            emailMobileView.layer.borderColor = Constants.appPrimaryColor?.cgColor
            emailMobileView.layer.borderWidth = 1
            
        case pwdTF:
            
            pwdView.layer.borderColor = Constants.appPrimaryColor?.cgColor
            pwdView.layer.borderWidth = 1
            
        default:
            return
        }
    }
    
    
    
    func textFieldDidEndEditing(_ textField: UITextField, reason: UITextField.DidEndEditingReason) {
        
        switch textField {
            
        case emailMobileTF:
            
            emailMobileView.layer.borderWidth = 0
            
        case pwdTF:
            
            pwdView.layer.borderWidth = 0
            
        default:
            return
        }
    }
}
