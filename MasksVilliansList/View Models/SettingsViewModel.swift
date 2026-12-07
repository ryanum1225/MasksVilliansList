//
//  SettingsViewModel.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import Foundation


/// View model for the Settings View. Holds the setting variables and sends them to the relevant ListViewModels when they change.
@MainActor
@Observable
final class SettingsViewModel {
    var sortOrder: SortOrder {
        didSet { UserDefaults.standard.set(sortOrder.rawValue, forKey: "sortOrder") }
    }
    
    var showDeckOnly: Bool {
        didSet { UserDefaults.standard.set(showDeckOnly, forKey: "showDeckOnly") }
    }
    
    var showCustomOnly: Bool {
        didSet { UserDefaults.standard.set(showCustomOnly, forKey: "showCustomOnly") }
    }
    
    var filterByGeneration: Generation {
        didSet { UserDefaults.standard.set(filterByGeneration.rawValue, forKey: "filterByGen") }
    }

    // Get the variable values from UserDefaults on startup.
    init() {
        self.showCustomOnly = UserDefaults.standard.bool(forKey: "showCustomOnly")
        self.showDeckOnly = UserDefaults.standard.bool(forKey: "showDeckOnly")
        
        let storedVil = UserDefaults.standard.string(forKey: "sortOrder") ?? ""
        self.sortOrder = SortOrder(rawValue: storedVil) ?? .regular
        
        let filterGen = UserDefaults.standard.string(forKey: "filterByGen") ?? ""
        self.filterByGeneration = Generation(rawValue: filterGen) ?? Generation.None
    }
    
    // Method that syncs the relavant options to the VillianListViewModel
    func syncToList(_ vilList: VillianListViewModel) {
        vilList.sortOrder = self.sortOrder
        vilList.showDeckOnly = self.showDeckOnly
        vilList.showCustomOnly = self.showCustomOnly
        vilList.filterByGeneration = self.filterByGeneration
    }
}
