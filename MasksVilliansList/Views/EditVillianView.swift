//
//  EditVillianView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// A view to allow a user to edit a villian object. Basically the same as CreateVillianView.
struct EditVillianView: View {
    @Bindable var viewModel: AddEditVillianViewModel
    @Environment(\.dismiss)
    private var dismiss
    
    var body: some View {
        Form {
            namesInput
            
            generationPicker
            
            driveAndAbilities
            
            selectedConditions
            
            moveInput
            
            backgroundInput
        }
        .navigationTitle("Edit Villian")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Done") {
                    if viewModel.save() != nil {
                        dismiss()
                    }
                }
                .buttonStyle(.borderedProminent)
                // Disable the submit button if all other fields are empty.
                .disabled(!viewModel.isValid)
            }
            
        }
        // Hide the tab-bar at the bottom.
        .toolbar(.hidden, for: .tabBar)
    }
}

private extension EditVillianView {
    // Section that handles inputting the villian name and the real name.
    var namesInput: some View {
        Section("Names") {
            TextField("Villian Name", text: $viewModel.villian.villianName)
            
            TextField("Real Name", text: $viewModel.villian.realName)
        }
    }
    
    // Wheel picker that allows the user to select a Generation. The default generation is Bronze.
    var generationPicker: some View {
        Section("Generation") {
            Picker("Generation", selection: $viewModel.villian.generation) {
                ForEach(Generation.allCases, id: \.self) { generation in
                    Text(generation.rawValue).tag(generation)
                    
                }
            }
            .pickerStyle(.wheel)
        }
    }
    // Text input for villian drive and abilities.
    var driveAndAbilities: some View {
        Section("Drive and Abilities") {
            TextField("Drive", text: $viewModel.villian.drive)
            
            TextField("Abilities", text: $viewModel.villian.abilities)
        }
    }
    
    var selectedConditions: some View {
        Section("Selected Conditions") {
            Grid(horizontalSpacing: 10, verticalSpacing: 15) {
                
                GridRow {
                    Text("Angry")
                    
                    Text("Afraid")
                    
                    Text("Guilty")
                    
                    Text("Hopeless")
                    
                    Text("Insecure")
                }
                
                GridRow {
                    CheckBoxView(checked: $viewModel.villian.usesAngry)
                    
                    CheckBoxView(checked: $viewModel.villian.usesAfraid)
                    
                    CheckBoxView(checked: $viewModel.villian.usesGuilty)
                    
                    CheckBoxView(checked: $viewModel.villian.usesHopeless)
                    
                    CheckBoxView(checked: $viewModel.villian.usesInsecure)
                }
                
            }
        }
    }
    
    // Text input for the list of moves a villian can have. Unfortunately, each move has to be separated by the '|' character, since I couldn't figure out how to input a list of string elements.
    var moveInput: some View {
        Section("Moves") {
            Text("All moves must be separated by '|' characters")
            TextEditor(text: $viewModel.villian.moves)
        }
    }
    
    
    // A text-area input that allows users to input the background of their villian.
    var backgroundInput: some View {
        Section("Background") {
            TextEditor(text: $viewModel.villian.background)
        }
    }
}
