//
//  AnalyticsTabCoinTileView.swift
//  CryptoWallet
//

import SwiftUI

struct AnalyticsTabCoinTileView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 24) {
                createTile(.cryptoLogo2, "Bitcoin (BTC)", price: "75,62,502.14", percentageChange: "+3.2%")
                createTile(.cryptoLogo1, "Ether (ETH)", price: "1,79,102.50", percentageChange: "+1.6%")
                createTile(.cryptoLogo5, "Tron (TRX)", price: "62,502.14", percentageChange: "+4.2%")
                createTile(.cryptoLog3, "ShibaInu (SHIB)", price: "7,45,502.14", percentageChange: "-30.2%", isPositive: false)
                createTile(.cryptoLogo4, "Dogecoin (Doge)", price: "34,56,789.10", percentageChange: "-20.8%", isPositive: false)
            }
        }
    }
    
    private func createTile(_ image: ImageResource, _ coinName: String, price: String, percentageChange: String, isPositive: Bool = true) -> some View {
        VStack(alignment: .center, spacing: 0) {
            HStack(alignment: .center, spacing: 0) {
                Image(image)
                    .resizable()
                    .frame(width: 42, height: 42)
                Spacer()
                Text(coinName)
                    .font(.customFont(font: .geistMono, type: .regular, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA)
            }
            Spacer()
            HStack(spacing: 0) {
                Text("₹ ")
                    .font(.customFont(font: .interDisplay, type: .regular, size: .body))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.5))
                + Text("\(price)")
                    .font(.customFont(font: .interDisplay, type: .regular, size: .body))
                    .foregroundStyle(Color.colorFCFCFA)
                Spacer()
                Text(percentageChange)
                    .font(.customFont(font: .geistMono, type: .medium, size: .subheadline))
                    .foregroundStyle(isPositive ? Color.color11C17B : Color.red)
            }
        }
        .padding(16)
        .frame(height: 118)
        .frame(minWidth: 200)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(Color.gray.opacity(0.4), lineWidth: 1)
        )
    }
}
