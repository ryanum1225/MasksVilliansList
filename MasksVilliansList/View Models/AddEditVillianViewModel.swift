//
//  AddEditVillianViewModel.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import SwiftUI

///
@MainActor
@Observable
final class AddEditVillianViewModel {
    var villian : Villian
    var showValidationAlert = false

    // Checks if all fields are filled or valid.
    var isValid: Bool {
        (validVilName && validGen && validDrive && validAbilities && validMoves && validNumOfConds) == true
    }
    
    // Checks if the villian name field is empty.
    var validVilName: Bool {
        !villian.villianName.isEmpty
    }
    
    // Checks if the generation is valid
    var validGen: Bool {
        villian.generation != .None
    }
    
    // Checks if the generation field is empty.
    var validDrive: Bool {
        !villian.drive.isEmpty
    }
    
    // Checks if the abilities field is empty.
    var validAbilities: Bool {
        !villian.abilities.isEmpty
    }
    
    // Checks if the moves field is empty.
    var validMoves: Bool {
        !villian.moves.isEmpty
    }
    
    // Checks if the villian has at least one condition being used.
    var validNumOfConds: Bool {
        villian.sumOfUsedConds >= 1
    }
    
    //
    init(villian: Villian? = nil) {
        self.villian = villian ?? Villian(villianName: "", realName: "", generation: .None, drive: "", abilities: "", moves: "", background: "")
    }
    
    //
    func save() -> Villian? {
        guard isValid else {
            showValidationAlert = true
            return nil
        }
        return villian
    }
    
}

///
enum VillianErrors {
    case noVilName
    case invalidGen
    case noDrive
    case noAbilities
    case invalidCond
    case noMoves
    
    var errorMessage: String {
        switch self {
            case .noVilName:
                "Villian Name cannot be blank."
            case .invalidGen:
                "You must select a valid Generation."
            case .noDrive:
                "Drive field cannot be blank."
            case .noAbilities:
                "Abilities field cannot be blank."
            case .invalidCond:
                "The villian must at least use 1 condition."
            case .noMoves:
                "The villian must have some list of villian moves."
        }
    }
}
