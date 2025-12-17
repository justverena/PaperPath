//
//  BookDeatilViewController.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation
import UIKit
import Kingfisher
final class BookDetailViewController: UIViewController {

    var book: Book!

    @IBOutlet weak var coverImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var authorLabel: UILabel!
    @IBOutlet weak var infoLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var favoriteButton: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

    private func configure() {
        titleLabel.text = book.title
        authorLabel.text = book.authors.joined(separator: ", ")
        descriptionLabel.text = book.description

        var infoParts: [String] = []
        if let pages = book.pageCount {
            infoParts.append("\(pages) pages")
        }
        if let year = book.publishedYear {
            infoParts.append("\(year)")
        }
        infoLabel.text = infoParts.joined(separator: " • ")

        if let urlString = book.thumbnailURL,
           let url = URL(string: urlString) {
            coverImageView.kf.setImage(with: url)
        }

        updateButton()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateButton()
    }

    private func updateButton() {
        let isFav = FavoritesManager.shared.isFavorite(book)
        favoriteButton.setTitle(
            isFav ? "Remove from Favorites" : "Add to Favorites",
            for: .normal
        )
    }

    @IBAction func favoriteTapped() {
        FavoritesManager.shared.toggleFavorite(book)
        updateButton()
    }
}
