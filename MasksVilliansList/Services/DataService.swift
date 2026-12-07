//
//  DataService.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import Foundation
import OSLog

/// This service only exists now to save the contents of SampleVillianData.swift into JSON storage for sample data. It can be used to showcase how the app is supposed to look with some data.
@Observable
final class DataService {
    var errorMessage: String = ""
    
    // Save the arrays defined in SampleVillianData into main JSON storage. This will overwrite whatever was previously in there, so only call it once and never call it again.
    func saveDeckData() {
        let deckOfVil: [Villian] = .bronze_gen_samples + .silver_gen_samples + .gold_gen_samples + .modern_gen_samples
        
        var villianDTOs: [VillianDTO] = []
        
        for element in deckOfVil {
            let dto = element.toDTO()
            villianDTOs.append(dto)
        }
        
        do {
            let data = try JSONEncoder().encode(villianDTOs)
            let url = URL.documentsDirectory.appending(path: "villians.json")
            try data.write(to: url, options: .atomic)
        }
        catch {
            errorMessage = "Could not save to JSON: \(error)"
            
        }
    }
}

