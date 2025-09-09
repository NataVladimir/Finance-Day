//
//  AppCoordinator.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import UIKit

final class AppCoordinator {
    func start() -> UIViewController {
        let tab = RootTabBarController()

        let controllers = Tab.allCases.map { tabItem -> UINavigationController in
            let root = tabItem.rootViewController
            root.title = tabItem.title
            let nav = UINavigationController(rootViewController: root)
            nav.tabBarItem = UITabBarItem(
                title: tabItem.title,
                image: UIImage(systemName: tabItem.systemImage),
                tag: tabItem.tag
            )
            return nav
        }
        
        tab.viewControllers = controllers
        tab.selectedIndex = Tab.home.tag
        return tab
    }
}
