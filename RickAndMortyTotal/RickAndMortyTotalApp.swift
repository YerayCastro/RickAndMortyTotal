//
//  RickAndMortyTotalApp.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import SwiftUI
import SwiftData

@main
struct RickAndMortyTotalApp: App {
    @State var vm = RAMViewModel()
    var body: some Scene {
        WindowGroup {
            MainScreen()
                .environment(vm)
                .alert("App Alert",
                       isPresented: $vm.showAlert) {
                } message: {
                    Text(vm.errorMsg)
                }
        }
    }
}
