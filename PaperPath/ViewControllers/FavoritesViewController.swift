//
//  FavoritesViewController.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation
import UIKit

final class FavoritesViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    private var favorites: [Book] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        favorites = FavoritesManager.shared.getFavorites()
        tableView.reloadData()
    }
}

extension FavoritesViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        favorites.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "FavoriteCell",
            for: indexPath
        ) as! FavoriteCell

        let book = favorites[indexPath.row]
        cell.configure(with: book)

        cell.onFavoriteTapped = {
            FavoritesManager.shared.toggleFavorite(book)
            self.favorites = FavoritesManager.shared.getFavorites()
            tableView.reloadData()
        }

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?
            .instantiateViewController(withIdentifier: "BookDetailViewController") as! BookDetailViewController
        vc.book = favorites[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }
}
