//
//  VenueCard.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI

struct VenueCard: View {
    let venue: Venue
    let interestedUsers: [User]
    let isInterested: Bool
    let onInterestTap: () -> Void
    let onCardTap: () -> Void
    
    var body: some View {
        Button(action: onCardTap) {
            VStack(alignment: .leading, spacing: 0) {
                // Image with gradient overlay
                ZStack(alignment: .topTrailing) {
                    Rectangle()
                        .fill(LinearGradient(
                            colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(height: 220)
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 50))
                                .foregroundColor(.white.opacity(0.6))
                        )
                    
                    // Interest button overlay
                    InterestButton(isInterested: isInterested, action: onInterestTap)
                        .padding(12)
                }
                
                // Content
                VStack(alignment: .leading, spacing: 12) {
                    // Title and category
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(venue.name)
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)
                            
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
                        }
                        
                        Spacer()
                        
                        // Rating
                        HStack(spacing: 2) {
                            Image(systemName: "star.fill")
                                .font(.caption)
                                .foregroundColor(.yellow)
                            Text(String(format: "%.1f", venue.rating))
                                .font(.caption)
                                .fontWeight(.semibold)
                        }
                    }
                    
                    // Social proof
                    if !interestedUsers.isEmpty {
                        SocialProofBadge(users: interestedUsers)
                    }
                    
                    // Description
                    Text(venue.description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                    
                    // Tags
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(venue.tags, id: \.self) { tag in
                                Text(tag)
                                    .font(.caption)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(Color.blue.opacity(0.1))
                                    .foregroundColor(.blue)
                                    .cornerRadius(12)
                            }
                        }
                    }
                }
                .padding(16)
            }
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
