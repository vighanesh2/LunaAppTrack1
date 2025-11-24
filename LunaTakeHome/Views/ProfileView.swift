//
//  ProfileView.swift
//  Luna
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var interestViewModel = InterestViewModel()
    
    private var savedCount: Int {
        interestViewModel.userInterests.count
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile header
                    VStack(spacing: 16) {
                        Circle()
                            .fill(LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .frame(width: 100, height: 100)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.system(size: 50))
                                    .foregroundColor(.white)
                            )
                        
                        VStack(spacing: 6) {
                            Text(MockData.currentUser.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text(MockData.currentUser.bio)
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                        
                        // Interests
                        FlowLayout(spacing: 8) {
                            ForEach(MockData.currentUser.interests, id: \.self) { interest in
                                Text(interest)
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.blue.opacity(0.1))
                                    .foregroundColor(.blue)
                                    .cornerRadius(14)
                            }
                        }
                        .padding(.horizontal, 32)
                        
                        // Edit profile button
                        Button(action: {}) {
                            Text("Edit Profile")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        .padding(.horizontal, 32)
                    }
                    .padding(.vertical)
                    
                    Divider()
                    
                    // Stats section
                    HStack(spacing: 0) {
                        VStack(spacing: 6) {
                            Text("\(savedCount)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Saved")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        
                        Divider()
                            .frame(height: 40)
                        
                        VStack(spacing: 6) {
                            Text("\(MockData.users.filter { $0.isFriend }.count)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Friends")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        
                        Divider()
                            .frame(height: 40)
                        
                        VStack(spacing: 6) {
                            Text("12")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Visited")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.vertical)
                    
                    Divider()
                    
                    // Settings/Options
                    VStack(spacing: 0) {
                        ProfileMenuItem(icon: "person.2.fill", title: "Invite Friends", color: .blue)
                        ProfileMenuItem(icon: "bell.fill", title: "Notifications", color: .orange)
                        ProfileMenuItem(icon: "heart.fill", title: "Saved Places", color: .pink)
                        ProfileMenuItem(icon: "gearshape.fill", title: "Settings", color: .gray)
                        ProfileMenuItem(icon: "questionmark.circle.fill", title: "Help & Support", color: .green)
                        ProfileMenuItem(icon: "info.circle.fill", title: "About Luna", color: .purple)
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Profile")
        }
    }
}

struct ProfileMenuItem: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        Button(action: {}) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(.white)
                    .frame(width: 36, height: 36)
                    .background(color)
                    .cornerRadius(8)
                
                Text(title)
                    .font(.body)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.vertical, 12)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
