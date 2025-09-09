//
//  RAMViewModel.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import Foundation

@Observable
final class RAMViewModel {
    let network: DataInteractor
    let characters = CharactersLogic()
    let locations = LocationsLogic()
    let episodes = EpisodesLogic()
    
    var showAlert = false
    var errorMsg = ""
    var currentPage = 1
    
    init(network: DataInteractor = Network.shared) {
        self.network = network
        Task {
            await getAllCharacters()
            await getAllLocations()
            await getAllEpisodes()
        }
    }
        
    func getAllCharacters(from page: Int = 1, accumulated: [Characters] = []) async {
        do {
            let response = try await Network.shared.getJSON(
                request: .getCharacters(url: .urlCharacter, page: page),
                type: CharactersResponse.self
            )
            
            let newAccumulated = accumulated + response.results
            if let _ = response.info.next {
                await getAllCharacters(from: page + 1, accumulated: newAccumulated)
            } else {
                characters.characters = newAccumulated
            }
            
        } catch {
            await MainActor.run {
                self.errorMsg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
    
    func getAllLocations(from page: Int = 1, accumulated: [LocationsInfo] = []) async {
        do {
            let response = try await Network.shared.getJSON(
                request: .getCharacters(url: .urlLocation, page: page),
                type: LocationsResponse.self
            )
            
            let newAccumulated = accumulated + response.results
            if let _ = response.info.next {
                await getAllLocations(from: page + 1, accumulated: newAccumulated)
            } else {
                locations.locations = newAccumulated
            }
            
        } catch {
            await MainActor.run {
                self.errorMsg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
    
    func getAllEpisodes(from page: Int = 1, accumulated: [Episodes] = []) async {
        do {
            let response = try await Network.shared.getJSON(
                request: .getEpisodes(url: .urlEpisode, page: page),
                type: EpisodesResponse.self
            )
            
            let newAccumulated = accumulated + response.results
            if let _ = response.info.next {
                await getAllEpisodes(from: page + 1, accumulated: newAccumulated)
            } else {
                episodes.episodes = newAccumulated
            }
            
        } catch {
            await MainActor.run {
                self.errorMsg = "\(error)"
                self.showAlert.toggle()
            }
        }
    }
}
