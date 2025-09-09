//
//  CellDetailView.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 12/4/25.
//

import SwiftUI

struct CellDetailView: View {
    let labelCell: String
    let textCell: String
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(labelCell)
                    .font(.headline)
                    .bold()
                Spacer()
            }
            Text(textCell)
                .foregroundStyle(.secondary)
            
        }
    }
}

#Preview {
    CellDetailView(labelCell: "Episodes List", textCell: "Pilot")
}
