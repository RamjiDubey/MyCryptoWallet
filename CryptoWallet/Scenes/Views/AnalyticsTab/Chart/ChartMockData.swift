//
//  ChartMockData.swift
//  CryptoWallet
//

import Foundation

struct TimeLine: Identifiable {
    let id = UUID()
    let date: Date
    let amount: Int
    
    static func mockData(_ range: ChartRange) -> [TimeLine] {
        let baseData: [TimeLine] = [
            .init(date: Date.from(year: 2024, month: 1, day: 1), amount: 55000),
            .init(date: Date.from(year: 2024, month: 2, day: 1), amount: 89000),
            .init(date: Date.from(year: 2024, month: 3, day: 1), amount: 64000),
            .init(date: Date.from(year: 2024, month: 4, day: 24), amount: 79000),
            .init(date: Date.from(year: 2024, month: 5, day: 24), amount: 130000),
            .init(date: Date.from(year: 2024, month: 6, day: 1), amount: 90000),
            .init(date: Date.from(year: 2024, month: 7, day: 1), amount: 88000)
        ]
        
        return baseData.map { data in
            var adjustedAmount = data.amount
            switch range {
            case .oneHour:
                adjustedAmount = Int(Double(adjustedAmount) * 1.2)
            case .eightHour:
                adjustedAmount = Int(Double(adjustedAmount) * 1.5)
            case .oneDay:
                adjustedAmount = Int(Double(adjustedAmount) * 1.8)
            case .oneWeek:
                adjustedAmount = Int(Double(adjustedAmount) * 2.1)
            case .oneMonth:
                adjustedAmount = Int(Double(adjustedAmount) * 2.4)
            case .sixMonth:
                adjustedAmount = Int(Double(adjustedAmount) * 2.7)
            case .oneYear:
                adjustedAmount = Int(Double(adjustedAmount) * 3.0)
            }
            return TimeLine(date: data.date, amount: adjustedAmount)
        }
    }
}
