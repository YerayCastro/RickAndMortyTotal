//
//  DataTest.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import SwiftUI

struct DataTest: DataInteractor {
    let urlCharacters = Bundle.main.url(forResource: "testCharacters", withExtension: "json")!
    let urlLocations = Bundle.main.url(forResource: "testLocations", withExtension: "json")!
    let urlEpisodes = Bundle.main.url(forResource: "testEpisodes", withExtension: "json")!
    
    func getCharacters(page: Int) async throws -> [Characters] {
        let data = try Data(contentsOf: urlCharacters)
        return try JSONDecoder().decode(CharactersResponse.self, from: data).results
    }
    
    func getLocations(page: Int) async throws -> [LocationsInfo] {
        let data = try Data(contentsOf: urlLocations)
        return try JSONDecoder().decode(LocationsResponse.self, from: data).results
    }
    
    func getEpisodes(page: Int) async throws -> [Episodes] {
        let data = try Data(contentsOf: urlEpisodes)
        return try JSONDecoder().decode(EpisodesResponse.self, from: data).results
    }
}

extension Characters {
    static let preview = Characters(id: 1,
                                name: "Rick Sanchez",
                                status: .alive,
                                species: .human,
                                type: "",
                                gender: .male,
                                origin: Location(name: "Earth (C-137)", url: "https://rickandmortyapi.com/api/location/1"),
                                location: Location(name: "Citadel of Ricks", url: "https://rickandmortyapi.com/api/location/3"),
                                image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
                                episode: [
                                    "https://rickandmortyapi.com/api/episode/1",
                                    "https://rickandmortyapi.com/api/episode/2"
                                  ],
                                url: "https://rickandmortyapi.com/api/character/1",
                                created: "2017-11-04T18:48:46.250Z")
}

extension LocationsInfo {
    static let preview = LocationsInfo(id: 1,
                                name: "Earth",
                                type: "Planet",
                                dimension: "Dimension C-137",
                                residents: [
                                    "https://rickandmortyapi.com/api/character/1",
                                    "https://rickandmortyapi.com/api/character/2",
                                  ],
                                url: "https://rickandmortyapi.com/api/location/1",
                                created: "2017-11-10T12:42:04.162Z")
}

extension Episodes {
    static let preview = Episodes(id: 28,
                                name: "The Ricklantis Mixup",
                                airDate: "September 10, 2017",
                                episode: "S03E07",
                                characters: [
                                    "https://rickandmortyapi.com/api/character/1",
                                    "https://rickandmortyapi.com/api/character/2"
                                  ],
                                url: "https://rickandmortyapi.com/api/episode/28",
                                created: "2017-11-10T12:56:36.618Z")
}

extension RAMViewModel {
    static let test = RAMViewModel(network: DataTest())
}
