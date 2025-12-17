//
//  SearchViewController.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation
import UIKit

struct GenreCategory {
    let title: String
    let query: String
}

let categories: [GenreCategory] = [
    GenreCategory(title: "Detective", query: "subject:detective"),
    GenreCategory(title: "Drama", query: "subject:drama"),
    GenreCategory(title: "Romance", query: "subject:romance"),
    GenreCategory(title: "Comedy", query: "subject:comedy"),
    GenreCategory(title: "Fantasy", query: "subject:fantasy"),
    GenreCategory(title: "History", query: "subject:history"),
    GenreCategory(title: "Biography", query: "subject:biography")
]

final class SearchViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var searchBar: UISearchBar!

    private var categoriesList: [GenreCategory] = categories

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        searchBar.delegate = self
        searchBar.returnKeyType = .search
        searchBar.enablesReturnKeyAutomatically = false
    }
}
extension SearchViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        categoriesList.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "CategoryCell", for: indexPath)
        let category = categoriesList[indexPath.row]
        cell.textLabel?.text = category.title
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let category = categoriesList[indexPath.row]

        BooksAPIManager.shared.fetchBooks(query: category.query) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let books):
                    guard let self = self else { return }
                    let vc = self.storyboard?.instantiateViewController(
                        withIdentifier: "BooksListViewController"
                    ) as! BooksListViewController
                    vc.books = books
                    self.navigationController?.pushViewController(vc, animated: true)
                case .failure:
                    break
                }
            }
        }
    }
}
extension SearchViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let text = searchBar.text, !text.isEmpty else { return }

        BooksAPIManager.shared.fetchBooks(query: text) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let books):
                    let vc = self?.storyboard?.instantiateViewController(
                        withIdentifier: "BooksListViewController"
                    ) as! BooksListViewController
                    vc.books = books
                    self?.navigationController?.pushViewController(vc, animated: true)
                case .failure:
                    break
                }
            }
        }
        searchBar.resignFirstResponder()
    }
}


