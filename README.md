# PaperPath

PaperPath is an iOS application for discovering books, exploring curated sections, browsing by genre, and saving favorites.  
The app uses the **Google Books API** to fetch real data and provides a clean, scroll-friendly reading experience.


## App Preview

![Demo Video](https://github.com/justverena/PaperPath/blob/main/paperpath-demo.mp4)

## Features

- **Home Screen**
  - Curated book sections (top rated, award winners, new releases)
  - Horizontal scrolling lists

- **Search**
  - Search books by keyword
  - Browse books by genre categories
  - Category-based navigation to book lists

- **Book Details**
  - Book cover, title, authors
  - Page count & publication year
  - Scrollable description
  - Add / remove from favorites

- **Favorites**
  - Save books locally
  - Persistent favorites list


## Tech Stack

- **Swift**
- **UIKit**
- **Storyboard**
- **Alamofire** – networking
- **Kingfisher** – image loading & caching
- **Google Books API**

## Architecture

- MVC (UIKit-friendly)
- Reusable table view cells
- Centralized API manager
- Codable models for API parsing

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/PaperPath.git
2.	Open the project:
 open PaperPath.xcodeproj
3.	Install dependencies (if using CocoaPods / SPM)
4.	Run on iPhone Simulator or a real device