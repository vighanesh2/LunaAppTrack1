//
//  InterestedUsersSheet.swift
//  Luna
//

import SwiftUI

struct InterestedUsersSheet: View {
    let venue: Venue
    let users: [User]
    @Environment(\.dismiss) private var dismiss
    
    var friendsInterested: [User] {
        users.filter { $0.isFriend }
    }
    
    var othersInterested: [User] {
        users.filter { !$0.isFriend }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(users.count) interested in")
                            .font(.title3)
                            .fontWeight(.bold)
                        Text(venue.name)
                            .font(.title2)
                            .fontWeight(.heavy)
                            .foregroundColor(.blue)
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Friends section
                    if !friendsInterested.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Friends")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ForEach(friendsInterested) { user in
                                UserInterestRow(user: user, showMutuals: true)
                            }
                        }
                    }
                    
                    // Others section
                    if !othersInterested.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Others")
                                .font(.headline)
                                .padding(.horizontal)
                                .padding(.top, 8)
                            
                            ForEach(othersInterested) { user in
                                UserInterestRow(user: user, showMutuals: true)
                            }
                        }
                    }
                    
                    // Invite CTA
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "person.badge.plus")
                            Text("Invite More Friends")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                                                .foregroundColor(.white)
                                                .cornerRadius(12)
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
                        }

                        struct UserInterestRow: View {
                            let user: User
                            let showMutuals: Bool
                            
                            var body: some View {
                                HStack(spacing: 12) {
                                    // Avatar
                                    Circle()
                                        .fill(user.avatarColor.gradient)
                                        .frame(width: 50, height: 50)
                                        .overlay(
                                            Image(systemName: "person.fill")
                                                .font(.system(size: 22))
                                                .foregroundColor(.white)
                                        )
                                    
                                    // User info
                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack(spacing: 6) {
                                            Text(user.name)
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                            
                                            if user.isFriend {
                                                Image(systemName: "checkmark.seal.fill")
                                                    .font(.caption)
                                                    .foregroundColor(.blue)
                                            }
                                        }
                                        
                                        if showMutuals && user.mutualFriends > 0 {
                                            Text("\(user.mutualFriends) mutual friend\(user.mutualFriends == 1 ? "" : "s")")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        } else {
                                            Text(user.bio)
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                                .lineLimit(1)
                                        }
                                    }
                                    
                                    Spacer()
                                    
                                    // Action button
                                    if user.isFriend {
                                        Button(action: {}) {
                                            Image(systemName: "message.fill")
                                                .font(.subheadline)
                                                .foregroundColor(.white)
                                                .frame(width: 36, height: 36)
                                                .background(Color.blue)
                                                .clipShape(Circle())
                                        }
                                    } else {
                                        Button(action: {}) {
                                            Image(systemName: "person.badge.plus")
                                                .font(.subheadline)
                                                .foregroundColor(.blue)
                                                .frame(width: 36, height: 36)
                                                .background(Color.blue.opacity(0.1))
                                                .clipShape(Circle())
                                        }
                                    }
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 8)
                            }
                        }
