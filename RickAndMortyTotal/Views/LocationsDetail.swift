//
//  LocationsDetail.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 12/4/25.
//

import SwiftUI

struct LocationsDetail: View {
    @Binding var selected: LocationsInfo?
    var location: LocationsInfo!
    @Environment(RAMViewModel.self) var vm
    @Binding var selectedC: Characters?
    var character: Characters!
    @Binding var picker: SelectedPicker
    init(selected: Binding<LocationsInfo?>, selectedC: Binding<Characters?>, picker: Binding<SelectedPicker>) {
        _selected = selected
        _selectedC = selectedC
        _picker = picker
        if let location = selected.wrappedValue {
            self.location = location
        }
        if let character = selectedC.wrappedValue {
            self.character = character
        }
    }
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    DetailCard(changePhoto: true)
                    Text(location.name)
                        .font(.title)
                        .bold()
                        .padding(.top)
                    Divider()
                    VStack {
                      HeaderCellDetail(labelText: "Location Data")
                        LabeledContent("Type", value: location.type)
                        LabeledContent("Dimension", value: location.dimension)
                        if let date = DateFormatter.dateFormat.date(from: location.created) {
                            LabeledContent("Created", value: date.formatted(.dateTime))
                        }
                        Divider()
                        HeaderCellDetail(labelText: "Residents")
                        LocationDetailGridView(location: location, selected: $selectedC, picker: $picker)
                        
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
        LocationsDetail(selected: .constant(.preview), selectedC: .constant(.preview), picker: .constant(.locations))
            .environment(RAMViewModel.test)
    }
}

