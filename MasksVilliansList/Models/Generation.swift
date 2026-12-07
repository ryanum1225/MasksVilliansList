//
//  Generation.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 10/6/26.
//

import Foundation

/// Simple enum that is solely used to determine which generation the villian comes from.
/// The case "None" only exists for sorting purposes, and cannot be used as a valid generation.
enum Generation : String, CaseIterable {
    case None = "None"
    case Bronze = "Bronze"
    case Silver = "Silver"
    case Gold = "Gold"
    case Modern = "Modern"
    
    // This property only exists to sort the Villians by their generation.
    var sortNum: Int {
        switch self {
        case .None:
            0
        case .Bronze:
            1
        case .Silver:
            2
        case .Gold:
            3
        case .Modern:
            4
        }
    }
}
