//
//  MasksVilliansListApp.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 10/6/26.
//

import OSLog
import SwiftUI

@main struct MyApp: App {
    
    @State private var villianListViewModel: VillianListViewModel = VillianListViewModel()
    @State private var errorMessage: String?
    @State private var dataService: DataService = DataService()
    
    // Initializer that can load the sample villians in the Data folder into JSON.
    init() {
        //dataService.saveDeckData()
    }
    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(villianListViewModel)
        }
    }
}
