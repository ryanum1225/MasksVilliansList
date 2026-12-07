//
//  VillianDTO+Mapping.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

/// Extension that maps a VillianDTO object to a Villian object.
extension VillianDTO {
    func toVil() -> Villian {
        let vil = Villian(
            id: self.id,
            villianName: self.villianName,
            realName: self.realName,
            generation: Generation(rawValue: self.generation)!,
            drive: self.drive,
            abilities: self.abilities,
            angry: self.angry,
            afraid: self.afraid,
            guilty: self.guilty,
            hopeless: self.hopeless,
            insecure: self.insecure,
            usesAngry: self.usesAngry,
            usesAfraid: self.usesAfraid,
            usesGuilty: self.usesGuilty,
            usesHopeless: self.usesHopeless,
            usesInsecure: self.usesInsecure,
            moves: self.moves,
            background: self.background,
            fromDeck: self.fromDeckOfVil,
            dateAdded: self.dateAdded,
            lastUpdated: self.lastUpdated
        )
        
        return vil
    }
}

/// Extension that maps a Villian object to a VillianDTO object.
extension Villian {
    func toDTO() -> VillianDTO {
        let vilDTO = VillianDTO(
            id: self.id,
            villianName: self.villianName,
            realName: self.realName,
            generation: self.generation.rawValue,
            drive: self.drive,
            abilities: self.abilities,
            angry: self.angry,
            afraid: self.afraid,
            guilty: self.guilty,
            hopeless: self.hopeless,
            insecure: self.insecure,
            usesAngry: self.usesAngry,
            usesAfraid: self.usesAfraid,
            usesGuilty: self.usesGuilty,
            usesHopeless: self.usesHopeless,
            usesInsecure: self.usesInsecure,
            moves: self.moves,
            background: self.background,
            fromDeck: self.fromDeckOfVil,
            dateAdded: self.dateAdded,
            lastUpdated: self.lastUpdated
        )
        
        return vilDTO
    }
}
