//
//  VenueDetailSheet.swift
//  Luna
//

import SwiftUI
import MapKit

struct VenueDetailSheet: View {
    let venue: Venue
    let interestedUsers: [User]
    let isInterested: Bool
    let onInterestToggle: () -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var region: MKCoordinateRegion
    
    init(venue: Venue, interestedUsers: [User], isInterested: Bool, onInterestToggle: @escaping () -> Void) {
        self.venue = venue
        self.interestedUsers = interestedUsers
        self.isInterested = isInterested
        self.onInterestToggle = onInterestToggle
        
        _region = State(initialValue: MKCoordinateRegion(
            center: venue.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        ))
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Hero section
                    ZStack(alignment: .topTrailing) {
                        LinearGradient(
                            colors: [
                                Color(hue: Double(abs(venue.id.hashValue)) / Double(Int.max), saturation: 0.6, brightness: 0.5),
                                Color(hue: Double(abs(venue.id.hashValue)) / Double(Int.max), saturation: 0.4, brightness: 0.3)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 250)
                        .overlay(
                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white.opacity(0.5))
                        )
                        
                        Button(action: onInterestToggle) {
                            Image(systemName: isInterested ? "heart.fill" : "heart")
                                .font(.title2)
                                .foregroundColor(isInterested ? .pink : .white)
                                .frame(width: 44, height: 44)
                                .background(Circle().fill(.ultraThinMaterial))
                        }
                        .padding()
                    }
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Title section
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: venue.category.icon)
                                    .foregroundColor(.blue)
                                Text(venue.category.rawValue)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                Text("•")
                                    .foregroundColor(.secondary)
                                Text(venue.priceString)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.secondary)
                            }
                            
                            Text(venue.name)
                                .font(.title)
                                .fontWeight(.bold)
                            
                            HStack(spacing: 4) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                                Text(String(format: "%.1f", venue.rating))
                                    .fontWeight(.semibold)
                                Text("Rating")
                                    .foregroundColor(.secondary)
                            }
                            .font(.subheadline)
                        }
                        
                        Divider()
                        
                        // Description
                        Text(venue.description)
                            .font(.body)
                            .foregroundColor(.secondary)
                        
                        // Highlights
                        if !venue.highlights.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("What's Special")
                                    .font(.headline)
                                
                                ForEach(venue.highlights, id: \.self) { highlight in
                                    HStack(spacing: 8) {
                                        Image(systemName: "sparkles")
                                            .foregroundColor(.yellow)
                                            .font(.caption)
                                        Text(highlight)
                                            .font(.subheadline)
                                    }
                                }
                            }
                        }
                        
                        Divider()
                        
                        // Tags
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Amenities")
                                .font(.headline)
                            
                            FlowLayout(spacing: 8) {
                                ForEach(venue.tags, id: \.self) { tag in
                                    Text(tag)
                                        .font(.caption)
                                        .fontWeight(.medium)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.blue.opacity(0.1))
                                        .foregroundColor(.blue)
                                        .cornerRadius(14)
                                }
                            }
                        }
                        
                        Divider()
                        
                        // Interested users preview
                        if !interestedUsers.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text("Who's Interested")
                                        .font(.headline)
                                    Spacer()
                                    Text("\(interestedUsers.count)")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        ForEach(interestedUsers.prefix(6)) { user in
                                            VStack(spacing: 6) {
                                                Circle()
                                                    .fill(user.avatarColor.gradient)
                                                    .frame(width: 60, height: 60)
                                                    .overlay(
                                                        Image(systemName: "person.fill")
                                                            .font(.system(size: 26))
                                                            .foregroundColor(.white)
                                                    )
                                                
                                                Text(user.name.split(separator: " ").first ?? "")
                                                    .font(.caption)
                                                    .lineLimit(1)
                                            }
                                            .frame(width: 70)
                                        }
                                    }
                                }
                            }
                        }
                        
                        Divider()
                        
                        // Location
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Location")
                                .font(.headline)
                            
                            HStack(spacing: 8) {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundColor(.red)
                                Text(venue.address)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            
                            Map(coordinateRegion: .constant(region), annotationItems: [venue]) { venue in
                                MapMarker(coordinate: venue.coordinate, tint: .red)
                            }
                            .frame(height: 200)
                            .cornerRadius(12)
                        }
                        
                        // Action buttons
                        VStack(spacing: 12) {
                            Button(action: {}) {
                                HStack {
                                    Image(systemName: "person.2.fill")
                                    Text("Invite Friends to Go")
                                        .fontWeight(.semibold)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                            }
                            
                            HStack(spacing: 12) {
                                Button(action: {}) {
                                    HStack {
                                        Image(systemName: "phone.fill")
                                        Text("Call")
                                            .fontWeight(.medium)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.gray.opacity(0.1))
                                    .foregroundColor(.primary)
                                    .cornerRadius(12)
                                }
                                
                                Button(action: {}) {
                                    HStack {
                                        Image(systemName: "safari")
                                        Text("Website")
                                            .fontWeight(.medium)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.gray.opacity(0.1))
                                    .foregroundColor(.primary)
                                    .cornerRadius(12)
                                }
                            }
                            
                            Button(action: {}) {
                                HStack {
                                    Image(systemName: "square.and.arrow.up")
                                    Text("Share Venue")
                                        .fontWeight(.medium)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .foregroundColor(.primary)
                                .cornerRadius(12)
                            }
                        }
                        .padding(.top, 8)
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

// Helper for tag flow layout
struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        let height = rows.reduce(0) { $0 + $1.maxHeight + spacing } - spacing
        return CGSize(width: proposal.width ?? 0, height: height)
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        var y = bounds.minY
        
        for row in rows {
            var x = bounds.minX
            for index in row.indices {
                let size = subviews[index].sizeThatFits(.unspecified)
                subviews[index].place(at: CGPoint(x: x, y: y), proposal: .unspecified)
                x += size.width + spacing
            }
            y += row.maxHeight + spacing
        }
    }
    
    private func computeRows(proposal: ProposedViewSize, subviews: Subviews) -> [(indices: [Int], maxHeight: CGFloat)] {
        var rows: [(indices: [Int], maxHeight: CGFloat)] = []
        var currentRow: [Int] = []
        var currentX: CGFloat = 0
        var maxHeight: CGFloat = 0
        
        for (index, subview) in subviews.enumerated() {
            let size = subview.sizeThatFits(.unspecified)
            
            if currentX + size.width > (proposal.width ?? .infinity) && !currentRow.isEmpty {
                rows.append((currentRow, maxHeight))
                currentRow = [index]
                currentX = size.width + spacing
                maxHeight = size.height
            } else {
                currentRow.append(index)
                currentX += size.width + spacing
                maxHeight = max(maxHeight, size.height)
            }
        }
        
        if !currentRow.isEmpty {
            rows.append((currentRow, maxHeight))
        }
        
        return rows
    }
}
