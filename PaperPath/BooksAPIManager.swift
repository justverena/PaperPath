//
//  BooksAPIManager.swift
//  PaperPath
//
//  Created by Verena Gaaze on 16.12.2025.
//

import Foundation
import Alamofire

final class BooksAPIManager {

    static let shared = BooksAPIManager()
    private init() {}

    private let baseURL = "https://www.googleapis.com/books/v1/volumes"
    
    
    func fetchBooks(
        query: String,
        completion: @escaping (Result<[Book], Error>) -> Void
    ) {
        let parameters: Parameters = [
            "q": query,
            "maxResults": 20
        ]

        AF.request(baseURL, parameters: parameters)
            .validate()
            .responseDecodable(of: GoogleBooksResponse.self) { response in
                switch response.result {
                case .success(let apiResponse):
                    let books: [Book] = apiResponse.items?.map { volume in
                        let year = volume.volumeInfo.publishedDate.map {
                            String($0.prefix(4))
                        }

                        return Book(
                            id: volume.id,
                            title: volume.volumeInfo.title,
                            authors: volume.volumeInfo.authors ?? ["Unknown"],
                            thumbnailURL: volume.volumeInfo.imageLinks?.thumbnail?
                                .replacingOccurrences(of: "http://", with: "https://"),
                            pageCount: volume.volumeInfo.pageCount,
                            publishedYear: year,
                            description: volume.volumeInfo.description
                        )
                    } ?? []

                    completion(.success(books))

                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}
