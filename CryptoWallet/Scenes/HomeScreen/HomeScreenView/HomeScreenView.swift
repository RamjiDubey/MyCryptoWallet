//
//  HomeScreenView.swift
//  CryptoWallet
//

import SwiftUI

struct HomeScreenView: View {
    @ObservedObject private(set) var viewModel: HomeViewModel
    @State private var selectedTab: CustomTabMenuType = .analytics
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                AnalyticsTabView()
                    .tag(CustomTabMenuType.analytics)
                
                ExchangeTabView(action: { action in
                    switch action {
                    case .plusIcon:
                        viewModel.viewActionEvent(.exchangeTabPlusTapped)
                    default: break
                    }
                })
                .tag(CustomTabMenuType.exchange)
                
                //PlusIconTabView()
                //  .tag(CustomTabMenuType.addButton)
                
                RecordTabView()
                    .tag(CustomTabMenuType.record)
                
                WalletTabView()
                    .tag(CustomTabMenuType.wallet)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            HeaderView()
            BottomNavTabBar(selectedTab: $selectedTab)
        }
        .edgesIgnoringSafeArea(.all)
        //.background(Color(.systemBackground))
        .background(Color.black)
    }
}
