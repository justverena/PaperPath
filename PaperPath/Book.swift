//
//  Book.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation

struct Book: Codable, Equatable {
    let id: String
    let title: String
    let authors: [String]
    let thumbnailURL: String?
    let pageCount: Int?
    let publishedYear: String?
    let description: String?
    static func == (lhs: Book, rhs: Book) -> Bool {
        lhs.id == rhs.id
    }
}
