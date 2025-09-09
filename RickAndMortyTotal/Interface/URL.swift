//
//  URL.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import Foundation

let api = URL(string: "https://rickandmortyapi.com/api/")!

extension URL {
    static let urlCharacter = api.appending(path: "character")
    static let urlLocation = api.appending(path: "location")
    static let urlEpisode = api.appending(path: "episode")
}
