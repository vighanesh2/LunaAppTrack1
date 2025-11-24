//
//  UserAvatarStack.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI

struct UserAvatarStack: View {
    let users: [User]
    let maxVisible: Int = 4
    let size: CGFloat = 32
    
    var body: some View {
        HStack(spacing: -10) {
            ForEach(users.prefix(maxVisible)) { user in
                Circle()
                    .fill(user.avatarColor.gradient)
                    .frame(width: size, height: size)
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: size * 0.5))
                            .foregroundColor(.white)
                    )
                    .overlay(
                        Circle()
                            .stroke(Color(.systemBackground), lineWidth: 2)
                    )
            }
            
            if users.count > maxVisible {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: size, height: size)
                    .overlay(
                        Text("+\(users.count - maxVisible)")
                            .font(.caption2)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                    )
                    .overlay(
                        Circle()
                            .stroke(Color(.systemBackground), lineWidth: 2)
                    )
            }
        }
    }
}
