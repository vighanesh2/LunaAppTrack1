//
//  InterestListView.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI

struct InterestListView: View {
    @ObservedObject var interestViewModel: InterestViewModel
    let venues: [Venue]
    @Environment(\.dismiss) private var dismiss
    
    private var interestedVenues: [Venue] {
        interestViewModel.getUserInterestedVenues(venues: venues)
    }
    
    var body: some View {
        NavigationView {
            Group {
                if interestedVenues.isEmpty {
                    emptyStateView
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(interestedVenues) { venue in
                                InterestListCard(
                                    venue: venue,
                                    interestLevel: interestViewModel.getInterestLevel(venueId: venue.id),
                                    onRemove: {
                                        withAnimation {
                                            interestViewModel.removeInterest(venueId: venue.id)
                                        }
                                    },
                                    onLevelChange: { level in
                                        interestViewModel.updateInterestLevel(venueId: venue.id, level: level)
                                    }
                                )
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("My Interests")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart.slash")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("No Saved Interests")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Start exploring venues and tap the heart icon to save places you want to visit!")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: { dismiss() }) {
                Text("Explore Venues")
                    .fontWeight(.semibold)
                    .padding()
                    .frame(maxWidth: 200)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.top, 8)
        }
        .padding()
    }
}

struct InterestListCard: View {
    let venue: Venue
    let interestLevel: InterestLevel?
    let onRemove: () -> Void
    let onLevelChange: (InterestLevel) -> Void
    
    @State private var showingLevelPicker = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Rectangle()
                    .fill(LinearGradient(
                        colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 80, height: 80)
                    .cornerRadius(12)
                    .overlay(
                        Image(systemName: "photo")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.6))
                    )
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(venue.name)
                        .font(.headline)
                    
                    HStack(spacing: 4) {
                        Image(systemName: venue.category.icon)
                            .font(.caption)
                        Text(venue.category.rawValue)
                            .font(.caption)
                        Text("•")
                            .font(.caption)
                        Text(venue.priceString)
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.secondary)
                    
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", venue.rating))
                            .font(.caption)
                            .fontWeight(.semibold)
                    }
                }
                
                Spacer()
                
                Button(action: onRemove) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(.pink)
                        .frame(width: 36, height: 36)
                        .background(Color.pink.opacity(0.1))
                        .cornerRadius(18)
                }
            }
            
            // Interest level
            if let level = interestLevel {
                Button(action: { showingLevelPicker.toggle() }) {
                    HStack {
                        Image(systemName: level.icon)
                        Text(level.rawValue)
                            .fontWeight(.medium)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .font(.caption)
                    }
                    .font(.subheadline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(8)
                }
                .confirmationDialog("Change Interest Level", isPresented: $showingLevelPicker) {
                    ForEach(InterestLevel.allCases, id: \.self) { newLevel in
                        Button(newLevel.rawValue) {
                            onLevelChange(newLevel)
                        }
                    }
                }
            }
            
            // Action buttons
            HStack(spacing: 8) {
                Button(action: {}) {
                    HStack {
                        Image(systemName: "person.2")
                        Text("Invite")
                    }
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                
                Button(action: {}) {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                        Text("Share")
                    }
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(Color.gray.opacity(0.15))
                    .foregroundColor(.primary)
                    .cornerRadius(10)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
}
