//
//  RecordTabView.swift
//  CryptoWallet
//

import SwiftUI

struct RecordTabView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Record Transactions")
                .foregroundColor(.white)
                .font(.headline)
                .padding(.top)
            TransactionRow(icon: .arrowDown, title: "Deposit", date: "20 March", coin: "", value: "+₹20,000")
            TransactionRow(icon: .arrowDown, title: "WithDrawn", date: "20 March", coin: "", value: "+₹20,000")
            TransactionRow(icon: .arrowDown, title: "Deposit", date: "20 March", coin: "", value: "+₹20,000")
            Spacer()
        }
        .padding()
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
