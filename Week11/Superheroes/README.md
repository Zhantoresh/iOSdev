# Lab 11 — Superheroes: List & Detail with a Real API

**Student:** Zhantore Orazymbetov

## Description
Superheroes is a two-screen UIKit app built with Storyboard.
The list screen loads all 563 heroes from the [Superhero API](https://akabab.github.io/superhero-api/api/) with one request (`all.json`) and shows them in a table inside a navigation controller titled **Heroes**.
Each row shows the hero's name and a coloured gender icon, and the card shrinks with a spring animation when touched.
Tapping a hero opens a designed detail page with the hero's image, a coloured alignment badge and three tabs: Stats, Appearance and Bio.

## How the data travels
1. `ViewController.viewDidLoad` starts the activity indicator and calls `HeroService.fetchHeroes`.
2. `HeroService` sends the request with `URLSession.shared.dataTask`. The completion handler runs on a **background thread**, where the service checks the error, the HTTP status code and the data, then decodes `[Hero]` with `JSONDecoder` (Codable).
3. The result comes back as `Result<[Hero], Error>`. The view controller switches to the **main thread** with `DispatchQueue.main.async`, because UIKit may only be used on the main thread: it stops the indicator, stores the heroes and calls `tableView.reloadData()` (or shows an alert with Retry on failure).
4. `cellForRowAt` dequeues a `HeroCell` and calls `configure(with:)`, which sets every field each time, so reused cells never show the wrong hero.
5. On tap, `prepare(for:sender:)` passes the selected `Hero` to `DetailViewController`; nothing is downloaded again except the image.
6. The detail image is downloaded with `URLSession`, turned into `UIImage(data:)` and shown on the main thread; a placeholder is shown until it arrives.

Missing values in the API (`"-"`, `null`, empty strings, `"0 cm"`, `"0 kg"`) are shown as **Unknown**.

## Properties on the detail page (15 from 3 groups)
| # | Property | Group | How it is presented |
|---|---|---|---|
| 1 | Intelligence | powerstats | Animated progress bar (blue) + value |
| 2 | Strength | powerstats | Animated progress bar (red) + value |
| 3 | Speed | powerstats | Animated progress bar (yellow) + value |
| 4 | Durability | powerstats | Animated progress bar (green) + value |
| 5 | Power | powerstats | Animated progress bar (purple) + value |
| 6 | Combat | powerstats | Animated progress bar (orange) + value |
| 7 | Race | appearance | Key–value row in the Appearance tab |
| 8 | Height (cm) | appearance | Key–value row in the Appearance tab |
| 9 | Weight (kg) | appearance | Key–value row in the Appearance tab |
| 10 | Eye color | appearance | Key–value row in the Appearance tab |
| 11 | Alignment | biography | Coloured badge under the name (good green, bad red, neutral grey) |
| 12 | Publisher | biography | Secondary text next to the badge |
| 13 | Full name | biography | Key–value row in the Bio tab |
| 14 | Place of birth | biography | Key–value row in the Bio tab |
| 15 | First appearance | biography | Key–value row in the Bio tab |

The power bars fill one after another when the page opens and again each time the Stats tab is selected. The tabs switch with a fade animation.

## Screenshots

| List | Detail — Stats | Detail — Appearance | Detail — Bio |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/list.png" width="200"> | <img src="screenshots/detail-1.png" width="200"> | <img src="screenshots/detail-2.png" width="200"> | <img src="screenshots/detail-3.png" width="200"> |