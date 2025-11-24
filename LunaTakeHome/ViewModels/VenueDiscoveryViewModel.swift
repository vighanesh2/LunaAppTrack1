//
//  VenueDiscoveryViewModel.swift
//  Luna
//
//  Created for Luna Take Home
//

import Foundation
import Combine

@MainActor
class VenueDiscoveryViewModel: ObservableObject {
    @Published var venues: [Venue] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedCategory: VenueCategory?
    
    private let interestViewModel: InterestViewModel
    
    init(interestViewModel: InterestViewModel) {
        self.interestViewModel = interestViewModel
        loadVenues()
    }
    
    func loadVenues() {
        isLoading = true
        
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            self?.venues = MockData.venues
            self?.isLoading = false
        }
    }
    
    var filteredVenues: [Venue] {
        guard let category = selectedCategory else {
            return venues
        }
        return venues.filter { $0.category == category }
    }
    
    func getInterestedUsers(for venueId: String) -> [User] {
        let interests = interestViewModel.interests.filter { $0.venueId == venueId }
        let userIds = interests.map { $0.userId }
        return MockData.users.filter { userIds.contains($0.id) }
    }
    
    func getInterestCount(for venueId: String) -> Int {
        interestViewModel.interests.filter { $0.venueId == venueId }.count
    }
    
    func getFriendCount(for venueId: String) -> Int {
        let interestedUsers = getInterestedUsers(for: venueId)
        return interestedUsers.filter { $0.isFriend }.count
    }
}
