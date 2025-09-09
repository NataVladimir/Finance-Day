//
//  HistoryViewController.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import UIKit

protocol HistoryDisplayLogic: AnyObject {
    func displaySomething(viewModel: History.Something.ViewModel)
}

class HistoryViewController: UITableViewController, HistoryDisplayLogic {
    private let interactor: HistoryBusinessLogic
    private let router: HistoryRoutingLogic
    
    init(interactor: HistoryBusinessLogic, router: HistoryRoutingLogic){
        self.interactor = interactor
        self.router = router
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .red
        doSomething()
    }
    
    func doSomething() {
        let request = History.Something.Request()
        interactor.doSomething(request: request)
    }
    
    func displaySomething(viewModel: History.Something.ViewModel) {
        //nameTextField.text = viewModel.name
    }
}
