//
//  RecordView.swift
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
            
            TransactionRow(icon: "arrow.down", title: "Deposit", date: "12 Aug", amount: "+₹20,000", amountColor: .green)
            TransactionRow(icon: "arrow.up", title: "Withdraw", date: "10 Aug", amount: "-₹5,000", amountColor: .red)
            TransactionRow(icon: "arrow.left.arrow.right", title: "Exchange", date: "5 Aug", amount: "-₹15,000", amountColor: .orange)
            
            Spacer()
        }
        .padding()
        .background(Color.black.edgesIgnoringSafeArea(.all))
    }
}
