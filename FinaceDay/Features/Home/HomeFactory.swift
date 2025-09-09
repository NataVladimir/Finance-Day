//
//  HomeFactory.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import UIKit

enum HomeFactory {
    static func makeHome() -> UIViewController {
        let worker: HomeWorker = .init()
        let presenter = HomePresenter()
        let router = HomeRouter()
        let interactor = HomeInteractor(presenter: presenter, worker: worker)
        let home = HomeViewController(interactor: interactor, router: router)
        return home
    }
}
