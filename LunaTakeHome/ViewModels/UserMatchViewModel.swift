//
//  UserMatchViewModel.swift
//  Luna
//
//  Created for Luna Take Home
//

import Foundation
import SwiftUI
import Combine

@MainActor
class UserMatchViewModel: ObservableObject {
    @Published var users: [User] = []
    
    init() {
        loadUsers()
    }
    
    func loadUsers() {
        users = MockData.users
    }
    
    func getUserById(_ id: String) -> User? {
        users.first { $0.id == id }
    }
    
    func getVenuesForUser(_ userId: String, interests: [Interest], venues: [Venue]) -> [Venue] {
        let userInterests = interests.filter { $0.userId == userId }
        let venueIds = userInterests.map { $0.venueId }
        return venues.filter { venueIds.contains($0.id) }
    }
}
