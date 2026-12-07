//
//  CreateVillianView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// A view that allows a user to create a new villian. Basically the same as EditVillianView.
struct CreateVillianView: View {
    @Environment(VillianListViewModel.self)
    private var viewModel
    
    @Environment(\.dismiss)
    private var dismiss
    
    @Bindable var addEditViewModel: AddEditVillianViewModel = AddEditVillianViewModel()
    
    
    @State private var showDuplicateMessage: Bool = false
    @State private var showNameMessage: Bool = false
    var body: some View {
        Form {
            
            duplicateErrorMessage
            
            namesInput
            
            generationPicker
            
            driveAndAbilities
            
            selectedConditions
            
            moveInput
            
            backgroundInput
            
            
        }
        .formStyle(.grouped)
        .navigationTitle("Create a Villian")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                // Button for Creating this villian.
                Button("Submit") {
                    addVillian()
                }
                .buttonStyle(.borderedProminent)
                // Disable the submit button if all other fields are empty.
                .disabled(!addEditViewModel.isValid)
            }
        }
        // Hide the tab-bar at the bottom.
        .toolbar(.hidden, for: .tabBar)
    }
}

private extension CreateVillianView {
    
    // Function that handles adding the villian to storage.
    func addVillian() {
        
        if addEditViewModel.villian.realName.isEmpty {
            addEditViewModel.villian.realName = "Unknown"
        }
        
        let newVillian = Villian(
            villianName: addEditViewModel.villian.villianName,
            realName: addEditViewModel.villian.realName,
            generation: addEditViewModel.villian.generation,
            drive: addEditViewModel.villian.drive,
            abilities: addEditViewModel.villian.abilities,
            usesAngry: addEditViewModel.villian.usesAngry,
            usesAfraid: addEditViewModel.villian.usesAfraid,
            usesGuilty: addEditViewModel.villian.usesGuilty,
            usesHopeless: addEditViewModel.villian.usesHopeless,
            usesInsecure: addEditViewModel.villian.usesInsecure,
            moves: addEditViewModel.villian.moves,
            background: addEditViewModel.villian.background
        )
        
        if !viewModel.isDuplicate(newVillian) {
            // Call the view model to actually add the villian, so it gets saved to JSON as well.
            viewModel.addVillian(newVillian)
            dismiss()
        }
        else {
            showDuplicateMessage = true
        }
        
        
    }
    
    // Section that handles inputting the villian name and the real name.
    var namesInput: some View {
        Section("Names") {
            
            TextField("Villian Name", text: $addEditViewModel.villian.villianName)
            
            TextField("Real Name", text: $addEditViewModel.villian.realName)
        }
    }
    
    // Wheel picker that allows the user to select a Generation. The default generation is Bronze.
    var generationPicker: some View {
        Section("Generation") {
            Picker("Generation", selection: $addEditViewModel.villian.generation) {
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
            TextField("Drive", text: $addEditViewModel.villian.drive)
            
            TextField("Abilities", text: $addEditViewModel.villian.abilities)
        }
    }
    
    // Big grid of checkboxes that determines which conditions the villian will use.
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
                    CheckBoxView(checked: $addEditViewModel.villian.usesAngry)
                    
                    CheckBoxView(checked: $addEditViewModel.villian.usesAfraid)
                    
                    CheckBoxView(checked: $addEditViewModel.villian.usesGuilty)
                    
                    CheckBoxView(checked: $addEditViewModel.villian.usesHopeless)
                    
                    CheckBoxView(checked: $addEditViewModel.villian.usesInsecure)
                }
                
            }
        }
    }
    
    // Text input for the list of moves a villian can have. Unfortunately, each move has to be separated by the '|' character, since I couldn't figure out how to input a list of string elements.
    var moveInput: some View {
        Section("Moves") {
            Text("All moves must be separated by '|' characters")
            TextEditor(text: $addEditViewModel.villian.moves)
        }
    }
    
    
    // A text-area input that allows users to input the background of their villian.
    var backgroundInput: some View {
        Section("Background") {
            TextEditor(text: $addEditViewModel.villian.background)
        }
    }
}

extension CreateVillianView {
    // Displays an error message if the user has
    @ViewBuilder
    var duplicateErrorMessage: some View {
        if showDuplicateMessage {
            Text("Error: This villian already exists in your villian list.")
        }
    }
}

#Preview {
    CreateVillianView()
        .environment(VillianListViewModel())
}
