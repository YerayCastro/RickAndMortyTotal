//
//  CharactersGrid.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 11/4/25.
//

import SwiftUI

struct CharactersGrid: View {
    @Environment(RAMViewModel.self) var vm
    @Binding var selected: Characters?
    @State private var items = GridItem(.adaptive(minimum: 150, maximum: 180))
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [items, items]) {
                ForEach(vm.characters.characters) { character in
                    CharacterCard(image: character.image, name: character.name, big: false)
                        .onTapGesture {
                            selected = character
                        }
                }
            }
        }
    }
}

#Preview {
    CharactersGrid(selected: .constant(.preview))
        .environment(RAMViewModel.test)
}
