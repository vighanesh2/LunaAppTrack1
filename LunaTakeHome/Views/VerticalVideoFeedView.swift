//  VerticalVideoFeedView.swift
//  Luna
//

import SwiftUI

// Simple per-venue comments provider.
// You can move this to its own file or into a ViewModel later.
private struct VenueCommentsStore {
    static func comments(for venue: Venue) -> [Comment] {
        switch venue.videoName {
        case "beach_bar":
            return [
                Comment(authorName: "Maya", text: "Vibes are immaculate 🌊", avatarColor: .cyan),
                Comment(authorName: "Leo", text: "Live DJ on Fridays?", avatarColor: .purple),
                Comment(authorName: "Anya", text: "Best mojitos in town!", avatarColor: .pink),
                Comment(authorName: "Ravi", text: "Sunset there is unreal.", avatarColor: .teal)
            ]
        case "pizza_place":
            return [
                Comment(authorName: "Sam", text: "Crust looks perfect 🍕", avatarColor: .orange),
                Comment(authorName: "Jules", text: "Do they have gluten-free?", avatarColor: .mint),
                Comment(authorName: "Ike", text: "I go every weekend!", avatarColor: .green),
                Comment(authorName: "Nina", text: "Try the truffle slice!", avatarColor: .indigo)
            ]
        default:
            return [
                Comment(authorName: "Alex", text: "Looks fun 😄", avatarColor: .blue),
                Comment(authorName: "Tori", text: "Adding to my list!", avatarColor: .pink),
                Comment(authorName: "Chris", text: "What are the hours?", avatarColor: .purple),
                Comment(authorName: "Ben", text: "Where is this?", avatarColor: .orange)
            ]
        }
    }
}

struct VerticalVideoFeedView: View {
    @StateObject private var interestViewModel = InterestViewModel()
    @StateObject private var venueViewModel: VenueDiscoveryViewModel
    @StateObject private var userViewModel = UserMatchViewModel()
    
    @State private var currentIndex = 0
    @State private var dragOffset: CGFloat = 0
    @State private var showingInterestedUsers = false
    @State private var showingVenueDetail = false
    
    init() {
        let interestVM = InterestViewModel()
        _interestViewModel = StateObject(wrappedValue: interestVM)
        _venueViewModel = StateObject(wrappedValue: VenueDiscoveryViewModel(interestViewModel: interestVM))
    }
    
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            if !venueViewModel.venues.isEmpty {
                GeometryReader { geometry in
                    ZStack {
                        // Show 3 videos: previous, current, next
                        ForEach(Array(venueViewModel.venues.enumerated()), id: \.element.id) { index, venue in
                            if abs(index - currentIndex) <= 1 {
                                VenueVideoView(
                                    venue: venue,
                                    interestedUsers: venueViewModel.getInterestedUsers(for: venue.id),
                                    isInterested: interestViewModel.isInterested(venueId: venue.id),
                                    currentInterestLevel: interestViewModel.getInterestLevel(venueId: venue.id),
                                    onInterestTap: {
                                        withAnimation(.spring(response: 0.3)) {
                                            interestViewModel.toggleInterest(venueId: venue.id)
                                        }
                                    },
                                    onInterestedUsersTap: {
                                        showingInterestedUsers = true
                                    },
                                    onDetailTap: {
                                        showingVenueDetail = true
                                    },
                                    comments: VenueCommentsStore.comments(for: venue) // NEW
                                )
                                .frame(width: geometry.size.width, height: geometry.size.height)
                                .offset(y: CGFloat(index - currentIndex) * geometry.size.height + dragOffset)
                            }
                        }
                    }
                }
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            dragOffset = value.translation.height
                        }
                        .onEnded { value in
                            let threshold: CGFloat = 50
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                                if value.translation.height < -threshold && currentIndex < venueViewModel.venues.count - 1 {
                                    currentIndex += 1
                                } else if value.translation.height > threshold && currentIndex > 0 {
                                    currentIndex -= 1
                                }
                                dragOffset = 0
                            }
                        }
                )
            }
        }
        .sheet(isPresented: $showingInterestedUsers) {
            if currentIndex < venueViewModel.venues.count {
                InterestedUsersSheet(
                    venue: venueViewModel.venues[currentIndex],
                    users: venueViewModel.getInterestedUsers(for: venueViewModel.venues[currentIndex].id)
                )
            }
        }
        .sheet(isPresented: $showingVenueDetail) {
            if currentIndex < venueViewModel.venues.count {
                VenueDetailSheet(
                    venue: venueViewModel.venues[currentIndex],
                    interestedUsers: venueViewModel.getInterestedUsers(for: venueViewModel.venues[currentIndex].id),
                    isInterested: interestViewModel.isInterested(venueId: venueViewModel.venues[currentIndex].id),
                    onInterestToggle: {
                        interestViewModel.toggleInterest(venueId: venueViewModel.venues[currentIndex].id)
                    }
                )
            }
        }
    }
}
