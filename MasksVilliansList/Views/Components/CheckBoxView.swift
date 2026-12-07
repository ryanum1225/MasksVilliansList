//
//  CheckBoxView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 10/22/26.
//

import SwiftUI

/// Checkbox struct that allows me to create checkboxes for each villian condition, and allows those checkboxes to be toggled on or off.
struct CheckBoxView: View {
    @Binding var checked: Bool
    
    var body: some View {
        Image(systemName: checked ? "checkmark.square.fill" : "square")
            .foregroundColor(checked ? Color(UIColor.systemBlue) : Color.secondary)
            .onTapGesture {
                self.checked.toggle()
            }
    }
}
