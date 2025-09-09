//
//  LocationsView.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 12/4/25.
//

import SwiftUI

struct LocationsView: View {
    @Environment(RAMViewModel.self) var vm
    @Binding var selected: LocationsInfo?
    
    var body: some View {
        List(vm.locations.locations) { location in
            HStack {
                Text(location.name)
                Spacer()
                Image(systemName: "chevron.right")
            }
            .contentShape(Rectangle())
                .onTapGesture {
                    selected = location
                }
            
        }
        .listStyle(.plain)
        .padding()
    }
}

#Preview {
    LocationsView(selected: .constant(.preview))
        .environment(RAMViewModel.test)
}
