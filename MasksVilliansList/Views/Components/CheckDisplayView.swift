//
//  CheckDisplayView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// Checkbox struct that allows me to create checkboxes for each villian condition, without toggle.
struct CheckDisplayView: View {
    let checked: Bool
    let isDarkMode: Bool
    let bgColor: Color
    
    var body: some View {
        Image(systemName: checked ? "checkmark.square.fill" : "square")
            .foregroundColor(checked ? Color(UIColor.systemBlue) : (isDarkMode ? bgColor : Color.secondary))
    }
}
