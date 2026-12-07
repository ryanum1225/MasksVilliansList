//
//  SettingsView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// Show the app's settings, and allow them to set filtering options for the Villians.
struct SettingsView: View {
    @State var settingsViewModel: SettingsViewModel = SettingsViewModel()
    @Environment(VillianListViewModel.self)
    var vilListModel
    
    var body: some View {
        Form {
            Section("Villian List") {
                Picker("Sort Order", selection: $settingsViewModel.sortOrder) {
                    ForEach(SortOrder.allCases, id: \.self) { order in
                        Text(order.rawValue).tag(order)
                    }
                }
                
                toggles
                
                Picker("Filter By Generation", selection: $settingsViewModel.filterByGeneration) {
                    ForEach(Generation.allCases, id: \.self) { order in
                        Text(order.rawValue)
                            .tag(order)
                    }
                }
                
            }
            
            Section("About") {
                LabeledContent("Villians in List", value: "\(vilListModel.villians.count)")
            }
        }
        .navigationTitle("Settings")
        // If anything changes, then sync the variables to the list.
        .onChange(of: settingsViewModel.sortOrder) { _, _ in
            settingsViewModel.syncToList(vilListModel)
        }
        .onChange(of: settingsViewModel.showDeckOnly) { _, _ in
            settingsViewModel.syncToList(vilListModel)
        }
        .onChange(of: settingsViewModel.showCustomOnly) { _, _ in
            settingsViewModel.syncToList(vilListModel)
        }
        // When the view first appears, sync the variables to the list.
        .onAppear {
            settingsViewModel.syncToList(vilListModel)
        }

    }
}

private extension SettingsView {
    // Nightmare view extension that makes the two toggles mutually exclusive, so they can't be selected at the same time. Trying to code this legitimately gave me a migrane.
    @ViewBuilder
    var toggles: some View {
        
        Toggle("Deck of Villiany Only", isOn: $settingsViewModel.showDeckOnly)
            .onChange(of: settingsViewModel.showDeckOnly) { oldValue, newValue in
                if settingsViewModel.showCustomOnly == true && settingsViewModel.showCustomOnly == newValue {
                    settingsViewModel.showCustomOnly = false
                }
            }

        Toggle("User created Villians only", isOn: $settingsViewModel.showCustomOnly)
            .onChange(of: settingsViewModel.showCustomOnly) { newValue in
                if settingsViewModel.showDeckOnly == true && settingsViewModel.showDeckOnly == newValue {
                    settingsViewModel.showDeckOnly = false
                }
            }
    }
}

#Preview("Settings") {
    NavigationStack {
        SettingsView()
    }
    .environment(VillianListViewModel())
}
