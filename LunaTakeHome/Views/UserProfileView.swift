//
//  UserProfileView.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI

struct UserProfileView: View {
    let user: User
    let venues: [Venue]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Profile header
                VStack(spacing: 16) {
                    Circle()
                        .fill(user.avatarColor.gradient)
                        .frame(width: 100, height: 100)
                        .overlay(
                            Image(systemName: "person.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white)
                        )
                    
                    VStack(spacing: 4) {
                        HStack {
                            Text(user.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            if user.isFriend {
                                Image(systemName: "checkmark.seal.fill")
                                    .foregroundColor(.blue)
                            }
                        }
                        
                        if user.mutualFriends > 0 {
                            Text("\(user.mutualFriends) mutual friends")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Text(user.bio)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    // Interests
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(user.interests, id: \.self) { interest in
                                Text(interest)
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.purple.opacity(0.1))
                                    .foregroundColor(.purple)
                                    .cornerRadius(14)
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Action buttons
                    HStack(spacing: 12) {
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "message.fill")
                                Text("Message")
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                        
                        if !user.isFriend {
                            Button(action: {}) {
                                HStack {
                                    Image(systemName: "person.badge.plus")
                                    Text("Add")
                                        .fontWeight(.semibold)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.gray.opacity(0.15))
                                .foregroundColor(.primary)
                                .cornerRadius(12)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical)
                
                Divider()
                    .padding(.horizontal)
                
                // Interested venues
                VStack(alignment: .leading, spacing: 12) {
                    Text("\(user.name.split(separator: " ").first ?? "User")'s Interested Venues")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    if venues.isEmpty {
                        Text("No venues yet")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .padding()
                    } else {
                        ForEach(venues) { venue in
                            VenueListItem(venue: venue)
                                .padding(.horizontal)
                        }
                    }
                }
                .padding(.vertical)
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct VenueListItem: View {
    let venue: Venue
    
    var body: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(LinearGradient(
                    colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(width: 60, height: 60)
                .cornerRadius(8)
                .overlay(
                    Image(systemName: "photo")
                        .foregroundColor(.white.opacity(0.6))
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(venue.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                
                HStack(spacing: 4) {
                    Image(systemName: venue.category.icon)
                        .font(.caption2)
                    Text(venue.category.rawValue)
                        .font(.caption)
                    Text("•")
                        .font(.caption)
                    Text(venue.priceString)
                        .font(.caption)
                        .fontWeight(.semibold)
                }
                .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(12)
    }
}
