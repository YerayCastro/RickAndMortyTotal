//
//  EpisodesDetail.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 15/4/25.
//

import SwiftUI

struct EpisodesDetail: View {
    @Environment(RAMViewModel.self) var vm
    @Binding var selected: Episodes?
    var episode: Episodes!
    @Binding var selectedC: Characters?
    var character: Characters!
    @Binding var picker: SelectedPicker
    
    init(selected: Binding<Episodes?>, selectedC: Binding<Characters?>, picker: Binding<SelectedPicker>) {
        _selected = selected
        _selectedC = selectedC
        _picker = picker
        if let episode = selected.wrappedValue {
            self.episode = episode
        }
        if let character = selectedC.wrappedValue {
            self.character = character
        }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    DetailCard(changePhoto: false)
                    Text(episode.name)
                        .font(.title2)
                        .bold()
                        .padding(.top)
                    Divider()
                    VStack {
                        HeaderCellDetail(labelText: "Episode Data")
                        LabeledContent("Episode", value: episode.episode)
                        LabeledContent("Air Date", value: episode.airDate)
                        if let date = DateFormatter.dateFormat.date(from: episode.created) {
                            LabeledContent("Created", value: date.formatted(.dateTime))
                        }
                        Divider()
                        HeaderCellDetail(labelText: "Characters")
                        EpisodeDetailGridView(episode: episode, selected: $selectedC, picker: $picker)
                    }
                    .padding()
                }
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

#Preview {
    NavigationStack {
        EpisodesDetail(selected: .constant(.preview), selectedC: .constant(.preview), picker: .constant(.episodes))
            .environment(RAMViewModel.test)
    }
}

