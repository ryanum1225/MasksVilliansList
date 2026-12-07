//
//  VillianDTO.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import Foundation

/// A DTO that is codable so as to allow a Villian Object to be serialized in JSON.
struct VillianDTO: Identifiable, Hashable, Equatable, Codable {
    let id: UUID
    let villianName: String
    let realName: String
    let generation: String
    let drive: String
    let abilities: String
    
    // The list of all conditions, all initialized to false.
    var angry: Bool = false
    var afraid: Bool = false
    var guilty: Bool = false
    var hopeless: Bool = false
    var insecure: Bool = false
    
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
    init(id: UUID, villianName: String, realName: String, generation: String, drive: String, abilities: String, angry: Bool, afraid: Bool, guilty: Bool, hopeless: Bool, insecure: Bool,usesAngry: Bool = false, usesAfraid: Bool, usesGuilty: Bool, usesHopeless: Bool, usesInsecure: Bool, moves: String, background: String, fromDeck: Bool, dateAdded: Date = Date(), lastUpdated: Date = Date()) {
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
