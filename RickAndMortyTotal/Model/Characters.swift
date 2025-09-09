//
//  Characters.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import Foundation

struct CharactersResponse: Codable {
    let info: Info
    let results: [Characters]
}

struct Info: Codable {
    let count, pages: Int
    let next: String?
    let prev: String?
}

struct Characters: Codable, Identifiable {
    let id: Int
    let name: String
    let status: Status
    let species: Species
    let type: String
    let gender: Gender
    let origin, location: Location
    let image: String
    let episode: [String]
    let url: String
    let created: String
}


