//
//  User.swift
//  Luna
//

import Foundation
import SwiftUI

struct User: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let profileImageName: String
    let bio: String
    let interests: [String]
    let mutualFriends: Int
    let isFriend: Bool
    
    var avatarColor: Color {
        let colors: [Color] = [.blue, .purple, .pink, .orange, .green, .red, .cyan, .indigo]
        let index = abs(id.hashValue) % colors.count
        return colors[index]
    }
}
