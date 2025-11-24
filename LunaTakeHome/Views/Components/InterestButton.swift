//
//  InterestButton.swift
//  Luna
//
//  Created for Luna Take Home
//

import SwiftUI

struct InterestButton: View {
    let isInterested: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            action()
        }) {
            Image(systemName: isInterested ? "heart.fill" : "heart")
                .font(.title2)
                .foregroundColor(isInterested ? .pink : .white)
                .frame(width: 44, height: 44)
                .background(
                    Circle()
                        .fill(isInterested ? Color.white : Color.black.opacity(0.3))
                        .shadow(color: .black.opacity(0.2), radius: 4)
                )
        }
        .animation(.spring(response: 0.3), value: isInterested)
    }
}
