//
//  ExchangeTabDetailCoordinator.swift
//  CryptoWallet
//

import Combine
import UIKit

final class ExchangeTabDetailCoordinator: BaseCoordinator<Void> {
    private let navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        super.init()
    }
    
    override func start() -> AnyPublisher<Void, Never> {
        let viewModel = ExchangeTabDetailViewModel()
        let view = ExchangeTabDetailView(viewModel: viewModel)
        let controller = HostingController(rootView: view)
        navigationController.pushViewController(controller, animated: true)
        
        viewModel.backEvent
            .sink {[weak self] _ in
                self?.navigationController.popViewController(animated: true)
            }
            .store(in: &subscribers)
        
        return viewModel.backEvent.eraseToAnyPublisher()
    }
}
