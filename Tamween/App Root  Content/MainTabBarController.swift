

import UIKit

class MainTabBarController: UITabBarController , UITabBarControllerDelegate{

    
    private let indicator = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.delegate = self
        setUpTabAppearance()
        
        self.selectedIndex = 0
        setupTabBarIndicator()
       
        
        
    }
  
    
    private func setUpTabAppearance() {
       
      let appearance =  UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white

        appearance.stackedLayoutAppearance.normal.iconColor = #colorLiteral(red: 0.5921568627, green: 0.5921568627, blue: 0.5921568627, alpha: 1)
        appearance.stackedLayoutAppearance.normal.titleTextAttributes =
        [ .foregroundColor : #colorLiteral(red: 0.5921568627, green: 0.5921568627, blue: 0.5921568627, alpha: 1) ,
          .font: UIFont.systemFont(ofSize: 11)
        ]
        
        appearance.stackedLayoutAppearance.selected.iconColor = Constants.appPrimaryColor
        appearance.stackedLayoutAppearance.selected.titleTextAttributes =
        [ .foregroundColor : Constants.appPrimaryColor! ,
          .font: UIFont.systemFont(ofSize: 11)
        ]
                                                                  
        tabBar.standardAppearance = appearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = appearance
        }
        
        
        appearance.backgroundImage = UIImage()
        appearance.shadowImage = UIImage()
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().shadowImage = UIImage()

    }
    
    
    private func setupTabBarIndicator() {
        indicator.backgroundColor = Constants.appPrimaryColor
           indicator.layer.cornerRadius = 1.5
           tabBar.addSubview(indicator)
           updateIndicator(animated: false)
       }

       private func updateIndicator(animated: Bool) {
           guard let tabBarItems = tabBar.items else { return }
           let tabCount = CGFloat(tabBarItems.count)
           let tabWidth = tabBar.bounds.width / tabCount

           let x = tabWidth * CGFloat(selectedIndex)
           let y: CGFloat = 0
           let width = tabWidth
           let height: CGFloat = 3

           let targetFrame = CGRect(x: x, y: y, width: width, height: height)

           if animated {
               UIView.animate(withDuration: 0.3) {
                   self.indicator.frame = targetFrame
               }
           } else {
               self.indicator.frame = targetFrame
           }
       }

       func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
           updateIndicator(animated: true)
       }

}




