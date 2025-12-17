//
//  BooksListViewController.swift
//  PaperPath
//
//  Created by Verena Gaaze on 16.12.2025.
//

import Foundation
import UIKit

final class BooksListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!

    var books: [Book] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        navigationItem.title = "Books"
    }
}

extension BooksListViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return books.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "FavoriteCell",
            for: indexPath
        ) as! FavoriteCell

        let book = books[indexPath.row]
        cell.configure(with: book)

        cell.onFavoriteTapped = {
            FavoritesManager.shared.toggleFavorite(book)
            tableView.reloadRows(at: [indexPath], with: .automatic)
        }
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let book = books[indexPath.row]
        let vc = self.storyboard?
            .instantiateViewController(withIdentifier: "BookDetailViewController") as! BookDetailViewController
        vc.book = book
        navigationController?.pushViewController(vc, animated: true)
    }
}
