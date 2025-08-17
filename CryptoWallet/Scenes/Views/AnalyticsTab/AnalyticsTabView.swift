//
//  PortfolioView.swift
//  CryptoWallet
//

import SwiftUI

struct AnalyticsTabView: View {
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 16) {
                AnalyticsTabHeaderView(amount: "₹ 1,57,342.05")
                AnalyticsTabChartView()
                AnalyticsTabCoinTileView()
                AnalyticcsTabTransactionView()
            }
        }
        .padding(.horizontal)
        .background(Color.black)
    }
}
