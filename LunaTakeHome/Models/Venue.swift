//
//  Venue.swift
//  Luna
//

import Foundation
import CoreLocation

struct Venue: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let category: VenueCategory
    let description: String
    let videoName: String  // Changed from imageName
    let address: String
    let priceLevel: Int
    let rating: Double
    let latitude: Double
    let longitude: Double
    let tags: [String]
    let highlights: [String] // e.g., "Live Music Tonight", "Happy Hour"
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    var priceString: String {
        String(repeating: "$", count: priceLevel)
    }
}

enum VenueCategory: String, Codable, CaseIterable {
    case restaurant = "Restaurant"
    case bar = "Bar"
    case cafe = "Cafe"
    case club = "Club"
    case experience = "Experience"
    case event = "Event"
    
    var icon: String {
        switch self {
        case .restaurant: return "fork.knife"
        case .bar: return "wineglass"
        case .cafe: return "cup.and.saucer"
        case .club: return "music.note"
        case .experience: return "star"
        case .event: return "calendar"
        }
    }
}
