import SwiftUI
import MapKit

// MARK: - Comment model
struct Comment: Identifiable, Hashable {
    let id = UUID()
    let authorName: String
    let text: String
    var avatarColor: Color = .blue
}
struct ReactionBubble: Identifiable, Equatable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var size: CGFloat
    var opacity: Double
    var emoji: String
}
// MARK: - Floating dopamine bubble model
struct FloatingBubble: Identifiable, Equatable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var size: CGFloat
    var opacity: Double
}

struct VenueVideoView: View {
    let venue: Venue
    let interestedUsers: [User]
    let isInterested: Bool
    let currentInterestLevel: InterestLevel?
    let onInterestTap: () -> Void
    let onInterestedUsersTap: () -> Void
    let onDetailTap: () -> Void

    let comments: [Comment]
    
    private enum OverlayPhase {
        case details
        case comments
    }
    
    @State private var phase: OverlayPhase = .details
    @State private var overlayTask: Task<Void, Never>?
    @State private var reactionBubbles: [ReactionBubble] = []

    private let showDuration: Duration = .seconds(3.0)
    private let fadeDuration: Double = 0.35
    private let glassTint = Color.black.opacity(0.28)
    private let emojis = ["❤️", "✨", "👍"]
    private func generateReactionBubbles(count: Int, size: CGSize) {
        reactionBubbles = (0..<count).map { _ in
            ReactionBubble(
                x: CGFloat.random(in: 30...(size.width-30)),
                y: size.height + 30,            // start from bottom
                size: CGFloat.random(in: 28...40),
                opacity: 1.0,
                emoji: emojis.randomElement()!
            )
        }
    }
    private func animateReactionBubbles(size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.016, repeats: true) { _ in
            for i in reactionBubbles.indices {
                reactionBubbles[i].y -= CGFloat.random(in: 1.0...3.0)  // float up
                reactionBubbles[i].opacity -= 0.005                     // fade slowly
                
                // Remove bubble when it reaches top
                if reactionBubbles[i].y < -50 || reactionBubbles[i].opacity <= 0 {
                    reactionBubbles.remove(at: i)
                    break
                }
            }
        }
    }

    private func createReactionBubbles(count: Int, size: CGSize) {
        reactionBubbles = (0..<count).map { _ in
            ReactionBubble(
                x: CGFloat.random(in: 20...(size.width-20)),
                y: size.height + 20,
                size: CGFloat.random(in: 24...40),
                opacity: 1.0,
                emoji: emojis.randomElement()!
            )
        }
    }

    private func animateReactions(size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            for i in reactionBubbles.indices {
                reactionBubbles[i].y -= CGFloat.random(in: 1...3)
                reactionBubbles[i].opacity -= 0.01
                
                if reactionBubbles[i].opacity <= 0 {
                    // Reset bubble at bottom
                    reactionBubbles[i].y = size.height + 20
                    reactionBubbles[i].x = CGFloat.random(in: 20...(size.width-20))
                    reactionBubbles[i].size = CGFloat.random(in: 24...40)
                    reactionBubbles[i].opacity = 1.0
                    reactionBubbles[i].emoji = emojis.randomElement()!
                }
            }
        }
    }

    // MARK: Saved animation
    @State private var showSavedBurst = false
    @State private var savedBurstScale: CGFloat = 0.6
    @State private var savedBurstOpacity: Double = 0
    @State private var savedBurstOffset: CGFloat = 0
    @State private var showSavedToast = false
    
    @State private var showingInfoSheet = false
    
    // MARK: Floating dopamine bubbles
    @State private var bubbles: [FloatingBubble] = []
    private let bubbleCount = 18     // adjust as desired
    
    var body: some View {
        ZStack {
            VenueVideoPlayerView(videoName: venue.videoName)
                .contentShape(Rectangle())
                .onTapGesture(count: 2) {
                    triggerSavedAnimation()
                }
            // MARK: Floating dopamine bubble layer (behind video)
            GeometryReader { geo in
                ZStack {
                    ForEach(reactionBubbles) { bubble in
                        Text(bubble.emoji)
                            .font(.system(size: bubble.size))
                            .opacity(bubble.opacity)
                            .position(x: bubble.x, y: bubble.y)
                    }
                }
                .onAppear {
                    generateReactionBubbles(count: 8, size: geo.size)
                    animateReactionBubbles(size: geo.size)
                }
            }
            .allowsHitTesting(false)


            
            // MARK: Video
          
            
            // MARK: Gradients
            VStack {
                LinearGradient(
                    colors: [Color.black.opacity(0.5), Color.clear],
                    startPoint: .top,
                    endPoint: .center
                )
                .frame(height: 200)
                
                Spacer()
                
                LinearGradient(
                    colors: [Color.clear, Color.black.opacity(0.7)],
                    startPoint: .center,
                    endPoint: .bottom
                )
                .frame(height: 300)
            }
            
            // MARK: Top bar
            VStack {
                HStack {
                    Text(venue.category.rawValue)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(GlassBackground(tint: glassTint, cornerRadius: 20))
                    
                    Spacer()
                    
                    Button {
                        showingInfoSheet = true
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding(8)
                            .background(
                                GlassBackground(tint: glassTint, cornerRadius: 999)
                            )
                            .clipShape(Circle())
                    }
                }
                .padding()
                .padding(.top, 40)
                
                Spacer()
            }
            
            // MARK: Right side actions
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    VStack(spacing: 24) {
                        Button(action: onInterestTap) {
                            VStack(spacing: 4) {
                                Image(systemName: isInterested ? "heart.fill" : "heart")
                                    .font(.system(size: 32))
                                    .foregroundColor(isInterested ? .pink : .white)
                                    .frame(width: 50, height: 50)
                                
                                if isInterested, let level = currentInterestLevel {
                                    Text(level.rawValue)
                                        .font(.caption2)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .scaleEffect(isInterested ? 1.1 : 1.0)
                        .animation(.spring(response: 0.3), value: isInterested)
                        
                        Button(action: {}) {
                            VStack(spacing: 4) {
                                Image(systemName: "paperplane.fill")
                                    .font(.system(size: 28))
                                    .foregroundColor(.white)
                                    .frame(width: 50, height: 50)
                                
                                Text("Share")
                                    .font(.caption2)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                            }
                        }
                        
                        Button(action: {}) {
                            VStack(spacing: 4) {
                                Image(systemName: "ellipsis")
                                    .font(.system(size: 28))
                                    .foregroundColor(.white)
                                    .frame(width: 50, height: 50)
                                    .rotationEffect(.degrees(90))
                                
                                Text("More")
                                    .font(.caption2)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.trailing, 8)
                }
                .padding(.bottom, 80)
            }
            
            // MARK: Details & Comments Overlay
            VStack {
                Spacer()
                ZStack {
                    if phase == .details {
                        detailsOverlay
                            .transition(overlayTransition)
                    } else {
                        commentsOverlay
                            .transition(overlayTransition)
                    }
                }
                .padding()
                .padding(.bottom, 80)
            }
            
            // MARK: Saved burst
            if showSavedBurst {
                SavedBurstView(
                    scale: savedBurstScale,
                    opacity: savedBurstOpacity,
                    offsetY: savedBurstOffset
                )
                .allowsHitTesting(false)
            }
            
            if showSavedToast {
                VStack {
                    Spacer()
                    Text("Saved")
                        .font(.subheadline).bold()
                        .foregroundColor(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(GlassBackground(tint: Color.black.opacity(0.28), cornerRadius: 14))
                        .padding(.bottom, 140)
                }
                .transition(.opacity)
                .allowsHitTesting(false)
            }
        }
        .edgesIgnoringSafeArea(.all)
        .task { startOverlayLoop() }
        .onDisappear { overlayTask?.cancel() }
        .sheet(isPresented: $showingInfoSheet) {
            InfoSheet(
                venue: venue,
                comments: comments,
                glassTint: glassTint
            )
            .presentationDetents([.medium, .large])
        }
    }
    
    // MARK: - Floating Bubble Logic
    private func createInitialBubbles(size: CGSize) {
        bubbles = (0..<bubbleCount).map { _ in
            FloatingBubble(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height),
                size: CGFloat.random(in: 10...24),
                opacity: Double.random(in: 0.05...0.22)
            )
        }
    }
    
    private func animateBubblesContinuously(size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.12, repeats: true) { _ in
            for i in bubbles.indices {
                bubbles[i].y -= CGFloat.random(in: 0.4...1.2)
                
                // Reset bubble once it moves off screen
                if bubbles[i].y < -40 {
                    bubbles[i].y = size.height + 20
                    bubbles[i].x = CGFloat.random(in: 0...size.width)
                    bubbles[i].size = CGFloat.random(in: 10...24)
                    bubbles[i].opacity = Double.random(in: 0.05...0.22)
                }
            }
        }
    }

    // MARK: Transition
    private var overlayTransition: AnyTransition {
        AnyTransition.opacity.combined(with: .move(edge: .bottom))
            .animation(.easeInOut(duration: fadeDuration))
    }

    // MARK: Overlays
    private var detailsOverlay: some View {
        HStack(alignment: .bottom, spacing: 16) {
            VStack(alignment: .leading, spacing: 12) {
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(venue.name)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    HStack(spacing: 6) {
                        Image(systemName: "star.fill").foregroundColor(.yellow)
                        Text(String(format: "%.1f", venue.rating)).fontWeight(.semibold)
                        Text("•")
                        Text(venue.priceString).fontWeight(.semibold)
                        Text("•")
                        Text(venue.address).lineLimit(1)
                    }
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
                }
                
                if !venue.highlights.isEmpty {
                    HStack(spacing: 8) {
                        ForEach(venue.highlights.prefix(2), id: \.self) { highlight in
                            HStack(spacing: 4) {
                                Image(systemName: "sparkles").font(.caption2)
                                Text(highlight).font(.caption).fontWeight(.medium)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(GlassBackground(tint: glassTint, cornerRadius: 12))
                            .foregroundColor(.white)
                        }
                    }
                }
                
                if !interestedUsers.isEmpty {
                    Button(action: onInterestedUsersTap) {
                        HStack(spacing: 8) {
                            HStack(spacing: -8) {
                                ForEach(interestedUsers.prefix(3)) { user in
                                    Circle()
                                        .fill(user.avatarColor.gradient)
                                        .frame(width: 28, height: 28)
                                        .overlay(
                                            Image(systemName: "person.fill")
                                                .font(.system(size: 12))
                                                .foregroundColor(.white)
                                        )
                                        .overlay(
                                            Circle().stroke(Color.black, lineWidth: 2)
                                        )
                                }
                            }
                            
                            VStack(alignment: .leading, spacing: 2) {
                                let friendCount = interestedUsers.filter { $0.isFriend }.count
                                if friendCount > 0 {
                                    Text("\(friendCount) friend\(friendCount == 1 ? "" : "s")")
                                        .font(.caption).fontWeight(.bold)
                                    Text("+ \(interestedUsers.count - friendCount) others")
                                        .font(.caption2)
                                } else {
                                    Text("\(interestedUsers.count) interested")
                                        .font(.caption).fontWeight(.bold)
                                }
                            }
                            .foregroundColor(.white)
                            
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(GlassBackground(tint: glassTint, cornerRadius: 20))
                    }
                }
            }
            Spacer()
        }
    }

    private var commentsOverlay: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(comments.prefix(3)) { comment in
                HStack(alignment: .bottom, spacing: 8) {
                    Circle()
                        .fill(comment.avatarColor.opacity(0.9))
                        .frame(width: 34, height: 34)
                        .overlay(
                            Text(String(comment.authorName.prefix(1)))
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        )
                        .overlay(Circle().stroke(Color.black.opacity(0.25), lineWidth: 1))
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(comment.authorName)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text(comment.text)
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(GlassBackground(tint: glassTint, cornerRadius: 16))
                    
                    Spacer(minLength: 0)
                }
            }
            
            HStack(spacing: 12) {
                Text("View Comments")
                    .foregroundColor(.white)
                    .font(.headline)
                
                Spacer()
                
                HStack(spacing: -10) {
                    ForEach(interestedUsers.prefix(5)) { user in
                        Circle()
                            .fill(user.avatarColor.gradient)
                            .frame(width: 32, height: 32)
                            .overlay(Image(systemName: "person.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.white))
                            .overlay(Circle().stroke(Color.black.opacity(0.3), lineWidth: 1))
                    }
                }
                
                if interestedUsers.count > 5 {
                    Text("+\(interestedUsers.count - 5)")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(Color.white.opacity(0.9)))
                }
            }
            .padding(.top, 4)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 10)
        .background(Color.clear)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: Overlay Loop
    private func startOverlayLoop() {
        overlayTask?.cancel()
        overlayTask = Task { @MainActor in
            while !Task.isCancelled {
                try? await Task.sleep(for: showDuration)
                withAnimation(.easeInOut(duration: fadeDuration)) {
                    phase = (phase == .details) ? .comments : .details
                }
                try? await Task.sleep(for: .seconds(fadeDuration))
            }
        }
    }
    
    // MARK: Saved Animation
    private func triggerSavedAnimation() {
        savedBurstScale = 0.6
        savedBurstOpacity = 0
        savedBurstOffset = 0
        showSavedBurst = true
        
        withAnimation(.spring(response: 0.25, dampingFraction: 0.7)) {
            savedBurstScale = 1.2
            savedBurstOpacity = 1
        }

        withAnimation(.spring(response: 0.35, dampingFraction: 0.75).delay(0.08)) {
            savedBurstScale = 1.0
        }

        withAnimation(.easeInOut(duration: 0.6).delay(0.2)) {
            savedBurstOffset = -120
            savedBurstOpacity = 0
        }
        
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(0.9))
            showSavedBurst = false
        }

        withAnimation(.easeInOut(duration: 0.2).delay(0.15)) {
            showSavedToast = true
        }
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(1.2))
            withAnimation(.easeInOut(duration: 0.2)) {
                showSavedToast = false
            }
        }
    }
}

// MARK: - Glass Background
private struct GlassBackground: View {
    let tint: Color
    var cornerRadius: CGFloat = 12
    
    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.ultraThinMaterial)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(tint)
                    .blendMode(.plusLighter)
                    .opacity(1.0)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.white.opacity(0.22), lineWidth: 1)
            )
    }
}

// MARK: Saved Burst View
private struct SavedBurstView: View {
    let scale: CGFloat
    let opacity: Double
    let offsetY: CGFloat
    
    var body: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color.white.opacity(0.35), Color.white.opacity(0.0)],
                        center: .center,
                        startRadius: 2,
                        endRadius: 120
                    )
                )
                .frame(width: 220, height: 220)
                .opacity(opacity * 0.7)
            
            Image(systemName: "bookmark.fill")
                .font(.system(size: 64, weight: .bold))
                .foregroundColor(.white)
                .shadow(color: Color.black.opacity(0.35), radius: 8, x: 0, y: 4)
        }
        .scaleEffect(scale)
        .opacity(opacity)
        .offset(y: offsetY)
    }
}

// MARK: Info Sheet
import SwiftUI
import MapKit

private struct InfoSheet: View {
    let venue: Venue
    let comments: [Comment]
    let glassTint: Color
    
    @State private var region: MKCoordinateRegion
    
    init(venue: Venue, comments: [Comment], glassTint: Color) {
        self.venue = venue
        self.comments = comments
        self.glassTint = glassTint
        _region = State(initialValue: MKCoordinateRegion(
            center: venue.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        ))
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Video at top
            VenueVideoPlayerView(videoName: venue.videoName, scaling: .fit)
                .frame(height: 220)
                .clipped()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Venue title
                    VStack(alignment: .leading, spacing: 6) {
                                          Text(venue.name)
                                              .font(.title2)
                                              .bold()
                                              .foregroundColor(.primary)
                                          
                                          HStack(spacing: 8) {
                                              Image(systemName: venue.category.icon)
                                              Text(venue.category.rawValue)
                                              Text("•")
                                              Text(venue.priceString)
                                              Text("•")
                                              Image(systemName: "star.fill").foregroundColor(.yellow)
                                              Text(String(format: "%.1f", venue.rating))
                                          }
                                          .font(.subheadline)
                                          .foregroundColor(.secondary)
                                      }
                    
                    Text(venue.name)
                        .font(.title2)
                        .bold()
                        .foregroundColor(.primary)
                    
                    // Address
                    HStack(spacing: 8) {
                        Image(systemName: "mappin.and.ellipse")
                        Text(venue.address)
                    }
                    .foregroundColor(.secondary)
                    
                    // Map
                    Map(coordinateRegion: $region, annotationItems: [venue]) { v in
                        MapMarker(coordinate: v.coordinate, tint: .blue)
                    }
                    .frame(height: 200)
                    .cornerRadius(12)
                    .padding(.vertical, 8)
                    
                    // Comments
                    if !comments.isEmpty {
                        Text("Recent comments")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        VStack(spacing: 10) {
                            ForEach(comments.prefix(5)) { c in
                                HStack(spacing: 10) {
                                    Circle()
                                        .fill(c.avatarColor)
                                        .frame(width: 26, height: 26)
                                        .overlay(
                                            Text(String(c.authorName.prefix(1)))
                                                .font(.caption)
                                                .bold()
                                                .foregroundColor(.white)
                                        )
                                    Text(c.text)
                                        .foregroundColor(.primary)
                                    Spacer()
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color(.secondarySystemBackground))
                                )
                            }
                        }
                    }
                }
                .padding(16)
            }
        }
        .presentationBackground(.ultraThinMaterial)
    }
}


// MARK: Flexible Layout Engine
private struct FlexibleView<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable {
    let data: Data
    let content: (Data.Element) -> Content
    
    init(data: Data, @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.data = data
        self.content = content
    }
    
    var body: some View {
        var width: CGFloat = 0
        var height: CGFloat = 0
        
        return GeometryReader { geo in
            ZStack(alignment: .topLeading) {
                ForEach(Array(data), id: \.self) { item in
                    content(item)
                        .padding(4)
                        .alignmentGuide(.leading) { d in
                            if (abs(width - d.width) > geo.size.width) {
                                width = 0
                                height -= d.height
                            }
                            let result = width
                            if item == data.last { width = 0 }
                            return result
                        }
                        .alignmentGuide(.top) { d in
                            let result = height
                            if item == data.last { height = 0 }
                            return result
                        }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: nil)
    }
}
