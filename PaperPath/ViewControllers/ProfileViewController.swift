//
//  ProfileViewController.swift
//  PaperPath
//
//  Created by Verena Gaaze on 15.12.2025.
//

import Foundation
import UIKit

final class ProfileViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!

    private enum ProfileRow: Int, CaseIterable {
        case myFavorites
        case settings
        case appInfo

        var title: String {
            switch self {
            case .myFavorites: return "My Favorites"
            case .settings: return "Settings"
            case .appInfo: return "App Info"
            }
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }
}

extension ProfileViewController: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        ProfileRow.allCases.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "ProfileCell") ??
                   UITableViewCell(style: .default, reuseIdentifier: "ProfileCell")

        let row = ProfileRow(rawValue: indexPath.row)!
        cell.textLabel?.text = row.title
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let row = ProfileRow(rawValue: indexPath.row)!

        switch row {
        case .myFavorites:
            print("Go to favorites screen")
        case .settings:
            print("Go to settings screen")
        case .appInfo:
            print("Show app info")
        }
    }
}
