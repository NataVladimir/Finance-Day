//
//  ProfileFactory.swift
//  FinaceDay
//
//  Created by Natã Campos on 04/09/25.
//

import UIKit

enum ProfileFactory {
    static func makeProfile() -> ProfileViewController {
        let presenter = ProfilePresenter()
        let worker = ProfileWorker()
        let interactor = ProfileInteractor(presenter: presenter, worker: worker)
        let router = ProfileRouter()
        let viewController = ProfileViewController(interactor: interactor, router: router)
        return viewController
    }
}
