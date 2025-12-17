//
//  FavoriteCell.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation
import UIKit
import Kingfisher

final class FavoriteCell: UITableViewCell {

    @IBOutlet weak var coverImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var authorLabel: UILabel!
    @IBOutlet weak var infoLabel: UILabel!
    @IBOutlet weak var favoriteButton: UIButton!

    var onFavoriteTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        coverImageView.layer.cornerRadius = 8
        coverImageView.clipsToBounds = true
        coverImageView.contentMode = .scaleAspectFill
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        coverImageView.image = nil
        titleLabel.text = nil
        authorLabel.text = nil
        infoLabel.text = nil
        onFavoriteTapped = nil
    }

    func configure(with book: Book) {
        titleLabel.text = book.title
        authorLabel.text = book.authors.joined(separator: ", ")

        var infoParts: [String] = []
        if let pages = book.pageCount {
            infoParts.append("\(pages) pages")
        }
        if let year = book.publishedYear {
            infoParts.append("\(year)")
        }
        infoLabel.text = infoParts.joined(separator: " • ")

        updateFavoriteButton(
            isFavorite: FavoritesManager.shared.isFavorite(book)
        )

        if let urlString = book.thumbnailURL,
           let url = URL(string: urlString) {
            coverImageView.kf.setImage(with: url)
        } else {
            coverImageView.image = UIImage(systemName: "book")
        }
    }

    @IBAction private func favoriteTapped() {
        onFavoriteTapped?()
    }

    private func updateFavoriteButton(isFavorite: Bool) {
        let imageName = isFavorite ? "heart.fill" : "heart"
        favoriteButton.setImage(UIImage(systemName: imageName), for: .normal)
        favoriteButton.tintColor = isFavorite ? .systemRed : .systemGray
    }
}
