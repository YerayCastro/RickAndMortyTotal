//
//  SeassonCard.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 16/4/25.
//

import SwiftUI

struct SeassonCard: View {
    let image: String
    let big: Bool
    let name: String
    
    var body: some View {
        Image(image)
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
    }
}

#Preview {
    SeassonCard(image: "temporada-1", big: false, name: "Seasson 1")
}
