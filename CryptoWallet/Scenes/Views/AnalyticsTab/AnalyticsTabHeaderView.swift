//
//  AnalyticsTabHeaderView.swift
//  CryptoWallet
//

import SwiftUI

enum ToggleBalanceButton {
    case money
    case currencyBitCoins
    
    var image: ImageResource {
        switch self {
        case .currencyBitCoins: .currencyBtcIcon
        case .money: .moneyIcon
        }
    }
}

struct AnalyticsTabHeaderView: View {
    var amount: String
    @State private var selectedToggleButton: ToggleBalanceButton = .money
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Image(.background)
                .resizable()
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .center) {
                    HStack(spacing: 0) {
                        Text("Portfolio Value")
                            .font(.customFont(font: .geistMono, type: .regular, size: .callout))
                            .foregroundStyle(Color.colorFCFCFA)
                        Image(.caretRightIcon)
                            .resizable()
                            .frame(width: 16, height: 16)
                    }
                    Spacer()
                    HStack(spacing: 0) {
                        createButton(.money)
                        createButton(.currencyBitCoins)
                    }
                    .background(.gray.opacity(0.15))
                    .clipShape(Capsule())
                }
                Text(selectedToggleButton == .currencyBitCoins ? "0.015 BTC" : amount)
                    .foregroundColor(.white)
                    .font(.customFont(font: .interDisplay, type: .medium, size: .extraLargeTitle2))
            }
            .padding(.horizontal)
            .padding(.bottom, 24)
        }
    }
    
    private func createButton(_ type: ToggleBalanceButton) -> some View {
        Button {
            HapticGenerator.generate(.heavy)
            withAnimation(.easeInOut(duration: 1)) {
                selectedToggleButton = type
            }
        }label: {
            Image(type.image)
                .resizable()
                .renderingMode(.template)
                .foregroundStyle(selectedToggleButton == type ? .white : .gray)
                .frame(width: 18, height: 18)
                .padding(EdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16))
                .background(
                    Group {
                        if selectedToggleButton == type {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.black)
                        }
                    }
                )
                .clipShape(Capsule())
        }
    }
}
