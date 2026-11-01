import Foundation


struct FavoriteItem {
    let title: String
    let subtitle: String
    let imageName: String
    let rating: Int
}


enum FavoritesLibrary {
    static let movies: [FavoriteItem] = [
        FavoriteItem(title: "Movie 1", subtitle: "Director • 2001", imageName: "movie01", rating: 5),
        FavoriteItem(title: "Movie 2 With A Very Long Title That Should Wrap Onto Several Lines",
                     subtitle: "Director • 2002", imageName: "movie02", rating: 4),
        FavoriteItem(title: "Movie 3", subtitle: "Director • 2003", imageName: "movie03", rating: 3),
        FavoriteItem(title: "Movie 4", subtitle: "Director • 2004", imageName: "movie04", rating: 2),
        FavoriteItem(title: "Movie 5", subtitle: "Director • 2005", imageName: "movie05", rating: 1),
        FavoriteItem(title: "Movie 6", subtitle: "Director • 2006", imageName: "movie06", rating: 0),
        FavoriteItem(title: "Movie 7", subtitle: "Director • 2007", imageName: "movie07", rating: 5),
        FavoriteItem(title: "Movie 8", subtitle: "Director • 2008", imageName: "movie08", rating: 4),
        FavoriteItem(title: "Movie 9", subtitle: "Director • 2009", imageName: "movie09", rating: 3),
        FavoriteItem(title: "Movie 10", subtitle: "Director • 2010", imageName: "movie10", rating: 2),
        FavoriteItem(title: "Movie 11", subtitle: "Director • 2011", imageName: "movie11", rating: 1),
        FavoriteItem(title: "Movie 12", subtitle: "Director • 2012", imageName: "movie12", rating: 5),
        FavoriteItem(title: "Movie 13", subtitle: "Director • 2013", imageName: "movie13", rating: 4),
        FavoriteItem(title: "Movie 14", subtitle: "Director • 2014", imageName: "movie14", rating: 3),
        FavoriteItem(title: "Movie 15", subtitle: "Director • 2015", imageName: "movie15", rating: 2),
        FavoriteItem(title: "Movie 16", subtitle: "Director • 2016", imageName: "movie16", rating: 1),
        FavoriteItem(title: "Movie 17", subtitle: "Director • 2017", imageName: "movie17", rating: 5),
        FavoriteItem(title: "Movie 18", subtitle: "Director • 2018", imageName: "movie18", rating: 4),
        FavoriteItem(title: "Movie 19", subtitle: "Director • 2019", imageName: "movie19", rating: 3),
        FavoriteItem(title: "Movie 20", subtitle: "Director • 2020", imageName: "movie20", rating: 0)
    ]
}
