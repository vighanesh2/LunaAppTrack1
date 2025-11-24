//
//  InterestViewModel.swift
//  Luna
//
//  Created for Luna Take Home
//

import Foundation
import Combine

@MainActor
class InterestViewModel: ObservableObject {
    @Published var interests: [Interest] = []
    @Published var userInterests: [Interest] = []
    
    init() {
        loadInterests()
    }
    
    func loadInterests() {
        interests = MockData.interests
        updateUserInterests()
    }
    
    func addInterest(venueId: String, level: InterestLevel = .interested) {
        let newInterest = Interest(
            userId: MockData.currentUser.id,
            venueId: venueId,
            interestLevel: level
        )
        
        // Remove existing interest if any
        interests.removeAll { $0.userId == MockData.currentUser.id && $0.venueId == venueId }
        
        interests.append(newInterest)
        updateUserInterests()
    }
    
    func removeInterest(venueId: String) {
        interests.removeAll { $0.userId == MockData.currentUser.id && $0.venueId == venueId }
        updateUserInterests()
    }
    
    func toggleInterest(venueId: String) {
        if isInterested(venueId: venueId) {
            removeInterest(venueId: venueId)
        } else {
            addInterest(venueId: venueId)
        }
    }
    
    func updateInterestLevel(venueId: String, level: InterestLevel) {
        if let index = interests.firstIndex(where: {
            $0.userId == MockData.currentUser.id && $0.venueId == venueId
        }) {
            var updatedInterest = interests[index]
            interests[index] = Interest(
                id: updatedInterest.id,
                userId: updatedInterest.userId,
                venueId: updatedInterest.venueId,
                timestamp: Date(),
                interestLevel: level,
                note: updatedInterest.note
            )
            updateUserInterests()
        }
    }
    
    func isInterested(venueId: String) -> Bool {
        interests.contains {
            $0.userId == MockData.currentUser.id && $0.venueId == venueId
        }
    }
    
    func getInterestLevel(venueId: String) -> InterestLevel? {
        interests.first {
            $0.userId == MockData.currentUser.id && $0.venueId == venueId
        }?.interestLevel
    }
    
    private func updateUserInterests() {
        userInterests = interests.filter { $0.userId == MockData.currentUser.id }
    }
    
    func getUserInterestedVenues(venues: [Venue]) -> [Venue] {
        let venueIds = userInterests.map { $0.venueId }
        return venues.filter { venueIds.contains($0.id) }
    }
}
