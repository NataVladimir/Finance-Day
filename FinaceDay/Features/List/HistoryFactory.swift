//
//  HistoryFactory.swift
//  FinaceDay
//
//  Created by Natã Campos on 04/09/25.
//

import UIKit

enum HistoryFactory {
    static func makeHistory() -> UIViewController {
        let worker = HistoryWorker()
        let presenter = HistoryPresenter()
        let interactor = HistoryInteractor(presenter: presenter, worker: worker)
        let router = HistoryRouter()
        let viewController = HistoryViewController(interactor: interactor, router: router)
        return viewController
    }
}
