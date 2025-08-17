//
//  ChartRange.swift
//  CryptoWallet
//

import Foundation

public enum ChartRange: String, CaseIterable, Identifiable {
    public var id: String { self.rawValue }
    
    case oneHour
    case eightHour
    case oneDay
    case oneWeek
    case oneMonth
    case sixMonth
    case oneYear
    
    var title: String {
        switch self {
        case .oneHour: "1h"
        case .eightHour: "8h"
        case .oneDay: "1d"
        case .oneWeek: "1w"
        case .oneMonth: "1m"
        case .sixMonth: "6m"
        case .oneYear: "1y"
        }
    }
}
