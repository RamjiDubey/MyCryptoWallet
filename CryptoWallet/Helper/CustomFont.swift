//
//  CustomFont.swift
//  CryptoWallet
//

import SwiftUI

extension Font {
    static func customFont(font: CustomFont.Name,
                           type: CustomFont.Weight,
                           size: CustomFont.Size) -> Font {
        
        let fontName: String = font.rawValue + type.rawValue
        
        return Font.custom(fontName, size: size.rawValue)
    }
}

struct CustomFont {
    
    enum Name: String {
        case interDisplay = "InterDisplay"
        case geistMono = "GeistMono"
    }
    
    enum Weight: String {
        case bold = "-Bold"
        case semibold = "-SemiBold"
        case medium = "-Medium"
        case regular = "-Regular"
    }
    
    enum Size: CGFloat {
        case extraLargeTitle = 40
        case extraLargeTitle2 = 36
        case largeTitle = 32
        case title = 20
        case body = 16
        case callout = 14
        case subheadline = 12
        case footnote = 10
    }
}
