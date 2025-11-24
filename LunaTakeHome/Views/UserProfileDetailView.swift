//
//  UserProfileDetailView.swift
//  Luna
//

import SwiftUI

struct UserProfileDetailView: View {
    let user: User
    @ObservedObject var interestViewModel: InterestViewModel
    @Environment(\.dismiss) private var dismiss
    
    private var commonInterests: [Venue] {
        let userInterests = MockData.interests.filter { $0.userId == user.id }
        let venueIds = Set(userInterests.map { $0.venueId })
        return MockData.venues.filter { venueIds.contains($0.id) }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile header
                    VStack(spacing: 16) {
                        Circle()
                            .fill(user.avatarColor.gradient)
                            .frame(width: 120, height: 120)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.system(size: 60))
                                    .foregroundColor(.white)
                            )
                            .overlay(
                                Circle()
                                    .stroke(Color.white, lineWidth: 4)
                                    .shadow(radius: 10)
                            )
                        
                        VStack(spacing: 6) {
                            HStack(spacing: 8) {
                                Text(user.name)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                
                                if user.isFriend {
                                    Image(systemName: "checkmark.seal.fill")
                                        .foregroundColor(.blue)
                                        .font(.title3)
                                }
                            }
                            
                            if user.mutualFriends > 0 {
                                Text("\(user.mutualFriends) mutual friend\(user.mutualFriends == 1 ? "" : "s")")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        
                        Text(user.bio)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                        
                        // Interests tags
                        FlowLayout(spacing: 8) {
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
                        .padding(.horizontal, 32)
                        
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
                                        Text("Add Friend")
                                            .fontWeight(.semibold)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.gray.opacity(0.1))
                                    .foregroundColor(.primary)
                                    .cornerRadius(12)
                                }
                            }
                        }
                        .padding(.horizontal, 32)
                    }
                    .padding(.vertical)
                    
                    Divider()
                    
                    // Common interests section
                    if !commonInterests.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("\(user.name.split(separator: " ").first ?? "User") wants to visit")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ForEach(commonInterests) { venue in
                                VenueCompactCard(
                                    venue: venue,
                                    isUserInterested: interestViewModel.isInterested(venueId: venue.id)
                                )
                                .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.vertical)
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
}

struct VenueCompactCard: View {
    let venue: Venue
    let isUserInterested: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            // Thumbnail
            LinearGradient(
                colors: [
                    Color(hue: Double(abs(venue.id.hashValue)) / Double(Int.max), saturation: 0.6, brightness: 0.5),
                    Color(hue: Double(abs(venue.id.hashValue)) / Double(Int.max), saturation: 0.4, brightness: 0.3)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(width: 80, height: 80)
            .cornerRadius(12)
            .overlay(
                Image(systemName: "play.circle.fill")
                    .font(.title2)
                    .foregroundColor(.white.opacity(0.7))
            )
            
            // Info
            VStack(alignment: .leading, spacing: 6) {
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
                    Image(systemName: "star.fill")
                        .font(.caption2)
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", venue.rating))
                        .font(.caption)
                }
                .foregroundColor(.secondary)
                
                if isUserInterested {
                    HStack(spacing: 4) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.caption2)
                            .foregroundColor(.green)
                        Text("You're also interested")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.green)
                    }
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}
