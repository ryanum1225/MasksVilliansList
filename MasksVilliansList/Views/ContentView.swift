//
//  ContentView.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 11/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        RootView()
            .environment(VillianListViewModel())
    }
}

