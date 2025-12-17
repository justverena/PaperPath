//
//  HomeViewController.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation
import UIKit
final class HomeViewController: UIViewController,
                               UITableViewDataSource,
                               UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    enum Section: Int, CaseIterable {
        case topRated, new, awardWinners

        var title: String {
            switch self {
            case .topRated: return "Top Rated"
            case .new: return "Recent Releases"
            case .awardWinners: return "Award Winners"
            }
        }

        var query: String {
            switch self {
            case .topRated:
                return "goodreads top rated"
            case .new:
                return "2025"
            case .awardWinners:
                return "award winner book"
            }
        }

    }
    
    private var data: [[Book]] = Array(repeating: [], count: Section.allCases.count)

    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.dataSource = self
        tableView.delegate = self
        loadData()
    }

    private func loadData() {
        for section in Section.allCases {
            BooksAPIManager.shared.fetchBooks(query: section.query) { [weak self] result in
                DispatchQueue.main.async {
                    if case .success(let books) = result {
                        self?.data[section.rawValue] = books
                        self?.tableView.reloadSections(
                            IndexSet(integer: section.rawValue),
                            with: .automatic
                        )
                    }
                }
            }
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return Section.allCases.count
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        min(5, data[section].count)
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        Section(rawValue: section)?.title
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "FavoriteCell",
            for: indexPath
        ) as! FavoriteCell

        let book = data[indexPath.section][indexPath.row]
        cell.onFavoriteTapped = {
            let isFav = FavoritesManager.shared.toggleFavorite(book)
            cell.configure(with: book)
        }
        cell.configure(with: book)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedBook = data[indexPath.section][indexPath.row]

        // Push to BookDetail
        let vc = storyboard?.instantiateViewController(withIdentifier: "BookDetailViewController") as! BookDetailViewController
        vc.book = selectedBook
        navigationController?.pushViewController(vc, animated: true)
    }
}
