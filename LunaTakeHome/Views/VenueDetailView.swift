//
//  VenueDetailView.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI
import MapKit

struct VenueDetailView: View {
    let venue: Venue
    let interestedUsers: [User]
    let isInterested: Bool
    let currentInterestLevel: InterestLevel?
    let onInterestToggle: () -> Void
    let onInterestLevelChange: (InterestLevel) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var showingInterestLevelPicker = false
    @State private var region: MKCoordinateRegion
    
    init(venue: Venue,
         interestedUsers: [User],
         isInterested: Bool,
         currentInterestLevel: InterestLevel?,
         onInterestToggle: @escaping () -> Void,
         onInterestLevelChange: @escaping (InterestLevel) -> Void) {
        self.venue = venue
        self.interestedUsers = interestedUsers
        self.isInterested = isInterested
        self.currentInterestLevel = currentInterestLevel
        self.onInterestToggle = onInterestToggle
        self.onInterestLevelChange = onInterestLevelChange
        
        _region = State(initialValue: MKCoordinateRegion(
            center: venue.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        ))
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Hero image
                    heroImageView
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Title and basic info
                        venueHeaderView
                        
                        Divider()
                        
                        // Description
                        Text(venue.description)
                            .font(.body)
                            .foregroundColor(.secondary)
                        
                        // Tags
                        tagsView
                        
                        Divider()
                        
                        // Interested users section
                        interestedUsersSection
                        
                        Divider()
                        
                        // Location
                        locationSection
                        
                        // Action buttons
                        actionButtonsView
                    }
                    .padding()
                }
            }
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
    
    private var heroImageView: some View {
        ZStack(alignment: .topTrailing) {
            Rectangle()
                .fill(LinearGradient(
                    colors: [Color.blue.opacity(0.4), Color.purple.opacity(0.4)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(height: 300)
                .overlay(
                    Image(systemName: "photo.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.white.opacity(0.6))
                )
            
            InterestButton(isInterested: isInterested, action: onInterestToggle)
                .padding()
        }
    }
    
    private var venueHeaderView: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: venue.category.icon)
                    .foregroundColor(.blue)
                Text(venue.category.rawValue)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("•")
                    .foregroundColor(.secondary)
                Text(venue.priceString)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
            }
            
            Text(venue.name)
                .font(.title)
                .fontWeight(.bold)
            
            HStack {
                HStack(spacing: 2) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", venue.rating))
                        .fontWeight(.semibold)
                }
                .font(.subheadline)
                
                Spacer()
            }
        }
    }
    
    private var tagsView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(venue.tags, id: \.self) { tag in
                    Text(tag)
                        .font(.caption)
                        .fontWeight(.medium)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .cornerRadius(14)
                }
            }
        }
    }
    
    private var interestedUsersSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Who's Interested")
                    .font(.headline)
                
                Spacer()
                
                Text("\(interestedUsers.count) \(interestedUsers.count == 1 ? "person" : "people")")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            if !interestedUsers.isEmpty {
                ForEach(interestedUsers.prefix(5)) { user in
                    UserRow(user: user)
                }
                
                if interestedUsers.count > 5 {
                    Button(action: {}) {
                        HStack {
                            Text("See all \(interestedUsers.count) interested users")
                                .font(.subheadline)
                                .foregroundColor(.blue)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.top, 4)
                }
            } else {
                Text("Be the first to show interest!")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.vertical, 8)
            }
        }
    }
    
    private var locationSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Location")
                .font(.headline)
            
            Text(venue.address)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Map(coordinateRegion: .constant(region), annotationItems: [venue]) { venue in
                MapMarker(coordinate: venue.coordinate, tint: .blue)
            }
            .frame(height: 200)
            .cornerRadius(12)
            .allowsHitTesting(false)
        }
    }
    
    private var actionButtonsView: some View {
        VStack(spacing: 12) {
            if isInterested {
                Button(action: { showingInterestLevelPicker.toggle() }) {
                    HStack {
                        Image(systemName: currentInterestLevel?.icon ?? "heart")
                        Text(currentInterestLevel?.rawValue ?? "Set Interest Level")
                            .fontWeight(.semibold)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .font(.caption)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(12)
                }
                .confirmationDialog("Interest Level", isPresented: $showingInterestLevelPicker) {
                    ForEach(InterestLevel.allCases, id: \.self) { level in
                        Button(level.rawValue) {
                            onInterestLevelChange(level)
                        }
                    }
                }
            }
            
            Button(action: {}) {
                HStack {
                    Image(systemName: "message")
                    Text("Invite Friends")
                        .fontWeight(.semibold)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            
            Button(action: {}) {
                HStack {
                    Image(systemName: "square.and.arrow.up")
                    Text("Share Venue")
                        .fontWeight(.semibold)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.gray.opacity(0.15))
                .foregroundColor(.primary)
                .cornerRadius(12)
            }
        }
        .padding(.top, 8)
    }
}

struct UserRow: View {
    let user: User
    
    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(user.avatarColor.gradient)
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: "person.fill")
                        .font(.system(size: 20))
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(user.name)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    if user.isFriend {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.caption2)
                            .foregroundColor(.blue)
                    }
                }
                
                if user.mutualFriends > 0 {
                    Text("\(user.mutualFriends) mutual friends")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "message.fill")
                    .font(.subheadline)
                    .foregroundColor(.blue)
                    .frame(width: 36, height: 36)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(18)
            }
        }
        .padding(.vertical, 4)
    }
}
