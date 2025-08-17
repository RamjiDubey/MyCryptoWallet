//
//  DateRangePickerView.swift
//  CryptoWallet
//

import SwiftUI

struct DateRangePickerView: View {
    let rangeTypes = ChartRange.allCases
    @Binding var selectedRange: ChartRange
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(self.rangeTypes) { dateRange in
                Button {
                    self.selectedRange = dateRange
                } label: {
                    Text(dateRange.title)
                        .foregroundStyle(dateRange == selectedRange ? .gray : .gray.opacity(0.5))
                        .font(.customFont(font: .interDisplay, type: .medium, size: .callout))
                }
                .padding(EdgeInsets(top: 10, leading: 13, bottom: 10, trailing: 13))
                .contentShape(Rectangle())
                .background {
                    if dateRange == selectedRange {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.gray.opacity(0.3))
                    }
                }
                
                if dateRange != self.rangeTypes.last {
                    Spacer()
                }
            }
        }
        .padding(.bottom)
    }
}
