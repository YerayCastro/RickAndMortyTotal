//
//  LocationsCard.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 13/4/25.
//

import SwiftUI

struct DetailCard: View {
    var changePhoto: Bool
    
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(Color.clear)
            .frame(width: 330, height: 360)
            .overlay {
                Image(systemName: changePhoto  ? "globe" : "appletv")
                    .resizable()
                    .frame(width: 200, height: 200)
                    .foregroundColor(.black)
                    .padding()
            }
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black, lineWidth: 1)
            )
    }
}

#Preview {
    DetailCard(changePhoto: false)
}
