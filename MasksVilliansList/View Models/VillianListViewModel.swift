//
//  VillianListViewModel.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 11/12/26.
//

import Foundation
import SwiftUI
import SwiftStack
import OSLog

@MainActor
@Observable
final class VillianListViewModel {
    
    var jsonErrorMessage: String = ""
    
    // Empty villians array that the app can load JSON data into.
    var villians: [Villian] = []
    
    // Filter booleans that determine which villians we show.
    var showDeckOnly: Bool = false
    var showCustomOnly: Bool = false
    
    // Searchstring for searching our villians.
    var searchText: String = ""
    var sortOrder: SortOrder = .regular
    
    // Allow for filtering by generation.
    var filterByGeneration: Generation = .None
    
    // Computed property that takes the above vars and uses them to filter our array of villians.
    var filteredVillians: [Villian] {
        var results = villians
        
        // Search filtration goes here.
        if !searchText.isEmpty {
            results = results.filter {
                $0.villianName.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // This filters out any user-created villians.
        if showDeckOnly {
            results = results.filter { $0.fromDeckOfVil }
        }
        
        // This filters out any villians that came with the app.
        if showCustomOnly {
            results = results.filter { !$0.fromDeckOfVil }
        }
        
        // This filters out any villians that don't match the generationFilter.
        if filterByGeneration != .None {
            results = results.filter { $0.generation == filterByGeneration }
        }
        
        // This sorts our results!
        switch(sortOrder) {
            case .dateCreated:
                return results.sorted { $0.dateAdded > $1.dateAdded }
            case .regular:
            return results.sorted { $0.dateAdded < $1.dateAdded }
            case .gen:
                return results.sorted { $0.generation.sortNum < $1.generation.sortNum }
            case .villianName:
                return results.sorted {
                    $0.villianName.localizedCaseInsensitiveCompare($1.villianName) == .orderedAscending
                }
        }
    }
    
    // Dictionary that holds the recently viewed villians.
    var recentVils: [Date: UUID] = [:]
    
    
    // The last random villian selected. This ensures the random function doesn't pick the same villian repeatedly.
    var lastRand: Villian? = nil
    
    
    // Helper function that adds a new villian.
    func addVillian(_ newVil: Villian) {
        villians.append(newVil)
        
        saveData()
    }
    
    // Add a villian to the recent villian list.
    func addToRecent(_ villian: Villian) {
        // Remove the previous instance of the villian if there is one.
        if let key = recentVils.someKey(forValue: villian.id) {
            recentVils[key] = nil
        }
        
        // Add this recent villian to the recent list.
        recentVils[Date()] = villian.id
    }
    
    // Helper function that updates an existing villian.
    func updateVillian(_ villian: Villian) {
        if let index = villians.firstIndex(where: { $0.id == villian.id}) {
            villians[index] = villian
        }
        
        saveData()
    }
    
    // Helper function to remove a villian from the list.
    func removeVillian(_ villian: Villian) {
        villians.removeAll { $0.id == villian.id }
        
        // Remove the villian from the recent stack as well.
        if let key = recentVils.someKey(forValue: villian.id) {
            recentVils[key] = nil
        }
        
        saveData()
    }
    
    // Clears the entire recentVils dictionary.
    func clearRecent() {
        recentVils = [:]
    }
    
    // Given a UUID, this method returns either a villian or nil.
    func getVillianByKey(_ id: UUID) -> Villian? {
        for el in villians {
            if id == el.id {
                return el
            }
        }
        
        return nil
    }
    
    
    // Helper function that grabs a random villian off the array above.
    func getRand() -> Villian {
        var randVilList = filteredVillians
        
        // Don't bother removing the last random villian from the array if we only have one villian.
        if villians.count > 1 {
            if let confLastRand = lastRand {
                if let index = randVilList.firstIndex(of: confLastRand) {
                    randVilList.remove(at: index)
                    
                }
            }
        }
        
        // Get a random villian, save that as the lastRand, and return the random villian.
        let randEl = randVilList.randomElement()!
        lastRand = randEl
        return randEl
        
    }
    
    // Checks if a villian is a duplicate of another villian.
    func isDuplicate(_ villian: Villian) -> Bool {
        self.villians.contains(villian)
    }
    
    // Creates a binding for a villian
    func vilBinding(for vil: Villian) -> Binding<Villian> {
        Binding(
            get: {
                self.villians.first { $0.id == vil.id } ?? vil
            },
            set: { newValue in
                self.updateVillian(newValue)
            }
        )
    }
    
    // Loads the villian array from a JSON file stored in the app's documents folder.
    func loadData() {
        var villians: [Villian] = []
        
        do {
            // First, load everything the user may have created.
            let decoder = JSONDecoder()
            let url = URL.documentsDirectory.appending(path: "villians.json")
            let data = try Data(contentsOf: url)
            
            let villianDTOs = try decoder.decode([VillianDTO].self, from: data)
            
            for element in villianDTOs {
                let vil = element.toVil()
                villians.append(vil)
            }
            
            // Finally, eliminate any possibly duplicates.
            let villianSet = Set(villians)
            villians = Array(villianSet)
            
        }
        catch {
            jsonErrorMessage = "Could not load from JSON: \(error)"
            print(jsonErrorMessage)
        }
        
        self.villians = villians
    }
    
    // Saves the villian array to a JSON file stored in the app's documents folder.
    func saveData() {
        
        let villianSet = Set(villians)
        let uniqueVillians = Array(villianSet)
        
        var villianDTOs: [VillianDTO] = []
        
        for element in uniqueVillians {
            let dto = element.toDTO()
            villianDTOs.append(dto)
        }
        
        do {
            let data = try JSONEncoder().encode(villianDTOs)
            let url = URL.documentsDirectory.appending(path: "villians.json")
            try data.write(to: url, options: .atomic)
        }
        catch {
            jsonErrorMessage = "Could not save to JSON: \(error)"
            print(jsonErrorMessage)
        }
    }
}
