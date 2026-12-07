//
//  Villian.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import Foundation

/// The main model of the app. The Villian Struct holds 
struct Villian: Identifiable, Hashable, Equatable {
    let id: UUID
    var villianName: String
    var realName: String
    var generation: Generation
    var drive: String
    var abilities: String
    
    // The list of all conditions, all initialized to false.
    var angry: Bool
    var afraid: Bool
    var guilty: Bool
    var hopeless: Bool
    var insecure: Bool
    
    // The list of which conditions this villian uses, all initialized to false.
    var usesAngry: Bool
    var usesAfraid: Bool
    var usesGuilty: Bool
    var usesHopeless: Bool
    var usesInsecure: Bool
    
    // Store the list of moves as a string, since trying to use an array didn't work.
    var moves: String
    
    // Store the background of this character as a string
    var background: String
    
    // This var only serves to denote if a villain came from the Deck of Villiany. It serves to easily separate the villians that are made by the user from the villians which were already made.
    var fromDeckOfVil: Bool
    
    // Checks the date that the villian was added to the array, and 
    var dateAdded: Date
    var lastUpdated: Date
    
    // Constructor for creating a villian. This initializes all conditions to false.
    init(id: UUID = UUID(), villianName: String, realName: String, generation: Generation, drive: String, abilities: String, angry: Bool = false, afraid: Bool = false, guilty: Bool = false, hopeless: Bool = false, insecure: Bool = false, usesAngry: Bool = false, usesAfraid: Bool = false, usesGuilty: Bool = false, usesHopeless: Bool = false, usesInsecure: Bool = false, moves: String, background: String, fromDeck: Bool = false, dateAdded: Date = Date(), lastUpdated: Date = Date()) {
        self.id = id
        self.villianName = villianName
        self.realName = realName
        self.generation = generation
        self.drive = drive
        self.abilities = abilities
        self.moves = moves
        self.background = background
        self.fromDeckOfVil = fromDeck
        self.dateAdded = dateAdded
        self.lastUpdated = lastUpdated
        
        self.angry = angry
        self.afraid = afraid
        self.guilty = guilty
        self.hopeless = hopeless
        self.insecure = insecure
        
        self.usesAngry = usesAngry
        self.usesAfraid = usesAfraid
        self.usesGuilty = usesGuilty
        self.usesHopeless = usesHopeless
        self.usesInsecure = usesInsecure
    }
}


extension Villian {
    // Give the sum of all used conditions, which is used in data validation.
    var sumOfUsedConds: Int {
        var result = 0
        
        if usesAngry {
            result += 1
        }
        
        if usesAfraid {
            result += 1
        }
        
        if usesGuilty {
            result += 1
        }
        
        if usesHopeless {
            result += 1
        }
        
        if usesInsecure {
            result += 1
        }
        
        return result
    }
}
