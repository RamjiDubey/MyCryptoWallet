//
//  HostingController.swift
//  CryptoWallet
//

import SwiftUI
import Combine

class HostingController<RootView: View>: UIHostingController<RootView> {
    
    override var prefersHomeIndicatorAutoHidden: Bool {
        true
    }
    
    override init(rootView: RootView) {
        super.init(rootView: rootView)
    }
    
    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.isNavigationBarHidden = true
    }
}
