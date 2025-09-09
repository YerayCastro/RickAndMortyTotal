//
//  EpisodeDetailGridView.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 17/4/25.
//

import SwiftUI

struct EpisodeDetailGridView: View {
    @Environment(RAMViewModel.self) var vm
    var episode: Episodes
    @Binding var selected: Characters?
    @State private var items = GridItem(.adaptive(minimum: 60, maximum: 40))
    @Binding var picker: SelectedPicker

    func getResidentImages(for episode: Episodes) -> [String] {
        episode.characters.compactMap { residentURL in
            vm.characters.characters.first(where: { $0.url == residentURL })?.image
        }
    }
    
    var body: some View {
        ScrollView(.horizontal) {
            LazyHGrid(rows: [items]) {
                HStack {
                    ForEach(episode.characters, id: \.self) { characterURL in
                        if let character = vm.characters.characters.first(where: { $0.url == characterURL }) {
                            CharacterDetailCellCard(image: character.image, name: character.name)
                                .onTapGesture {
                                    selected = character
                                    picker = .characters
                                }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    EpisodeDetailGridView(episode: .preview, selected: .constant(.preview), picker: .constant(.characters))
        .environment(RAMViewModel.test)

}
