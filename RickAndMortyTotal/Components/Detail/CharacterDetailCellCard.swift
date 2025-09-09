//
//  CharacterDetailCellCard.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 13/4/25.
//

import SwiftUI

struct CharacterDetailCellCard: View {
    let image: String
    let name: String
    
    var body: some View {
        VStack(spacing: 8) {
            AsyncImage(url: URL(string: image)) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .clipShape(Circle())
                    .shadow(radius: 3)
            } placeholder: {
                ProgressView()
                    .frame(width: 60, height: 60)
            }
            Text(name)
                .font(.caption)
                .multilineTextAlignment(.center)
                .frame(width: 70)
        }
    }
}

#Preview {
    CharacterDetailCellCard(image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg", name: "Rick Sanchez")
}
