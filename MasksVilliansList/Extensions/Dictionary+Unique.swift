//
//  Dictionary+Unique.swift
//  MasksVilliansList
//
//  Created by Ryan Umare on 12/1/26.
//

import Foundation

// Source - https://stackoverflow.com/a/41386238
// Posted by dfrib, modified by community. See post 'Timeline' for change history
// Retrieved 2026-12-01, License - CC BY-SA 3.0

/// Dictionary extension that allows us to see if there is already a specific value stored in this dictionary, and where it is.
extension Dictionary where Value: Equatable {
    func someKey(forValue val: Value) -> Key? {
        return first(where: { $1 == val })?.key
    }
}
