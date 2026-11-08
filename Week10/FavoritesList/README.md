# Lab 10 — Favorites Navigator

**Student:** Zhantore Orazymbetov
**Theme:** My Movies — my favorite films

## Description
My Movies is a two-screen UIKit app built entirely with Storyboard.
The first screen shows a list of 20 favorite movies (poster and title) inside a `UINavigationController` with a large title.
Tapping a movie opens a Detail screen with a large poster, title, director and year, a 0–5 star rating (with half stars) and a short description.
The app has a custom movie-themed App Icon and a Launch Screen with the same logo centered on the system background.

## How it works
- **Storyboard:** both screens, the navigation controller, the `showDetail` Show segue, navigation titles and all Auto Layout constraints.
- **Swift:** the `FavoriteItem` model and the movie array (`FavoriteItem.swift`), the table data source (`ViewController.swift`), `prepare(for:sender:)` and filling the Detail outlets in `viewDidLoad` (`DetailViewController.swift`).
- The list only sets `detailViewController.item`; the Detail screen fills its own outlets.
- The selected row is deselected when returning from Detail (Back button or edge swipe).
- The Detail content is inside a Scroll View, so long descriptions fit on small screens like iPhone SE.

Tested on iPhone SE (3rd generation) and iPhone 16 Pro Max, in Light and Dark Mode.

## Screenshots

| List | Detail | Launch Screen | App Icon |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/list.png" width="200"> | <img src="screenshots/detail.png" width="200"> | <img src="screenshots/launch.png" width="200"> | <img src="screenshots/home-icon.png" width="200"> |

