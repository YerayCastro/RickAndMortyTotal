//
//  EpisodesView.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 14/4/25.
//

import SwiftUI

struct EpisodesGrid: View {
    @Environment(RAMViewModel.self) var vm
    @Binding var selected: Episodes?
    @State private var items = GridItem(.adaptive(minimum: 150, maximum: 180))
    func numeroTemporada(from episodeCode: String) -> Int {
        if episodeCode.starts(with: "S"),
           let seasonNumber = Int(episodeCode.dropFirst(1).prefix(2)) {
            return seasonNumber
        }
        return 0
    }
    var temporadasOrdenadas: [(Int, [Episodes])] {
        let episodios = vm.episodes.episodes
        let agrupados = Dictionary(grouping: episodios) { episodio in
            numeroTemporada(from: episodio.episode)
        }
        return agrupados.sorted { $0.key < $1.key }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(temporadasOrdenadas, id: \.0) { temporada, episodios in
                    Section {
                        ForEach(episodios) { episodio in
                            HStack {
                                Text(episodio.name)
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .contentShape(Rectangle())
                                .onTapGesture {
                                    selected = episodio
                                }
                        }
                    } header: {
                        Text("Seasson \(temporada)")
                            .font(.title)
                            .bold()
                    }
                }
            }
            .listStyle(.plain)
        }
    }
}

#Preview {
    EpisodesGrid(selected: .constant(.preview))
        .environment(RAMViewModel.test)
}

//ScrollView {
//    VStack(alignment: .leading, spacing: 20) {
//        ForEach(temporadasOrdenadas, id: \.0) { temporada, episodios in
//            VStack(alignment: .leading, spacing: 12) {
//                Image("temporada-\(temporada)")
//                    .resizable()
//                    .aspectRatio(contentMode: .fit)
//                    .frame(height: 150)
//
//                Text("Temporada \(temporada)")
//                    .font(.title2)
//                    .bold()
//                    .padding(.leading)
//
//                ForEach(episodios) { episodio in
//                    VStack(alignment: .leading) {
//                        Text(episodio.name)
//                            .font(.headline)
//                        Text(episodio.episode)
//                            .font(.subheadline)
//                            .foregroundColor(.secondary)
//                    }
//                    .padding(.horizontal)
//                }
//            }
//            Divider()
//        }
//    }
//    .padding(.top)
//}
//                LazyVGrid(columns: [items, items]) {
//                    ForEach(temporadasOrdenadas, id: \.0) { temporada, episodios in
//                        SeassonCard(image:"temporada-\(temporada)", big: false, name: "Seasson-\(temporada)")
//                            .onTapGesture {
//                                selected = episodios.first
//                            }
//
//                    }
//                }

