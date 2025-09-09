//
//  CharactersDetail.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 11/4/25.
//

import SwiftUI

struct CharactersDetail: View {
    @Binding var selected: Characters?
    var character: Characters!
    @Environment(RAMViewModel.self) var vm
    var episodes: Episodes?

    func getEpisodeNames() -> String {
        let episodeNames: [String] = character.episode.compactMap { episodeURL in
            guard let episode = vm.episodes.episodes.first(where: { $0.url == episodeURL }) else {
                return nil
            }
            let seasonCode = episode.episode
            let seasonString = String(seasonCode.dropFirst(1).prefix(2))
            guard let seasonNumber = Int(seasonString) else { return nil }
            
            return "Seasson \(seasonNumber) - \(episode.name)"
        }
        
        return episodeNames.joined(separator: "\n")
    }
    init(selected: Binding<Characters?>) {
        _selected = selected
        if let character = selected.wrappedValue {
            self.character = character
        }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    CharacterCard(image: character.image, name: character.name, big: true)
                    Text(character.name)
                        .font(.title2)
                        .bold()
                        .padding(.top)
                    Divider()
                    VStack {
                        HeaderCellDetail(labelText: "Personal Data")
                        LabeledContent("Specie", value: character.species.rawValue)
                        LabeledContent("Gender", value: character.gender.rawValue)
                        LabeledContent("Type", value: character.type)
                        LabeledContent("Status", value: character.status.rawValue)
                        LabeledContent("Origin", value: character.origin.name)
                        LabeledContent("Location", value: character.location.name)
                        if let date = DateFormatter.dateFormat.date(from: character.created) {
                            LabeledContent("Created", value: date.formatted(.dateTime))
                        }
                        Divider()
                        CellDetailView(labelCell: "Episodes List", textCell: getEpisodeNames())
                        
                    }
                    .padding()
                }
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button {
                            selected = nil
                        } label: {
                            Image(systemName: "xmark")
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        CharactersDetail(selected: .constant(.preview))
            .environment(RAMViewModel.test)
    }
}




