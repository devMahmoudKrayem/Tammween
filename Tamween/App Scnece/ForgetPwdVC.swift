//
//  ForgetPwdVC.swift
//  Tamween
//
//  Created by Heba Lubbad on 02/06/2025.
//

import UIKit

class ForgetPwdVC: UIViewController {
  
  weak  var sourceVC :LoginVC?
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    @IBAction func dismissViewController(_ sender: Any) {
        self.dismiss(animated: true)
    }
    @IBAction func goToNextAction(_ sender: Any) {
        self.dismiss(animated: true, completion: {
            let st = UIStoryboard(name: "Registration", bundle: nil)
            let vc = st.instantiateViewController(withIdentifier: "SuccessResetPwdVC") as! SuccessResetPwdVC
            
            self.sourceVC?.navigationController?.pushViewController(vc, animated: true)
            
        })
         
            
         
        }
       
 

}
