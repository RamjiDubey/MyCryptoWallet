//
//  ExchangeTabView.swift
//  CryptoWallet
//

import SwiftUI

enum ExchangeTabButtonsAction {
    case upArrow
    case plusIcon
    case downArrow
}

struct ExchangeTabView: View {
    let action: (ExchangeTabButtonsAction) -> Void
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 16) {
                GradientCard()
                    .padding(.top)
                buttonsView
                transactionsView
                Spacer()
            }
        }
        .padding(.horizontal)
        .padding(.top, SafeArea.safeAreaTop)
        .padding(.bottom, SafeArea.safeAreaBottom)
        .edgesIgnoringSafeArea(.all)
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
    
    private var buttonsView: some View {
        HStack(spacing: 16) {
            createButton(.arrowUp, type: .upArrow)
            createButton(.plusIcon, type: .plusIcon)
            createButton(.arrowDown, type: .downArrow)
        }
        .padding(.top, 16)
    }
    
    private var transactionsView: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .center) {
                Text("Transactions")
                    .foregroundColor(Color.colorFCFCFA.opacity(0.64))
                    .font(.customFont(font: .geistMono, type: .regular, size: .callout))
                Spacer()
                Text("Last 4 days")
                    .foregroundColor(Color.colorFCFCFA.opacity(0.80))
                    .font(.customFont(font: .interDisplay, type: .regular, size: .callout))
            }
            .padding(.bottom, 14)
            TransactionRow(icon: .arrowDown, title: "Receive", date: "20 March", coin: "BTC", value: "+0.002126")
            TransactionRow(icon: .arrowDown, title: "Receive", date: "21 March", coin: "ETH", value: "+0.003126")
            TransactionRow(icon: .arrowUp, title: "Sent", date: "20 March", coin: "LTC", value: "+0.002126")
            TransactionRow(icon: .arrowUp, title: "Sent", date: "24 March", coin: "RDX", value: "+0.002126")
            TransactionRow(icon: .arrowUp, title: "Sent", date: "24 March", coin: "LLM", value: "+0.002126")
            TransactionRow(icon: .arrowDown, title: "Receive", date: "20 March", coin: "INU", value: "+0.002126")
        }
        .padding(.top, 16)
    }
    
    private func createButton(_ image: ImageResource, type: ExchangeTabButtonsAction) -> some View {
        Button(action: {
            HapticGenerator.generate(.heavy)
            action(type)
        }) {
            Image(image)
                .resizable()
                .renderingMode(.template)
                .frame(width: 20, height: 20)
                .foregroundColor(.white)
                .padding()
                .background {
                    LinearGradient(colors: [Color.color1A191B,
                                            Color.color0E0E10],
                                   startPoint: .top,
                                   endPoint: .bottom)
                }
                .clipShape(Circle())
        }
    }
}
