//
//  LocationDetailGridView.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 13/4/25.
//

import SwiftUI

struct LocationDetailGridView: View {
    @Environment(RAMViewModel.self) var vm
    var location: LocationsInfo
    @Binding var selected: Characters?
    @State private var items = GridItem(.adaptive(minimum: 60, maximum: 40))
    @Binding var picker: SelectedPicker

    func getResidentImages(for location: LocationsInfo) -> [String] {
        location.residents.compactMap { residentURL in
            vm.characters.characters.first(where: { $0.url == residentURL })?.image
        }
    }
    
    var body: some View {
        ScrollView(.horizontal) {
            LazyHGrid(rows: [items]) {
                HStack {
                    ForEach(location.residents, id: \.self) { residentURL in
                        if let character = vm.characters.characters.first(where: { $0.url == residentURL }) {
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
    LocationDetailGridView(location: .preview, selected: .constant(.preview), picker: .constant(.characters))
        .environment(RAMViewModel.test)
}
