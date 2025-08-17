//
//  AnalyticaTabTransactionView.swift
//  CryptoWallet
//

import SwiftUI

struct AnalyticcsTabTransactionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recent Transactions")
                .font(.customFont(font: .geistMono, type: .regular, size: .callout))
                .foregroundStyle(Color.colorFCFCFA.opacity(0.64))
            transactionCard(logo: .cryptoLogo2, date: "20 March", coin: "BTC", value: "+0.002126")
            transactionCard(logo: .cryptoLogo1, date: "16 April", coin: "BTC", value: "+0.002126")
            transactionCard(logo: .cryptoLog3, date: "18 April", coin: "BTC", value: "+0.002126")
            transactionCard(logo: .cryptoLogo4, date: "22 April", coin: "BTC", value: "+0.002126")
            transactionCard(logo: .cryptoLogo5, date: "2 May", coin: "BTC", value: "+0.002126")
            Spacer()
        }
        .padding(.top, 5)
    }
    
    private func transactionCard(logo: ImageResource, date: String, coin: String, value: String) -> some View {
        HStack(spacing: 8) {
            Image(logo)
                .resizable()
                .frame(width: 48, height: 48)
            VStack(alignment: .leading, spacing: 5) {
                Text("Receive")
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundStyle(Color.colorFFFFFF)
                Text(date)
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundStyle(Color.color6F6F6F)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 5) {
                Text(coin)
                    .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                    .foregroundStyle(Color.colorFFFFFF)
                Text(value)
                    .font(.customFont(font: .interDisplay, type: .medium, size: .body))
                    .foregroundStyle(Color.colorFFFFFF)
            }
        }
        .padding(20)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(24)
    }
}
