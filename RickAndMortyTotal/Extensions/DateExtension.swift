//
//  DateExtension.swift
//  RickAndMortyTotal
//
//  Created by Yery Castro on 12/4/25.
//

import Foundation

extension DateFormatter {
    static let dateFormat = {
            let date = DateFormatter()
            date.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
            return date
        }()
}
