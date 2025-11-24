import SwiftUI

// MARK: - Identifiable Place
struct Place: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let category: String
    let price: String
    let rating: Double
    let color: LinearGradient
    static func == (lhs: Place, rhs: Place) -> Bool {
            lhs.id == rhs.id
        }
}

// MARK: - Main View
struct SavedInterestsView: View {
    @State private var selectedPlace: Place? = nil

    // Hardcoded places with fun gradients and details
    private let places: [Place] = [
        Place(
            name: "Cafe Mocha",
            category: "Cafe",
            price: "$$",
            rating: 4.5,
            color: LinearGradient(colors: [.pink, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
        ),
        Place(
            name: "Sunny Bar",
            category: "Bar",
            price: "$",
            rating: 4.2,
            color: LinearGradient(colors: [.orange, .yellow], startPoint: .top, endPoint: .bottom)
        ),
        Place(
            name: "The Great Restaurant",
            category: "Restaurant",
            price: "$$$",
            rating: 4.8,
            color: LinearGradient(colors: [.blue, .green], startPoint: .topLeading, endPoint: .bottomTrailing)
        ),
        Place(
            name: "Moonlight Diner",
            category: "Diner",
            price: "$$",
            rating: 4.1,
            color: LinearGradient(colors: [.indigo, .cyan], startPoint: .top, endPoint: .bottom)
        ),
        Place(
            name: "Cozy Cafe",
            category: "Cafe",
            price: "$",
            rating: 4.3,
            color: LinearGradient(colors: [.red, .orange], startPoint: .topLeading, endPoint: .bottomTrailing)
        ),
        Place(
            name: "Star Bar",
            category: "Bar",
            price: "$$",
            rating: 4.7,
            color: LinearGradient(colors: [.purple, .mint], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Your Saved Places")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        Text("Places you want to visit")
                            .font(.title3)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Grid
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(places) { place in
                            Button(action: { selectedPlace = place }) {
                                EnhancedCard(place: place)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom)
            }
            .navigationTitle("Saved")
            .sheet(item: $selectedPlace) { place in
                VStack(spacing: 20) {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(place.color)
                        .frame(height: 200)
                        .overlay(
                            VStack(spacing: 8) {
                                Text(place.name)
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                Text(place.category)
                                    .font(.headline)
                                    .foregroundColor(.white.opacity(0.9))
                                HStack(spacing: 4) {
                                    ForEach(0..<5) { i in
                                        Image(systemName: i < Int(place.rating) ? "star.fill" : "star")
                                            .foregroundColor(.yellow)
                                    }
                                }
                                Text(place.price)
                                    .font(.headline)
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            .padding()
                        )
                    
                    Text("This is a fun and cozy spot to enjoy some great food and drinks. Perfect for friends, family, or a solo adventure!")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    Button(action: { selectedPlace = nil }) {
                        Text("Close")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                }
                .presentationDetents([.medium, .large])
            }
        }
    }
}

// MARK: - Enhanced Card View
struct EnhancedCard: View {
    let place: Place
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(place.color)
                    .frame(height: 140)
                Image(systemName: "heart.fill")
                    .padding(8)
                    .foregroundColor(.red)
            }
            Text(place.name)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.primary)
                .lineLimit(2)
            HStack {
                Text(place.category)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Spacer()
                HStack(spacing: 2) {
                    ForEach(0..<5) { i in
                        Image(systemName: i < Int(place.rating) ? "star.fill" : "star")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 12, height: 12)
                            .foregroundColor(.yellow)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
    }
}

// MARK: - Preview
struct SavedInterestsView_Previews: PreviewProvider {
    static var previews: some View {
        SavedInterestsView()
    }
}
