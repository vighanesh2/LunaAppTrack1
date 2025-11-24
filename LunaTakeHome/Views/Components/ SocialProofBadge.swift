//
//  SocialProofBadge.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI

struct SocialProofBadge: View {
    let users: [User]
    
    private var friendCount: Int {
        users.filter { $0.isFriend }.count
    }
    
    private var displayText: String {
        let total = users.count
        if friendCount > 0 {
            if friendCount == 1 {
                return "1 friend + \(total - friendCount) others interested"
            } else {
                return "\(friendCount) friends + \(total - friendCount) others interested"
            }
        } else {
            return "\(total) \(total == 1 ? "person" : "people") interested"
        }
    }
    
    var body: some View {
        HStack(spacing: 8) {
            UserAvatarStack(users: users)
            
            Text(displayText)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Spacer()
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.blue.opacity(0.08))
        )
    }
}
