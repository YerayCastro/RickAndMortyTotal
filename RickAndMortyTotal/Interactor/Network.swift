//
//  Network.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import Foundation

protocol DataInteractor {
    func getCharacters(page: Int) async throws -> [Characters]
    func getLocations(page: Int) async throws -> [LocationsInfo]
    func getEpisodes(page: Int) async throws -> [Episodes]
}

struct Network: DataInteractor {
    static let shared = Network()
    
    func getJSON<JSON>(request: URLRequest, type: JSON.Type) async throws -> JSON where JSON: Codable {
        let (data, response) = try await URLSession.shared.getData(request: request)
        if response.statusCode == 200 {
            do {
                return try JSONDecoder().decode(type, from: data)
            } catch {
                throw NetworkError.json(error)
            }
        } else {
            throw NetworkError.status(response.statusCode)
        }
    }
    
    func postJSON(request: URLRequest, status: Int = 200) async throws {
        let (_, response) = try await URLSession.shared.getData(request: request)
        if response.statusCode != status {
            throw NetworkError.status(response.statusCode)
        }
    }
    
    func getCharacters(page: Int) async throws -> [Characters] {
        try await getJSON(request: .getCharacters(url: .urlCharacter, page: page), type: CharactersResponse.self).results
    }
    
    func getLocations(page: Int) async throws -> [LocationsInfo] {
        try await getJSON(request: .getLocations(url: .urlLocation, page: page), type: LocationsResponse.self).results
    }
    
    func getEpisodes(page: Int) async throws -> [Episodes] {
        try await getJSON(request: .getEpisodes(url: .urlEpisode, page: page), type: EpisodesResponse.self).results
    }
    
}
