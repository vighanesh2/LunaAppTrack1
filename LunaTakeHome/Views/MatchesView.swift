import SwiftUI

struct MatchesView: View {
    @StateObject private var interestViewModel = InterestViewModel()
    @StateObject private var userViewModel = UserMatchViewModel()
    @State private var topCardIndex: Int = 0
    @State private var selectedUser: User?

    var body: some View {
        NavigationView {
            VStack {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Connect & Go Together")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Find people who want to visit the same places")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding()

                // Friends Horizontal Scroll
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(userViewModel.users.filter { $0.isFriend }) { friend in
                            VStack {
                                Circle()
                                    .fill(friend.avatarColor.gradient)
                                    .frame(width: 70, height: 70)
                                    .overlay(Image(systemName: "person.fill").foregroundColor(.white).font(.system(size: 32)))
                                Text(friend.name.split(separator: " ").first ?? "")
                                    .font(.caption)
                            }
                            .onTapGesture {
                                selectedUser = friend
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                // Tinder-style cards
                ZStack {
                    ForEach(Array(userViewModel.users.filter { !$0.isFriend }.enumerated()), id: \.element.id) { index, user in
                        if index >= topCardIndex {
                            CardView(user: user)
                                .offset(x: index == topCardIndex ? 0 : CGFloat(index - topCardIndex) * 10,
                                        y: index == topCardIndex ? 0 : CGFloat(index - topCardIndex) * 10)
                                .scaleEffect(index == topCardIndex ? 1.0 : 0.95)
                                .rotationEffect(index == topCardIndex ? .zero : .degrees(Double(index - topCardIndex) * 2))
                                .gesture(
                                    DragGesture()
                                        .onChanged { value in
                                            // optional: animate card while dragging
                                        }
                                        .onEnded { value in
                                            if value.translation.width > 100 || value.translation.width < -100 {
                                                withAnimation(.spring()) {
                                                    topCardIndex += 1
                                                }
                                            }
                                        }
                                )
                                .animation(.spring(), value: topCardIndex)
                                .onTapGesture {
                                    selectedUser = user
                                }
                        }
                    }
                }
                .padding(.vertical, 40)
                Spacer()
            }
            .navigationTitle("Matches")
            .sheet(item: $selectedUser) { user in
                UserProfileDetailView(user: user, interestViewModel: interestViewModel)
            }
        }
    }
}

// MARK: - Tinder-style Card
struct CardView: View {
    let user: User

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 20)
                .fill(user.avatarColor.gradient)
                .frame(height: 400)
                .shadow(radius: 5)

            VStack(alignment: .leading, spacing: 6) {
                Text(user.name)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                if user.mutualFriends > 0 {
                    Text("\(user.mutualFriends) mutual friends")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.85))
                }

                HStack {
                    ForEach(user.interests.prefix(3), id: \.self) { interest in
                        Text(interest)
                            .font(.caption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(Color.white.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
            }
            .padding()
        }
        .padding(.horizontal, 20)
    }
}
