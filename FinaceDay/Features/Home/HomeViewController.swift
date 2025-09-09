//
//  HomeViewController.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import UIKit

protocol HomeDisplayLogic: AnyObject {
    func displaySomething(viewModel: Home.Something.ViewModel)
}

class HomeViewController: UIViewController, HomeDisplayLogic {
    private let interactor: HomeBusinessLogic
    private let router: HomeDataPassing
    
    init(interactor: HomeBusinessLogic, router: HomeDataPassing) {
        self.interactor = interactor
        self.router = router
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .blue
        doSomething()
    }
    
    func doSomething() {
        let request = Home.Something.Request()
        interactor.doSomething(request: request)
    }
    
    func displaySomething(viewModel: Home.Something.ViewModel) {
        //nameTextField.text = viewModel.name
    }
}
