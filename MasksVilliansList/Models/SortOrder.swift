//
//  SortOrder.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 11/12/26.
//

/// Basic Enum that Determines the sorting order for the characters 
enum SortOrder: String, CaseIterable {
    case regular = "Default"
    case villianName = "Villian Name"
    case dateCreated = "Date Created"
    case gen = "Generation"
}
