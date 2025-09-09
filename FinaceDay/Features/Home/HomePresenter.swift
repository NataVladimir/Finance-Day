//
//  HomePresenter.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import UIKit

protocol HomePresentationLogic {
  func presentSomething(response: Home.Something.Response)
}

class HomePresenter: HomePresentationLogic {
  weak var viewController: HomeDisplayLogic?
  
  func presentSomething(response: Home.Something.Response) {
    let viewModel = Home.Something.ViewModel()
    viewController?.displaySomething(viewModel: viewModel)
  }
}
