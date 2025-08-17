//
//  TransactionRow.swift
//  CryptoWallet
//

import SwiftUI

struct TransactionRow: View {
    var icon: ImageResource
    var title: String
    var date: String
    var coin: String
    var value: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(icon)
                .resizable()
                .frame(width: 24, height: 24)
                .padding(10)
                .background(Color.gray.opacity(0.4))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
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
