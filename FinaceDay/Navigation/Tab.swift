//
//  Tab.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import Foundation
import UIKit

enum Tab: CaseIterable {
    case home, lists, profile
    
    var title: String {
        switch self {
        case .home:
            return "Home"
        case .lists:
            return "Lists"
        case .profile:
            return "Profile"
        }
    }
    
    var systemImage: String {
        switch self {
        case .home:
            "house"
        case .lists:
            "list.bullet"
        case .profile:
            "person.circle"
        }
    }
    
    var tag: Int {
        switch self {
        case .home:
            return 0
        case .lists:
            return 1
        case .profile:
            return 2
        }
    }
    
    var rootViewController: UIViewController {
        switch self {
        case .home:
            return HomeFactory.makeHome()
        case .lists:
            return HistoryFactory.makeHistory()
        case .profile:
            return ProfileFactory.makeProfile()
        }
    }
}
