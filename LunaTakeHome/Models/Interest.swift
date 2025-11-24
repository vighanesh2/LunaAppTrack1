//
//  Interest.swift
//  Luna
//

import Foundation
import SwiftUI

struct Interest: Identifiable, Codable {
    let id: String
    let userId: String
    let venueId: String
    let timestamp: Date
    let interestLevel: InterestLevel
    let note: String?
    
    init(id: String = UUID().uuidString,
         userId: String,
         venueId: String,
         timestamp: Date = Date(),
         interestLevel: InterestLevel = .interested,
         note: String? = nil) {
        self.id = id
        self.userId = userId
        self.venueId = venueId
        self.timestamp = timestamp
        self.interestLevel = interestLevel
        self.note = note
    }
}

enum InterestLevel: String, Codable, CaseIterable {
    case interested = "Interested"
    case definitelyGoing = "Going"
    case maybe = "Maybe"
    
    var icon: String {
        switch self {
        case .interested: return "heart.fill"
        case .definitelyGoing: return "checkmark.circle.fill"
        case .maybe: return "questionmark.circle.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .interested: return .pink
        case .definitelyGoing: return .green
        case .maybe: return .orange
        }
    }
}
