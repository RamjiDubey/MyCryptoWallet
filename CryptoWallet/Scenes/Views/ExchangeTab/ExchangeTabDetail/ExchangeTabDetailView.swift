//
//  ExchangeTabDetailView.swift
//  CryptoWallet
//

import SwiftUI

struct ExchangeTabDetailView: View {
    @ObservedObject private(set) var viewModel: ExchangeTabDetailViewModel
    var body: some View {
        ZStack(alignment: .bottom) {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.black,
                    Color.black,
                    Color.black,
                    Color.black,
                    Color.black,
                    Color.color0F0A1E,
                    Color.color140F3C]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            VStack(spacing: 16) {
                backButton
                ScrollView(.vertical, showsIndicators: false) {
                    coinCard
                    swapButton
                    amountCard
                    exchangeButton
                    receiptView
                }
            }
            .padding(16)
        }
    }
    
    private var backButton: some View {
        HStack(alignment: .center) {
            Button {
                viewModel.backButtonTapped()
                HapticGenerator.generate(.heavy)
            } label: {
                Image(.caretLeftIcon)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .padding(EdgeInsets(top: 10, leading: 0, bottom: 10, trailing: 10))
            }
            .padding(.trailing, 12)
            
            Text("Exchange")
                .font(.customFont(font: .geistMono, type: .medium, size: .body))
                .foregroundStyle(Color.colorFFFFFF)
            Spacer()
        }
    }
    
    private var exchangeButton: some View {
        Button(action: {
            HapticGenerator.generate(.heavy)
        }) {
            Text("Exchange")
                .font(.customFont(font: .interDisplay, type: .semibold, size: .body))
                .foregroundColor(Color.colorFBFBFB)
                .padding(EdgeInsets(top: 16, leading: 0, bottom: 16, trailing: 0))
                .frame(maxWidth: .infinity)
                .background(Color.color1E4DDB)
                .cornerRadius(24)
        }
        .padding(.vertical)
    }
    
    private var coinCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .center, spacing: 16) {
                Image(.cryptoLogo1)
                    .resizable()
                    .frame(width: 42, height: 42)
                HStack(alignment: .center, spacing: 5) {
                    Text("ETH")
                        .font(.customFont(font: .geistMono, type: .regular, size: .title))
                        .foregroundStyle(Color.colorFCFCFA.opacity(0.8))
                    Image(.caretDownIcon)
                        .resizable()
                        .frame(width: 16, height: 16)
                }
                Spacer()
                Text("Send")
                    .font(.customFont(font: .geistMono, type: .regular, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.8))
            }
            
            Text("2.640")
                .font(.customFont(font: .interDisplay, type: .medium, size: .largeTitle))
                .foregroundStyle(Color.colorFCFCFA)
            
            HStack {
                Text("Balance")
                    .font(.customFont(font: .geistMono, type: .medium, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.4))
                Spacer()
                Text("10.254")
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.4))
            }
        }
        .padding(24)
        .background(Color.color151517)
        .cornerRadius(24, corners: [.topLeft, .topRight])
    }
    
    private var swapButton: some View {
        VStack {
            Button {
                HapticGenerator.generate(.heavy)
            } label: {
                Image(.arrowsDownUp)
                    .resizable()
                    .frame(width: 20, height: 20)
                    .padding(8)
                    .background {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.black)
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .strokeBorder(Color.gray.opacity(0.4), lineWidth: 1)
                    }
                    .padding(8)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.black)
                    }
            }
        }
        .zIndex(1)
        .padding(.top, -28)
        .padding(.bottom, -32)
    }
    
    private var amountCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .center, spacing: 16) {
                Image(.indRupeeIcon)
                    .resizable()
                    .frame(width: 40, height: 40)
                HStack(alignment: .center, spacing: 5) {
                    Text("INR")
                        .font(.customFont(font: .geistMono, type: .regular, size: .title))
                        .foregroundStyle(Color.colorFCFCFA.opacity(0.8))
                    Image(.caretDownIcon)
                        .resizable()
                        .frame(width: 16, height: 16)
                }
                Spacer()
                Text("Receive")
                    .font(.customFont(font: .geistMono, type: .regular, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.8))
            }
            
            Text("₹ 4,65,006.44")
                .font(.customFont(font: .interDisplay, type: .medium, size: .largeTitle))
                .foregroundStyle(Color.colorFCFCFA)
            
            HStack {
                Text("Balance")
                    .font(.customFont(font: .geistMono, type: .medium, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.4))
                Spacer()
                Text("4,35,804")
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.4))
            }
        }
        .padding(24)
        .background(Color.color151517)
        .cornerRadius(24, corners: [.bottomLeft, .bottomRight])
    }
    
    private var receiptView: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text("Rate")
                    .font(.customFont(font: .interDisplay, type: .regular, size: .callout))
                    .foregroundColor(Color.colorFCFCFA.opacity(0.64))
                Spacer()
                Text("1 ETH = ₹ 1,76,138.80")
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundColor(Color.colorFCFCFA.opacity(0.8))
            }
            HStack {
                Text("Spread")
                    .font(.customFont(font: .interDisplay, type: .regular, size: .callout))
                    .foregroundColor(Color.colorFCFCFA.opacity(0.64))
                Spacer()
                Text("0.2%")
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundColor(Color.colorFCFCFA.opacity(0.8))
            }
            HStack {
                Text("Gas fee")
                    .font(.customFont(font: .interDisplay, type: .regular, size: .callout))
                    .foregroundColor(Color.colorFCFCFA.opacity(0.64))
                Spacer()
                Text("₹ 422.73")
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundColor(Color.colorFCFCFA.opacity(0.8))
            }
            HStack {
                Text("You will recieve")
                    .font(.customFont(font: .interDisplay, type: .regular, size: .callout))
                    .foregroundColor(Color.colorFCFCFA.opacity(0.64))
                Spacer()
                Text("₹ 1,75,716.07")
                    .font(.customFont(font: .interDisplay, type: .medium, size: .body))
                    .foregroundColor(Color.colorFCFCFA)
            }
        }
        .padding(.top)
    }
}
