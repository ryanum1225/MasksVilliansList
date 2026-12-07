//
//  RootView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

///
struct RootView: View {
    @Environment(\.horizontalSizeClass)
    private var horizontalSizeClass
    
    @State private var navigationPath = NavigationPath()
    
    var body: some View {
        TabView {
            Tab("Villian List", systemImage: "list.bullet") {
                vilListTab
            }
            
            Tab("Recent Villians", systemImage: "clock") {
                recentVilsTab
            }
            
            Tab("Settings", systemImage: "gear") {
                NavigationStack {
                    SettingsView()
                }
            }
        }
    }
}

/// The extension allows for the VillianListView and the RecentVillianListView to either be a NavStack or a NavSplit depending on the device's screen size.
private extension RootView {
    @ViewBuilder var vilListTab: some View {
        if horizontalSizeClass == .compact {
            NavigationStack(path: $navigationPath) {
                VillianListView()
            }
        }
        else {
            NavigationSplitView {
                VillianListView()
            } detail: {
                ContentUnavailableView(
                    "Select a Villian",
                    systemImage: "",
                    description: Text("Choose a villian from your list.")
                )
            }
        }
    }
    
    @ViewBuilder var recentVilsTab: some View {
        if horizontalSizeClass == .compact {
            NavigationStack(path: $navigationPath) {
                RecentVillianListView()
            }
        }
        else {
            NavigationSplitView {
                RecentVillianListView()
            } detail: {
                ContentUnavailableView(
                    "Select a Villian",
                    systemImage: "",
                    description: Text("Choose a villian from the recent list.")
                )
            }
        }
    }
    
}

#Preview("iPhone") {
    RootView()
        .environment(VillianListViewModel())
}

#Preview("iPad") {
    RootView()
        .environment(VillianListViewModel())
}
