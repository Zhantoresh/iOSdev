import Foundation


struct FavoriteItem {
    let title: String
    let subtitle: String
    let imageName: String
    let rating: Double
}


enum FavoritesLibrary {
    static let movies: [FavoriteItem] = [
        FavoriteItem(title: "Shutter Island", subtitle: "Martin Scorsese • 2010",
                     imageName: "shutterIsland", rating: 4.5),
        FavoriteItem(title: "Joker", subtitle: "Todd Phillips • 2019",
                     imageName: "joker", rating: 5),
        FavoriteItem(title: "Interstellar", subtitle: "Christopher Nolan • 2014",
                     imageName: "interstellar", rating: 5),
        FavoriteItem(title: "The Gentlemen", subtitle: "Guy Ritchie • 2019",
                     imageName: "theGentlemen", rating: 4.5),
        FavoriteItem(title: "Green Book", subtitle: "Peter Farrelly • 2018",
                     imageName: "greenBook", rating: 4.5),
        FavoriteItem(title: "The Matrix", subtitle: "The Wachowskis • 1999",
                     imageName: "theMatrix", rating: 5),
        FavoriteItem(title: "The Maze Runner", subtitle: "Wes Ball • 2014",
                     imageName: "mazeRunner", rating: 4),
        FavoriteItem(title: "Forrest Gump", subtitle: "Robert Zemeckis • 1994",
                     imageName: "forrestGump", rating: 4),
        FavoriteItem(title: "The Intouchables", subtitle: "Olivier Nakache & Éric Toledano • 2011",
                     imageName: "theIntouchables", rating: 5),
        FavoriteItem(title: "Yes Man", subtitle: "Peyton Reed • 2008",
                     imageName: "yesMan", rating: 4),
        FavoriteItem(title: "Guardians of the Galaxy Vol. 3", subtitle: "James Gunn • 2023",
                     imageName: "guardiansOfTheGalaxy3", rating: 5),
        FavoriteItem(title: "Spider-Man 2", subtitle: "Sam Raimi • 2004",
                     imageName: "spiderMan2", rating: 4.5),
        FavoriteItem(title: "The Dark Knight", subtitle: "Christopher Nolan • 2008",
                     imageName: "theDarkKnight", rating: 4),
        FavoriteItem(title: "Logan", subtitle: "James Mangold • 2017",
                     imageName: "logan", rating: 4),
        FavoriteItem(title: "Avengers: Infinity War", subtitle: "Anthony & Joe Russo • 2018",
                     imageName: "avengersInfinityWar", rating: 5),
        FavoriteItem(title: "El Camino: A Breaking Bad Movie", subtitle: "Vince Gilligan • 2019",
                     imageName: "elCamino", rating: 3.5),
        FavoriteItem(title: "Bruce Almighty", subtitle: "Tom Shadyac • 2003",
                     imageName: "bruceAlmighty", rating: 4),
        FavoriteItem(title: "Iron Man", subtitle: "Jon Favreau • 2008",
                     imageName: "ironMan", rating: 4.5),
        FavoriteItem(title: "The Pursuit of Happyness", subtitle: "Gabriele Muccino • 2006",
                     imageName: "pursuitOfHappyness", rating: 5),
        FavoriteItem(title: "Limitless", subtitle: "Neil Burger • 2011",
                     imageName: "limitless", rating: 3.5)
    ]
}
