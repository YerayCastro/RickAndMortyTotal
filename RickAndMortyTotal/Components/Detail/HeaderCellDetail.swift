//
//  HeaderCellDetail.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 13/4/25.
//

import SwiftUI

struct HeaderCellDetail: View {
    let labelText: String
    
    var body: some View {
        HStack {
            Text(labelText)
                .font(.headline)
                .bold()
            Spacer()
        }
    }
}

#Preview {
    HeaderCellDetail(labelText: "Location Data")
}
