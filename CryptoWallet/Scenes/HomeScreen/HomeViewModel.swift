//
//  HomeViewModel.swift
//  CryptoWallet
//

import Combine

enum HomeTabsViewAction {
    case exchangeTabPlusTapped
}

final class HomeViewModel: ObservableObject {
    let actionEvent = PassthroughSubject<HomeTabsViewAction, Never>()
    
    func viewActionEvent(_ action: HomeTabsViewAction) {
        self.actionEvent.send(action)
    }
}
