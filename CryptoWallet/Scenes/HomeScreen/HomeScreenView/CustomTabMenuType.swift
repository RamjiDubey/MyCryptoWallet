//
//  CustomTabMenuType.swift
//  CryptoWallet
//

import SwiftUI

enum CustomTabMenuType: CaseIterable {
    case analytics
    case exchange
    case addButton
    case record
    case wallet
}

extension CustomTabMenuType {
    var image: ImageResource {
        switch self {
        case .analytics: return .chartLineIcon
        case .exchange: return .arrowsCounterClockwiseIcon
        case .addButton: return .plusIcon
        case .record: return .projectorScreenChartIcon
        case .wallet: return .walletIcon
        }
    }
    
    var title: String {
        switch self {
        case .analytics: return "Analytics"
        case .exchange: return "Exchange"
        case .addButton: return ""
        case .record: return "Record"
        case .wallet: return "Wallet"
        }
    }
}
