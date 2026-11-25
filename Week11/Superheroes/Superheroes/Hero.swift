import Foundation

struct Hero: Decodable {
    let id: Int
    let name: String
    let powerstats: Powerstats
    let appearance: Appearance
    let biography: Biography
    let images: Images

    struct Powerstats: Decodable {
        let intelligence: Int?
        let strength: Int?
        let speed: Int?
        let durability: Int?
        let power: Int?
        let combat: Int?
    }

    struct Appearance: Decodable {
        let gender: String?
        let race: String?
        let height: [String]?
        let weight: [String]?
        let eyeColor: String?
    }

    struct Biography: Decodable {
        let fullName: String?
        let placeOfBirth: String?
        let publisher: String?
        let alignment: String?
        let firstAppearance: String?
    }

    struct Images: Decodable {
        let md: String?
        let lg: String?
    }
}

// MARK: - Пол

enum Gender {
    case male
    case female
    case unknown
}



extension Hero {
    static let unknownText = "Unknown"

    var gender: Gender {
        switch appearance.gender?.lowercased() {
        case "male": return .male
        case "female": return .female
        default: return .unknown
        }
    }

    var fullNameText: String { biography.fullName?.meaningful ?? Hero.unknownText }
    var raceText: String { appearance.race?.meaningful ?? Hero.unknownText }
    var heightText: String { appearance.height?.last?.meaningful ?? Hero.unknownText }
    var weightText: String { appearance.weight?.last?.meaningful ?? Hero.unknownText }
    var eyeColorText: String { appearance.eyeColor?.meaningful ?? Hero.unknownText }
    var publisherText: String { biography.publisher?.meaningful ?? Hero.unknownText }
    var placeOfBirthText: String { biography.placeOfBirth?.meaningful ?? Hero.unknownText }
    var firstAppearanceText: String { biography.firstAppearance?.meaningful ?? Hero.unknownText }

    
    var alignmentText: String { biography.alignment?.meaningful?.capitalized ?? Hero.unknownText }

    
    var imageURL: URL? {
        guard let link = images.lg?.meaningful ?? images.md?.meaningful else { return nil }
        return URL(string: link)
    }
}



extension String {
    private static let emptyMarkers: Set<String> = ["", "-", "null", "0 cm", "0 kg", "- lb"]
    var meaningful: String? {
        let trimmed = trimmingCharacters(in: .whitespacesAndNewlines)
        return String.emptyMarkers.contains(trimmed.lowercased()) ? nil : trimmed
    }
}
