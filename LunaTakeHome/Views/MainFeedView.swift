//
//  MainFeedView.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI

struct MainFeedView: View {
    @StateObject private var interestViewModel = InterestViewModel()
    @StateObject private var venueViewModel: VenueDiscoveryViewModel
    @State private var selectedVenue: Venue?
    @State private var showingInterestList = false
    @State private var searchText = ""
    
    init() {
        let interestVM = InterestViewModel()
        _interestViewModel = StateObject(wrappedValue: interestVM)
        _venueViewModel = StateObject(wrappedValue: VenueDiscoveryViewModel(interestViewModel: interestVM))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                if venueViewModel.isLoading {
                    ProgressView("Loading venues...")
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            // Category filter
                            categoryFilterView
                            
                            // Venue cards
                            ForEach(venueViewModel.filteredVenues) { venue in
                                VenueCard(
                                    venue: venue,
                                    interestedUsers: venueViewModel.getInterestedUsers(for: venue.id),
                                    isInterested: interestViewModel.isInterested(venueId: venue.id),
                                    onInterestTap: {
                                        withAnimation(.spring(response: 0.3)) {
                                            interestViewModel.toggleInterest(venueId: venue.id)
                                        }
                                    },
                                    onCardTap: {
                                        selectedVenue = venue
                                    }
                                )
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Discover")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingInterestList = true }) {
                        Image(systemName: "heart.circle.fill")
                            .foregroundColor(.pink)
                    }
                }
                
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { venueViewModel.loadVenues() }) {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .sheet(item: $selectedVenue) { venue in
                VenueDetailView(
                    venue: venue,
                    interestedUsers: venueViewModel.getInterestedUsers(for: venue.id),
                    isInterested: interestViewModel.isInterested(venueId: venue.id),
                    currentInterestLevel: interestViewModel.getInterestLevel(venueId: venue.id),
                    onInterestToggle: {
                        interestViewModel.toggleInterest(venueId: venue.id)
                    },
                    onInterestLevelChange: { level in
                        if interestViewModel.isInterested(venueId: venue.id) {
                            interestViewModel.updateInterestLevel(venueId: venue.id, level: level)
                        } else {
                            interestViewModel.addInterest(venueId: venue.id, level: level)
                        }
                    }
                )
            }
            .sheet(isPresented: $showingInterestList) {
                InterestListView(
                    interestViewModel: interestViewModel,
                    venues: venueViewModel.venues
                )
            }
        }
    }
    
    private var categoryFilterView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                CategoryChip(
                                    title: "All",
                                    icon: "square.grid.2x2",
                                    isSelected: venueViewModel.selectedCategory == nil,
                                    action: { venueViewModel.selectedCategory = nil }
                                )
                                
                                ForEach(VenueCategory.allCases, id: \.self) { category in
                                    CategoryChip(
                                        title: category.rawValue,
                                        icon: category.icon,
                                        isSelected: venueViewModel.selectedCategory == category,
                                        action: {
                                            venueViewModel.selectedCategory =
                                                venueViewModel.selectedCategory == category ? nil : category
                                        }
                                    )
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }

                struct CategoryChip: View {
                    let title: String
                    let icon: String
                    let isSelected: Bool
                    let action: () -> Void
                    
                    var body: some View {
                        Button(action: action) {
                            HStack(spacing: 6) {
                                Image(systemName: icon)
                                    .font(.caption)
                                Text(title)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                Capsule()
                                    .fill(isSelected ? Color.blue : Color.gray.opacity(0.15))
                            )
                            .foregroundColor(isSelected ? .white : .primary)
                        }
                        .animation(.spring(response: 0.3), value: isSelected)
                    }
                }
