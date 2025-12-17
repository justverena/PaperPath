//
//  FavoritesManager.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation

final class FavoritesManager {

    static let shared = FavoritesManager()
    private let key = "favorite_books"

    private init() {}

    func getFavorites() -> [Book] {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let books = try? JSONDecoder().decode([Book].self, from: data)
        else {
            return []
        }
        return books
    }

    func isFavorite(_ book: Book) -> Bool {
        getFavorites().contains(book)
    }
    
    @discardableResult
    func toggleFavorite(_ book: Book) -> Bool {
        var favorites = getFavorites()
        if let index = favorites.firstIndex(of: book) {
            favorites.remove(at: index)
        } else {
            favorites.append(book)
        }
        save(favorites)
        return isFavorite(book)
    }
    private func save(_ books: [Book]) {
        let data = try? JSONEncoder().encode(books)
        UserDefaults.standard.set(data, forKey: key)
    }
}
