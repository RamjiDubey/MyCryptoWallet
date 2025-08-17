//
//  WalletTabView.swift
//  CryptoWallet
//

import SwiftUI

struct WalletTabView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("My Wallet")
                .foregroundColor(.white)
                .font(.headline)
                .padding(.top)
            AssetRow(name: "Bitcoin (BTC)", price: "0.054 BTC", change: "₹75,62,502.14")
            AssetRow(name: "Ethereum (ETH)", price: "1.2 ETH", change: "₹1,79,102.50")
            AssetRow(name: "Litecoin (LTC)", price: "10 LTC", change: "₹8,500.00")
            Spacer()
        }
        .padding()
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}

struct AssetRow: View {
    var name: String
    var price: String
    var change: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(name).foregroundColor(.white)
                Text(price).foregroundColor(.white.opacity(0.7))
            }
            Spacer()
            Text(change)
                .foregroundColor(.green)
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
    }
}
