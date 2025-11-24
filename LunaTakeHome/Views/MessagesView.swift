//
//  GroupChatsView.swift
//  Luna
//

import SwiftUI

// MARK: - Models

struct ChatGroup: Identifiable {
    let id = UUID()
    let name: String
    let lastMessage: String
    let lastTime: String
    let avatarColor: Color
    let messages: [Message]
}

struct Message: Identifiable {
    let id = UUID()
    let sender: String
    let text: String
    let time: String
    let isCurrentUser: Bool
    let avatarColor: Color
}

// MARK: - Group Chat List

struct MessagesView: View {
    
    // Hardcoded chat groups
    let chatGroups: [ChatGroup] = [
        ChatGroup(
            name: "Weekend Plans",
            lastMessage: "I’ll book a table.",
            lastTime: "10:30 AM",
            avatarColor: .blue,
            messages: [
                Message(sender: "Alice", text: "Hey! Are we still going to the cafe tonight?", time: "10:24 AM", isCurrentUser: false, avatarColor: .pink),
                Message(sender: "You", text: "Sure! What time do you want to meet?", time: "10:25 AM", isCurrentUser: true, avatarColor: .blue),
                Message(sender: "Charlie", text: "Count me in too!", time: "10:27 AM", isCurrentUser: false, avatarColor: .green),
                Message(sender: "You", text: "Perfect! I’ll book a table.", time: "10:30 AM", isCurrentUser: true, avatarColor: .blue)
            ]
        ),
        ChatGroup(
            name: "Work Project",
            lastMessage: "Deadline is tomorrow.",
            lastTime: "09:15 AM",
            avatarColor: .orange,
            messages: [
                Message(sender: "Diana", text: "Don't forget the deadline.", time: "09:10 AM", isCurrentUser: false, avatarColor: .orange),
                Message(sender: "You", text: "Thanks, will finish it today.", time: "09:15 AM", isCurrentUser: true, avatarColor: .blue)
            ]
        ),
        ChatGroup(
            name: "Family",
            lastMessage: "See you at dinner!",
            lastTime: "Yesterday",
            avatarColor: .green,
            messages: [
                Message(sender: "Mom", text: "Dinner at 7?", time: "Yesterday", isCurrentUser: false, avatarColor: .red),
                Message(sender: "You", text: "Yes, see you there!", time: "Yesterday", isCurrentUser: true, avatarColor: .blue)
            ]
        )
    ]
    
    var body: some View {
        NavigationView {
            List(chatGroups) { group in
                NavigationLink(destination: ChatDetailView(chatGroup: group)) {
                    HStack(spacing: 12) {
                        Circle()
                            .fill(group.avatarColor)
                            .frame(width: 50, height: 50)
                            .overlay(Text(String(group.name.prefix(1)))
                                        .fontWeight(.bold)
                                        .foregroundColor(.white))
                        
                        VStack(alignment: .leading) {
                            Text(group.name)
                                .font(.headline)
                            Text(group.lastMessage)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .lineLimit(1)
                        }
                        
                        Spacer()
                        
                        Text(group.lastTime)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Chats")
        }
    }
}

// MARK: - Chat Detail View

struct ChatDetailView: View {
    let chatGroup: ChatGroup
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(chatGroup.messages) { message in
                    HStack(alignment: .bottom, spacing: 12) {
                        if !message.isCurrentUser {
                            Circle()
                                .fill(message.avatarColor)
                                .frame(width: 40, height: 40)
                                .overlay(Text(String(message.sender.prefix(1)))
                                            .fontWeight(.bold)
                                            .foregroundColor(.white))
                        } else {
                            Spacer()
                        }
                        
                        VStack(alignment: message.isCurrentUser ? .trailing : .leading, spacing: 4) {
                            Text(message.text)
                                .padding(12)
                                .background(message.isCurrentUser ? Color.blue : Color.gray.opacity(0.2))
                                .foregroundColor(message.isCurrentUser ? .white : .black)
                                .cornerRadius(16)
                                .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 2)
                            
                            Text(message.time)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        if message.isCurrentUser {
                            Circle()
                                .fill(message.avatarColor)
                                .frame(width: 40, height: 40)
                                .overlay(Text(String(message.sender.prefix(1)))
                                            .fontWeight(.bold)
                                            .foregroundColor(.white))
                        } else {
                            Spacer()
                        }
                    }
                    .padding(message.isCurrentUser ? .leading : .trailing, 60)
                    .padding(.horizontal, 10)
                }
            }
            .padding(.vertical, 16)
        }
        .navigationTitle(chatGroup.name)
    }
}

// MARK: - Preview

struct GroupChatsView_Previews: PreviewProvider {
    static var previews: some View {
        MessagesView()
    }
}
