//
//  ExchangeTabDetailViewModel.swift
//  CryptoWallet
//

import Combine

final class ExchangeTabDetailViewModel: ObservableObject {
    let backEvent = PassthroughSubject<Void, Never>()
    
    func backButtonTapped() {
        backEvent.send()
    }
}
