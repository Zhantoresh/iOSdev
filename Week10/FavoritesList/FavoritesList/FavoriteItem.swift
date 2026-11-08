import Foundation

struct FavoriteItem {
    let title: String
    let subtitle: String
    let imageName: String
    let rating: Double
    let description: String
}


enum FavoritesLibrary {
    static let movies: [FavoriteItem] = [
        FavoriteItem(
            title: "Shutter Island", subtitle: "Martin Scorsese • 2010",
            imageName: "shutterIsland", rating: 4.5,
            description: "In 1954, U.S. Marshal Teddy Daniels arrives at a hospital for the criminally insane on an isolated island to investigate a missing patient. As a storm cuts the island off from the mainland, the staff's answers start to feel rehearsed. The deeper Teddy digs, the less certain he becomes about what is real."
        ),
        FavoriteItem(
            title: "Joker", subtitle: "Todd Phillips • 2019",
            imageName: "joker", rating: 5,
            description: "Arthur Fleck is a struggling party clown and aspiring comedian in Gotham City who lives with his ailing mother. Ignored by society and pushed to the edge by cruelty, he slowly loses his grip on himself. His transformation into the Joker sparks unrest across the whole city."
        ),
        FavoriteItem(
            title: "Interstellar", subtitle: "Christopher Nolan • 2014",
            imageName: "interstellar", rating: 5,
            description: "With Earth's crops failing, former pilot Cooper joins a NASA mission through a wormhole near Saturn. The crew searches for a planet that could become humanity's new home. Time works differently out there, and every decision costs him years with the family he left behind."
        ),
        FavoriteItem(
            title: "The Gentlemen", subtitle: "Guy Ritchie • 2019",
            imageName: "theGentlemen", rating: 4.5,
            description: "Mickey Pearson, an American who built a cannabis empire in London, decides to sell his business and retire. News of the deal sets off a chain of schemes, bribes and betrayals among rival gangsters. A sly private investigator tells the whole story with plenty of twists and dark humor."
        ),
        FavoriteItem(
            title: "Green Book", subtitle: "Peter Farrelly • 2018",
            imageName: "greenBook", rating: 4.5,
            description: "In 1962, bouncer Tony Lip is hired to drive the pianist Don Shirley on a concert tour through the American South. They rely on the Green Book, a guide to places that would serve Black travelers. On the road, two very different men build an unlikely friendship."
        ),
        FavoriteItem(
            title: "The Matrix", subtitle: "The Wachowskis • 1999",
            imageName: "theMatrix", rating: 5,
            description: "Hacker Thomas Anderson, known as Neo, senses that something is wrong with the world around him. The rebel leader Morpheus reveals that reality is a simulation built by machines to control humanity. Neo joins the fight and learns he may be the One who can bend the rules of the Matrix."
        ),
        FavoriteItem(
            title: "The Maze Runner", subtitle: "Wes Ball • 2014",
            imageName: "mazeRunner", rating: 4,
            description: "Thomas wakes up in a rising lift with no memory except his own name and arrives in the Glade, a clearing surrounded by a giant maze. The boys who live there send runners into the maze every day to search for a way out. Thomas's arrival changes everything, and the maze starts to reveal its secrets."
        ),
        FavoriteItem(
            title: "Forrest Gump", subtitle: "Robert Zemeckis • 1994",
            imageName: "forrestGump", rating: 4,
            description: "Forrest Gump is a kind man from Alabama with a slow mind and a big heart. Without ever meaning to, he takes part in some of the most important moments in American history. Through it all, he never stops loving his childhood friend Jenny."
        ),
        FavoriteItem(
            title: "The Intouchables", subtitle: "Olivier Nakache & Éric Toledano • 2011",
            imageName: "theIntouchables", rating: 5,
            description: "Philippe, a wealthy aristocrat paralyzed after a paragliding accident, hires Driss, a young man from the suburbs, as his caregiver. Driss has no experience and little patience for etiquette, but he treats Philippe as an equal. Their unlikely friendship, inspired by a true story, changes both of their lives."
        ),
        FavoriteItem(
            title: "Yes Man", subtitle: "Peyton Reed • 2008",
            imageName: "yesMan", rating: 4,
            description: "Carl Allen is a bank loan officer who says no to almost everything and has shut himself off from life. After a self-help seminar, he promises to say yes to every opportunity that comes his way. The new rule brings him romance, a promotion and plenty of chaos."
        ),
        FavoriteItem(
            title: "Guardians of the Galaxy Vol. 3", subtitle: "James Gunn • 2023",
            imageName: "guardiansOfTheGalaxy3", rating: 5,
            description: "Still grieving the loss of Gamora, Peter Quill leads the Guardians from their new home on Knowhere. When Rocket is badly wounded, the team must uncover his past to save his life. Their mission brings them face to face with the High Evolutionary, the scientist who created Rocket."
        ),
        FavoriteItem(
            title: "Spider-Man 2", subtitle: "Sam Raimi • 2004",
            imageName: "spiderMan2", rating: 4.5,
            description: "Peter Parker struggles to balance college, work and his secret life as Spider-Man, and his powers begin to fade. Meanwhile, a failed experiment turns the scientist Otto Octavius into the dangerous Doctor Octopus. Peter has to decide what he is willing to give up to protect the people he loves."
        ),
        FavoriteItem(
            title: "The Dark Knight", subtitle: "Christopher Nolan • 2008",
            imageName: "theDarkKnight", rating: 4,
            description: "Batman, Lieutenant Gordon and district attorney Harvey Dent join forces to take down organized crime in Gotham. Their plan is shaken by the Joker, a criminal who wants nothing but chaos. Batman is pushed to his limits as the Joker tests where the line between hero and villain really lies."
        ),
        FavoriteItem(
            title: "Logan", subtitle: "James Mangold • 2017",
            imageName: "logan", rating: 4,
            description: "In 2029, mutants have almost disappeared, and an aging, weakened Logan cares for an ill Charles Xavier near the Mexican border. Their quiet life ends when they meet Laura, a young mutant with powers very similar to Logan's. To keep her safe, Logan sets off on one last journey across the country."
        ),
        FavoriteItem(
            title: "Avengers: Infinity War", subtitle: "Anthony & Joe Russo • 2018",
            imageName: "avengersInfinityWar", rating: 5,
            description: "Thanos sets out to collect all six Infinity Stones so he can wipe out half of all life in the universe with a snap. The Avengers and the Guardians of the Galaxy try to stop him on Earth and on distant worlds. Divided and outmatched, the heroes face their hardest battle yet."
        ),
        FavoriteItem(
            title: "El Camino: A Breaking Bad Movie", subtitle: "Vince Gilligan • 2019",
            imageName: "elCamino", rating: 3.5,
            description: "After escaping captivity, Jesse Pinkman is on the run from the police across Albuquerque. He has to face his past and gather enough money to disappear for good. The film continues Jesse's story right after the final episode of Breaking Bad."
        ),
        FavoriteItem(
            title: "Bruce Almighty", subtitle: "Tom Shadyac • 2003",
            imageName: "bruceAlmighty", rating: 4,
            description: "TV reporter Bruce Nolan blames God for everything that goes wrong in his life. God answers by giving Bruce all of His powers to see if he can do a better job. Bruce soon learns that answering everyone's prayers is much harder than it looks."
        ),
        FavoriteItem(
            title: "Iron Man", subtitle: "Jon Favreau • 2008",
            imageName: "ironMan", rating: 4.5,
            description: "Billionaire inventor Tony Stark is captured during a weapons demonstration in Afghanistan. To escape, he builds a powered suit of armor and starts to rethink what his company does. Back home, he upgrades the suit and becomes Iron Man."
        ),
        FavoriteItem(
            title: "The Pursuit of Happyness", subtitle: "Gabriele Muccino • 2006",
            imageName: "pursuitOfHappyness", rating: 5,
            description: "Chris Gardner, a struggling salesman in San Francisco, is left to raise his young son alone. He takes an unpaid internship at a brokerage firm while the two of them face homelessness. Based on a true story, the film follows his fight to build a better life for his son."
        ),
        FavoriteItem(
            title: "Limitless", subtitle: "Neil Burger • 2011",
            imageName: "limitless", rating: 3.5,
            description: "Writer Eddie Morra is stuck in a creative rut until he tries a pill called NZT-48. The drug lets him use his brain to its full potential, and his life changes overnight. But success attracts dangerous people who want the pills for themselves."
        )
    ]
}
