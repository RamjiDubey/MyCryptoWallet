//
//  HomeCoordinator.swift
//  CryptoWallet
//

import UIKit
import Combine

final class HomeCoordinator: BaseCoordinator<Void> {
    private let navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        super.init()
    }
    
    override func start() -> AnyPublisher<Void, Never> {
        let viewModel = HomeViewModel()
        let view = HomeScreenView(viewModel: viewModel)
        let controller = HostingController(rootView: view)
        navigationController.setViewControllers([controller], animated: true)
        
        viewModel.actionEvent.sink {[weak self] action in
            switch action {
            case .exchangeTabPlusTapped:
                self?.coordinatToExchangeTabDetailView()
            }
        }
        .store(in: &subscribers)
        
        return Empty<Void, Never>(completeImmediately: false).eraseToAnyPublisher()
    }
    
    private func coordinatToExchangeTabDetailView() {
        let coordinator = ExchangeTabDetailCoordinator(navigationController: navigationController)
        coordinate(to: coordinator)
            .sink(receiveValue: {})
            .store(in: &subscribers)
    }
}
