
import UIKit

class SuccessResetPwdVC: UIViewController {


    override func viewDidLoad() {
        super.viewDidLoad()

   
    }
    
    @IBAction func btn_login(_ sender: Any) {
        let st = UIStoryboard(name: "Registration", bundle: nil)
        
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
