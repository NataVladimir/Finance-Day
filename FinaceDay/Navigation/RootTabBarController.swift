//
//  RootTabBarController.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import UIKit

class RootTabBarController: UITabBarController {
    
    private var lastSelectedIndex: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tabBar.isTranslucent = false
    }
}

extension UITabBarControllerDelegate {
    
}
