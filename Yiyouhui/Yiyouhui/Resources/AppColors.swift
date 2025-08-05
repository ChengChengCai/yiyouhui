//
//  AppColors.swift
//  Yiyouhui
//
//  Created by gt2507 on 2025/8/5.
//

import UIKit

struct AppColors {
    static let background = UIColor(hex: 0xF2F2F2)
    static let black000000 = UIColor(hex: 0x000000)
    static let redFF4040 = UIColor(hex: 0xFF4040)
    static let black222222 = UIColor(hex: 0x222222)
    static let grayCCCCCC = UIColor(hex: 0xCCCCCC)
    static let grayF2F2F2 = UIColor(hex: 0xF2F2F2)
    static let grayBEBEBE = UIColor(hex: 0xBEBEBE)
    static let grayDBDBDB = UIColor(hex: 0xDBDBDB)
    static let grayC9C9C9 = UIColor(hex: 0xC9C9C9)
    
    static let themeBlack = UIColor(red: 34/255.0, green: 32/255.0, blue: 34/255.0, alpha: 1)
    static let themeFontGray = UIColor(red: 169/255.0, green: 169/255.0, blue: 169/255.0, alpha: 1)
    static let themeGreen = UIColor(hex: 0x0F914A)
}

extension UIColor {
    convenience init(hex: Int, alpha: CGFloat = 1.0) {
        self.init(
            red: CGFloat((hex >> 16) & 0xFF) / 255.0,
            green: CGFloat((hex >> 8) & 0xFF) / 255.0,
            blue: CGFloat(hex & 0xFF) / 255.0,
            alpha: alpha
        )
    }
}
