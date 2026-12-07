//
//  ColorExtension.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 10/22/26.
//

import SwiftUI

// An extension taken from https://luegm.dev/posts/customcolors/ that allows for the implementation of custom colors, by extending the Color struct.
extension Color {
    // Create some custom colors for the bronze, silver, and gold generations.
    static let bronze = Color(hex: "#cd7f32")
    static let silver = Color(hex: "#c0c0c0")
    static let gold = Color(hex: "#ffd700")
    static let platinum = Color(hex: "#e5e4e2")
    
    // New Method to create a color object from a hex string.
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
