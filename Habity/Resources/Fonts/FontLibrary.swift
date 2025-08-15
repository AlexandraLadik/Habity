//
//  FontLibrary.swift
//  Habity
//
//  Created by Александра Ладик on 15.08.2025.
//

import SwiftUI

    extension Font {
        static func ptSerif(fontWeight: Weight, size: Int) -> Font {
            return Font.custom(CustomFonts(weight: fontWeight).rawValue, size: CGFloat(size))
        }
        
        
        enum CustomFonts: String {
            case regular = "PTSerif-Regular"
            case bold = "PTSerif-Bold"
            
            init(weight: Font.Weight) {
                switch weight {
                case .regular:
                    self = .regular
                case .bold:
                    self = .bold
                default:
                    self = .regular
                }
            }
        }
        static var nameFont: Font = .ptSerif(fontWeight: .regular, size: 18)
        static var goalFont: Font = .ptSerif(fontWeight: .regular, size: 10)
        static var headerBig: Font = .ptSerif(fontWeight: .bold, size: 32)
        static var headerNormal: Font = .ptSerif(fontWeight: .bold, size: 18)
        static var dayFont: Font = .ptSerif(fontWeight: .regular, size: 14)
    }

