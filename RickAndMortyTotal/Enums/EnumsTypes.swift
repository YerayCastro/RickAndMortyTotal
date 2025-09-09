//
//  EnumsTypes.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import SwiftUI

enum Gender: String, Codable {
    case female = "Female"
    case male = "Male"
    case unknown = "unknown"
    case genderless = "Genderless"
}

struct Location: Codable {
    let name: String
    let url: String
}

enum Species: String, Codable {
    case alien = "Alien"
    case human = "Human"
    case humanoid = "Humanoid"
    case unknown = "unknown"
    case poopybutthole = "Poopybutthole"
    case mythologicalCreature = "Mythological Creature"
    case animal = "Animal"
    case robot = "Robot"
    case cronenberg = "Cronenberg"
    case disease = "Disease"
}

enum Status: String, Codable {
    case alive = "Alive"
    case dead = "Dead"
    case unknown = "unknown"
}

enum SelectedPicker: String, CaseIterable, Identifiable {
    case characters = "Characters"
    case locations = "Locations"
    case episodes = "Episodes"
    var id: Self { self }
}
