//
//  RecentVillianListView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

/// 
struct RecentVillianListView: View {
    @Environment(VillianListViewModel.self)
    private var viewModel
    
    @State private var isClearing: Bool = false
    
    var body: some View {
        @Bindable var viewModel = viewModel
        
        VStack {
            List {
                resultView()
            }.listStyle(.plain)
        }
        .navigationTitle("Recently Viewed")
        // Send us to the specific villian detail card if the detail card is clicked on.
        .navigationDestination(for: Villian.self) { vil in
            VillianDetailView(villian: viewModel.vilBinding(for: vil))
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                // Button to clear recently viewed villians.
                Button("Clear") {
                    isClearing = true
                }.buttonStyle(.bordered).padding()

            }
        }
        // Show an alert when clearing the recently viewed villians list.
        .confirmationDialog("Clear History?", isPresented: $isClearing) {
            Button("Clear", role: .destructive) {
                viewModel.clearRecent()
            }
        } message: {
            Text("Are you sure you want to clear your history?")
        }
    }
}


private extension RecentVillianListView {
    // Builds the results list. If there are no recent villians, then display a view showing so. If there are recent villians, then display them.
    @ViewBuilder
    func resultView() -> some View {
        if viewModel.recentVils.isEmpty {
            EmptyResultView(whyEmpty: .noRecents)
        }
        else {
            // The sorting makes it so that the most recently accessed villian is at the top.
            ForEach(viewModel.recentVils.sorted(by: { $0.key > $1.key }), id: \.key) { key, value in
                
                // Use the uuid to find the villian in the villians array from VillianListViewModel.
                if let villian = viewModel.getVillianByKey(value) {
                    // Then create a navigation link to that villian.
                    NavigationLink(value: villian) {
                        VillianRowView(villian: villian)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        RecentVillianListView()
            .environment(VillianListViewModel())
    }
}
