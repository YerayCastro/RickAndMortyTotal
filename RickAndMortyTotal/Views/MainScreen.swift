//
//  MainScreen.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import SwiftUI

struct MainScreen: View {
    @Environment(RAMViewModel.self) var vm
    @State var selectedCharacter: Characters?
    @State var selectedLocations: LocationsInfo?
    @State var selectedEpisodes: Episodes?
    @State private var pickerSelection: SelectedPicker = .characters
    var charactersView: some View {
        NavigationStack {
            CharactersGrid(selected: $selectedCharacter)
        }
    }
    var locationsView: some View {
        NavigationStack {
            LocationsView(selected: $selectedLocations)
        }
    }
    var episodesView: some View {
        NavigationStack {
            EpisodesGrid(selected: $selectedEpisodes)
        }
    }
    
    var body: some View {
            VStack {
                Picker(selection: $pickerSelection) {
                    ForEach(SelectedPicker.allCases) { screen in
                        Text(screen.rawValue)
                    }
                } label: {
                    Text("Selección")
                }
                .pickerStyle(.segmented)
                .padding()
            }
        ZStack {
            charactersView
                .opacity(pickerSelection == .characters ? 1.0 : 0.0)
                .opacity(selectedCharacter == nil ? 1.0 : 0.0)
            locationsView
                .opacity(pickerSelection == .locations ? 1.0 : 0.0)
                .opacity(selectedLocations == nil ? 1.0 : 0.0)
            episodesView
                .opacity(pickerSelection == .episodes ? 1.0 : 0.0)
                .opacity(selectedEpisodes == nil ? 1.0 : 0.0)
            if selectedCharacter != nil {
                CharactersDetail(selected: $selectedCharacter)
            }
            if selectedLocations != nil {
                LocationsDetail(selected: $selectedLocations, selectedC: $selectedCharacter, picker: $pickerSelection)
            }
            if selectedEpisodes != nil {
                EpisodesDetail(selected: $selectedEpisodes, selectedC: $selectedCharacter, picker: $pickerSelection)
            }
        }
        .onChange(of: pickerSelection) { oldValue, newValue in
            switch newValue {
            case .characters:
                selectedLocations = nil
                selectedEpisodes = nil
            case .locations:
                selectedCharacter = nil
                selectedEpisodes = nil
            case .episodes:
                selectedCharacter = nil
                selectedLocations = nil
            }
        }
    }
}


#Preview {
    NavigationStack {
        MainScreen()
            .environment(RAMViewModel.test)
    }
}


