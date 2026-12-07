//
//  Generation+Styling.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 11/29/26.
//

import SwiftUI

/// Generation extension that gives each generation case a color variable.
extension Generation {
    // Set the background color of a villian object.
    var bgColor: Color {
        switch self {
            case .Bronze:
                .bronze
            case .Silver:
                .silver
            case .Gold:
                .gold
            case .Modern:
                .platinum
            case .None:
                .white
        }
    }
    
    // Set the text color of a villian object, if it is in dark mode.
    var textColor: Color {
        switch self {
            case .Bronze, .Silver:
                .white
            case .Gold, .Modern, .None:
                .black
        }
    }
}
