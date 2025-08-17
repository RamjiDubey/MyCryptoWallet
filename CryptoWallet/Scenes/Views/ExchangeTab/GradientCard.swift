//
//  GradientCard.swift
//  CryptoWallet
//

import SwiftUI

struct GradientCard: View {
    let height = UIScreen.main.bounds.height / 4
    let width: CGFloat = UIScreen.main.bounds.width - 32
    let widthIncrement: CGFloat = 20
    let yOffset: CGFloat = 20
    @State private var data = [
        GradientCardDataModel(id: 0, title: "INR", amount: "1,57,342.05", subAmount: "₹ 1,342", percent: "+4.6%"),
        GradientCardDataModel(id: 1, title: "PNR", amount: "2,34,567.89", subAmount: "₹ 2,342", percent: "+1.2%"),
        GradientCardDataModel(id: 2, title: "DHR", amount: "4,56,789.10", subAmount: "₹ 6,789", percent: "+3.4%")]
    
    var body: some View {
        ZStack {
            ForEach(data.reversed()) { item in
                createCard(item)
            }
        }
        .padding(.bottom)
    }
    
    private func createCard(_ item: GradientCardDataModel) -> some View {
        ZStack(alignment: .center) {
            Image(item.image)
                .resizable()
                .cornerRadius(24)
            VStack(alignment: .center, spacing: 8) {
                Text(item.title)
                    .font(.customFont(font: .geistMono, type: .medium, size: .callout))
                    .foregroundStyle(Color.colorFCFCFA.opacity(0.8))
                    .padding(EdgeInsets(top: 8, leading: 10, bottom: 8, trailing: 10))
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.color222DEC.opacity(0.8))
                    }
                    .padding(.bottom, 10)
                Text(item.amount)
                    .font(.customFont(font: .interDisplay, type: .medium, size: .extraLargeTitle))
                    .foregroundStyle(Color.colorFCFCFA)
                HStack(alignment: .center, spacing: 20) {
                    Text(item.subAmount)
                        .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                        .foregroundStyle(Color.colorFAFADE.opacity(0.64))
                    Text(item.percent)
                        .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                        .foregroundStyle(Color.color11C17B)
                }
            }
        }
        .frame(width: width - CGFloat(item.id) * widthIncrement, height: height - CGFloat(item.id) * 10)
        .contentShape(Rectangle())
        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 4)
        .shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)
        .offset(y: CGFloat(item.id) * yOffset)
    }
}

struct GradientCardDataModel: Identifiable {
    var id: Int
    var title: String
    var amount: String
    var subAmount: String
    var percent: String
    var image: ImageResource = .backgroundImage1
}
