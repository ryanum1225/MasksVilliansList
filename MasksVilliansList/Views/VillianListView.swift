//
//  VillianListView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// The view that allows the user to see the list of their villians, and search that list for a specific villian.
struct VillianListView: View {
    @Environment(VillianListViewModel.self)
    private var viewModel
    
    // Environment var to track if the app is in dark mode or not.
    @Environment(\.colorScheme) var colorScheme
    
    @State private var addViewModel = AddEditVillianViewModel()
    
    @State private var isCreating = false
    @State private var getRand = false
    
    @State private var randVil: Villian?
    
    @State private var vilToDel: Villian?
    @State private var showDelMessage: Bool = false
    
    var body: some View {
        @Bindable var viewModel = viewModel
     
        VStack {
            // Display all of our sample data.
            List {
                
                displayList()
                
            }.listStyle(.plain)
                .listRowSeparatorTint(colorScheme == .dark ? .black : .white)
                .navigationTitle("All Villians")
                .searchable(text: $viewModel.searchText,
                            placement: .toolbarPrincipal, prompt: "Search villians")

            if !viewModel.villians.isEmpty || !viewModel.filteredVillians.isEmpty {
                Divider().overlay(.black)
            }
            
            // Button that gets a random villian from the list of villians.
            Button("Get a random villian") {
                getRand = true
                randVil = viewModel.getRand()
            }.buttonStyle(.bordered).padding()
                .disabled(viewModel.villians.isEmpty)
        }
        // Send us to the specific villian detail card if the detail card is clicked on.
        .navigationDestination(for: Villian.self) { vil in
            VillianDetailView(villian: viewModel.vilBinding(for: vil))
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                // Button to create a new villian.
                Button("Create") {
                    isCreating = true
                }.buttonStyle(.bordered).padding()

            }
        }
        // Send us to the creation page when the button is pressed.
        .navigationDestination(isPresented: $isCreating) {
            CreateVillianView()
        }
        // Send us to a random villian page when the button is pressed.
        .navigationDestination(isPresented: $getRand) {
            
            if let rConf = randVil {
                VillianDetailView(villian: viewModel.vilBinding(for: rConf))
            }
        }
        // Display confirmation box for deleting a villian.
        .confirmationDialog("Delete Villian?", isPresented: $showDelMessage, presenting: vilToDel) { villian in
            Button("Delete  \"\(villian.villianName)\"", role: .destructive) {
                viewModel.removeVillian(villian)
            }
            Button("Cancel", role: .cancel) {
                
            }
        } message: { villian in
            Text("Are you sure you want to delete \(villian.villianName) from your list?")
        }
        .task {
            viewModel.loadData()
        }
    }
}

///
private extension VillianListView {
    // This function displays the NoContent screens if there is no content to display. Else, it displays the content.
    @ViewBuilder
    func displayList() -> some View {
        // Display this screen if the user has no villians stored yet.
        if viewModel.villians.isEmpty {
            EmptyResultView(whyEmpty: .noVillians)
        }
        else {
            // If the user's search resulted in no villians, then display this view.
            if viewModel.filteredVillians.isEmpty {
                EmptyResultView(whyEmpty: .noSearches)
            }
            else {
                ForEach(viewModel.filteredVillians) { vil in
                    NavigationLink(value: vil) {
                        VillianRowView(villian: vil)
                    }
                }
                .onDelete { offsetts in
                    if let first = offsetts.first {
                        vilToDel = viewModel.filteredVillians[first]
                        showDelMessage = true
                    }
                }
            }
        }
    }
}


#Preview {
    NavigationStack {
        VillianListView()
    }
    .environment(VillianListViewModel())
}
