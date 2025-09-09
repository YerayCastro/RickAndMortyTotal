//
//  Card.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 11/4/25.
//

import SwiftUI

struct CharacterCard: View {
    let image: String
    let name: String
    var big: Bool
    
    var body: some View {
        AsyncImage(url: URL(string: image)) { image in
            image
                .resizable()
                .scaledToFill()
                .frame(width: big == false ? 180 : 330, height: big == false ? 150 : 360)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay(
                    ZStack(alignment: .bottom) {
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.black, lineWidth: 2)
                        Rectangle()
                            .fill(big == false ? Color.white.opacity(0.7) : Color.white.opacity(0.0))
                            .frame(height: big == false ? 40 : 0)
                            .overlay(
                                Text(big == false ? name : "")
                                    .font(.body)
                                    .bold()
                                    .padding(.horizontal)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.center)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                )
                
        } placeholder: {
            ProgressView()
                .frame(width: big == false ? 180 : 330, height: big == false ? 150 : 360)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray, lineWidth: 1)
                )
        }
    }
}

#Preview {
    CharacterCard(image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg", name: "Rick Sanchez", big: false)
}
