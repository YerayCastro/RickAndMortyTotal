//
//  Locations.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import Foundation

struct LocationsResponse: Codable {
    let info: Info
    let results: [LocationsInfo]
}

struct LocationsInfo: Codable, Identifiable {
    let id: Int
    let name, type, dimension: String
    let residents: [String]
    let url: String
    let created: String
}
