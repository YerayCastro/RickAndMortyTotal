//
//  URLRequest.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 10/4/25.
//

import Foundation

extension URLRequest {
    static func get(url: URL) -> URLRequest {
        var request = URLRequest(url: url)
        request.timeoutInterval = 60
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        return request
    }
    
    static func post<JSON>(url: URL, data: JSON, method: String = "POST") -> URLRequest where JSON: Codable {
        var request = URLRequest(url: url)
        request.timeoutInterval = 60
        request.httpMethod = method
        request.setValue("application/json; charset=utf8", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.httpBody = try? JSONEncoder().encode(data)
        return request
    }
    
    static func getCharacters(url: URL, page: Int) -> URLRequest {
        let page = URLQueryItem(name: "page", value: String(page))
        var request = URLRequest(url: url)
        request.url?.append(queryItems: [page])
        request.httpMethod = "GET"
        request.timeoutInterval = 60
        return request
    }
    
    static func getLocations(url: URL, page: Int) -> URLRequest {
        let page = URLQueryItem(name: "page", value: String(page))
        var request = URLRequest(url: url)
        request.url?.append(queryItems: [page])
        request.httpMethod = "GET"
        request.timeoutInterval = 60
        return request
    }
    
    static func getEpisodes(url: URL, page: Int) -> URLRequest {
        let page = URLQueryItem(name: "page", value: String(page))
        var request = URLRequest(url: url)
        request.url?.append(queryItems: [page])
        request.httpMethod = "GET"
        request.timeoutInterval = 60
        return request
    }
}
