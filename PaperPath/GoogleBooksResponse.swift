//
//  GoogleBooksResponse.swift
//  PaperPath
//
//  Created by Verena Gaaze on 16.12.2025.
//

import Foundation
nonisolated
struct GoogleBooksResponse: Decodable, Sendable {
    let items: [Volume]?
}
nonisolated
struct Volume: Decodable {
    let id: String
    let volumeInfo: VolumeInfo
}
nonisolated
struct VolumeInfo: Decodable {
    let title: String
    let authors: [String]?
    let description: String?
    let imageLinks: ImageLinks?
    let pageCount: Int?
    let publishedDate: String?
}
nonisolated
struct ImageLinks: Decodable {
    let thumbnail: String?
}
