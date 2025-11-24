//
//  MockData.swift
//  Luna
//

import Foundation

struct MockData {
    static let currentUser = User(
        id: "current-user",
        name: "You",
        profileImageName: "person.circle.fill",
        bio: "Explorer of SF",
        interests: ["Coffee", "Live Music", "Food"],
        mutualFriends: 0,
        isFriend: false
    )
    
    static let users: [User] = [
        User(id: "1", name: "Sarah Chen", profileImageName: "person.circle.fill",
             bio: "Coffee enthusiast & bookworm", interests: ["Coffee", "Books", "Art"],
             mutualFriends: 3, isFriend: true),
        User(id: "2", name: "Marcus Johnson", profileImageName: "person.circle.fill",
             bio: "Foodie exploring SF", interests: ["Food", "Wine", "Travel"],
             mutualFriends: 5, isFriend: true),
        User(id: "3", name: "Emma Rodriguez", profileImageName: "person.circle.fill",
             bio: "Live music lover", interests: ["Music", "Dancing", "Events"],
             mutualFriends: 2, isFriend: true),
        User(id: "4", name: "James Park", profileImageName: "person.circle.fill",
             bio: "Tech & coffee", interests: ["Coffee", "Startups", "Hiking"],
             mutualFriends: 1, isFriend: false),
        User(id: "5", name: "Sophia Kim", profileImageName: "person.circle.fill",
             bio: "Weekend brunch expert", interests: ["Brunch", "Wine", "Art"],
             mutualFriends: 4, isFriend: true),
        User(id: "6", name: "Alex Turner", profileImageName: "person.circle.fill",
             bio: "Night owl & DJ", interests: ["Music", "Clubs", "Events"],
             mutualFriends: 0, isFriend: false),
        User(id: "7", name: "Maya Patel", profileImageName: "person.circle.fill",
             bio: "Yoga & matcha", interests: ["Coffee", "Wellness", "Nature"],
             mutualFriends: 2, isFriend: false),
        User(id: "8", name: "Daniel Lee", profileImageName: "person.circle.fill",
             bio: "Cocktail connoisseur", interests: ["Bars", "Food", "Wine"],
             mutualFriends: 6, isFriend: true),
        User(id: "9", name: "Olivia Martinez", profileImageName: "person.circle.fill",
             bio: "Photographer & explorer", interests: ["Art", "Travel", "Food"],
             mutualFriends: 3, isFriend: true),
        User(id: "10", name: "Ryan Thompson", profileImageName: "person.circle.fill",
             bio: "Sports & beer enthusiast", interests: ["Sports", "Bars", "Events"],
             mutualFriends: 2, isFriend: true)
    ]
    
    static let venues: [Venue] = [
        Venue(id: "1", name: "Blue Bottle Coffee", category: .cafe,
              description: "Artisanal coffee in a minimalist space with pour-over specialty drinks",
              videoName: "video1",  // WITHOUT .mp4 extension
              address: "66 Mint St, SF", priceLevel: 2,
              rating: 4.5, latitude: 37.7858, longitude: -122.3977,
              tags: ["Coffee", "Pastries", "WiFi"],
              highlights: ["Best Espresso in Town", "Free WiFi"]),
        
        Venue(id: "2", name: "The Sunset Social", category: .bar,
              description: "Rooftop bar with stunning sunset views and creative cocktails",
              videoName: "video2",
              address: "500 Market St, SF", priceLevel: 3,
              rating: 4.7, latitude: 37.7879, longitude: -122.4023,
              tags: ["Cocktails", "Rooftop", "Views"],
              highlights: ["Happy Hour 5-7pm", "Live DJ Tonight"]),
        
        Venue(id: "3", name: "State Bird Provisions", category: .restaurant,
              description: "Innovative dim sum-style American restaurant with seasonal menu",
              videoName: "video3",
              address: "1529 Fillmore St, SF", priceLevel: 3,
              rating: 4.8, latitude: 37.7850, longitude: -122.4330,
              tags: ["Fine Dining", "American", "Innovative"],
              highlights: ["Michelin Recommended", "Reservations Required"]),
        
        Venue(id: "4", name: "The Independent", category: .club,
              description: "Historic music venue with indie bands and electronic artists",
              videoName: "video4",
              address: "628 Divisadero St, SF", priceLevel: 2,
              rating: 4.6, latitude: 37.7756, longitude: -122.4376,
              tags: ["Live Music", "Dancing", "Indie"],
              highlights: ["Concert Tonight 9pm", "21+"]),
        
        Venue(id: "5", name: "Flour + Water", category: .restaurant,
              description: "Contemporary Italian with house-made pasta and wood-fired pizza",
              videoName: "video5",
              address: "2401 Harrison St, SF", priceLevel: 3,
              rating: 4.7, latitude: 37.7586, longitude: -122.4125,
              tags: ["Italian", "Pasta", "Wine"],
              highlights: ["Handmade Pasta", "Great Wine List"]),
        
        Venue(id: "6", name: "Sightglass Coffee", category: .cafe,
              description: "Industrial-chic coffee roastery with expert baristas",
              videoName: "video6",
              address: "270 7th St, SF", priceLevel: 2,
              rating: 4.4, latitude: 37.7773, longitude: -122.4089,
              tags: ["Coffee", "Work Space", "Roastery"],
              highlights: ["Fresh Roasted Daily", "Spacious Seating"]),
        
        Venue(id: "7", name: "August Hall", category: .event,
              description: "Multi-level concert venue featuring diverse musical acts",
              videoName: "video7",
              address: "420 Mason St, SF", priceLevel: 2,
              rating: 4.5, latitude: 37.7867, longitude: -122.4098,
              tags: ["Events", "Concerts", "Dancing"],
              highlights: ["EDM Night Saturday", "VIP Tables Available"]),
        
        Venue(id: "8", name: "Trick Dog", category: .bar,
              description: "Award-winning cocktails with creative seasonal menus",
              videoName: "video8",
              address: "3010 20th St, SF", priceLevel: 2,
              rating: 4.8, latitude: 37.7584, longitude: -122.4126,
              tags: ["Cocktails", "Creative", "Award-Winning"],
              highlights: ["World's 50 Best Bars", "New Menu Monthly"]),
        
        Venue(id: "9", name: "Foreign Cinema", category: .restaurant,
              description: "Mediterranean restaurant with outdoor film screenings",
              videoName: "video9",
              address: "2534 Mission St, SF", priceLevel: 3,
              rating: 4.6, latitude: 37.7585, longitude: -122.4188,
              tags: ["Mediterranean", "Outdoor", "Movies"],
              highlights: ["Movie Screenings", "Beautiful Patio"]),
        
        Venue(id: "10", name: "The Punchdown", category: .bar,
              description: "Wine bar specializing in natural wines and small plates",
              videoName: "video10",
              address: "1022 Folsom St, SF", priceLevel: 2,
              rating: 4.5, latitude: 37.7768, longitude: -122.4085,
              tags: ["Wine", "Small Plates", "Natural Wine"],
              highlights: ["Natural Wine Selection", "Cheese Boards"])
    ]
    
    // Ke
    static let interests: [Interest] = [
        // Venue 1 - Blue Bottle
        Interest(userId: "1", venueId: "1", interestLevel: .definitelyGoing),
        Interest(userId: "4", venueId: "1", interestLevel: .interested),
        Interest(userId: "7", venueId: "1", interestLevel: .maybe),
        
        // Venue 2 - Sunset Social
        Interest(userId: "2", venueId: "2", interestLevel: .interested),
        Interest(userId: "5", venueId: "2", interestLevel: .definitelyGoing),
        Interest(userId: "8", venueId: "2", interestLevel: .interested),
        Interest(userId: "9", venueId: "2", interestLevel: .definitelyGoing),
        
        // Venue 3 - State Bird
        Interest(userId: "2", venueId: "3", interestLevel: .definitelyGoing),
        Interest(userId: "5", venueId: "3", interestLevel: .maybe),
        Interest(userId: "8", venueId: "3", interestLevel: .interested),
        
        // Venue 4 - The Independent
        Interest(userId: "3", venueId: "4", interestLevel: .definitelyGoing),
        Interest(userId: "6", venueId: "4", interestLevel: .interested),
        Interest(userId: "10", venueId: "4", interestLevel: .definitelyGoing),
        
        // Venue 5 - Flour + Water
        Interest(userId: "2", venueId: "5", interestLevel: .interested),
        Interest(userId: "5", venueId: "5", interestLevel: .interested),
        Interest(userId: "8", venueId: "5", interestLevel: .definitelyGoing),
        
        // Venue 6 - Sightglass
        Interest(userId: "1", venueId: "6", interestLevel: .interested),
        Interest(userId: "4", venueId: "6", interestLevel: .maybe),
        Interest(userId: "7", venueId: "6", interestLevel: .interested),
        
        // Venue 7 - August Hall
        Interest(userId: "3", venueId: "7", interestLevel: .interested),
        Interest(userId: "6", venueId: "7", interestLevel: .definitelyGoing),
        Interest(userId: "10", venueId: "7", interestLevel: .interested),
        
        // Venue 8 - Trick Dog
        Interest(userId: "2", venueId: "8", interestLevel: .interested),
        Interest(userId: "5", venueId: "8", interestLevel: .interested),
        Interest(userId: "8", venueId: "8", interestLevel: .definitelyGoing),
        Interest(userId: "9", venueId: "8", interestLevel: .interested),
        
        // Venue 9 - Foreign Cinema
        Interest(userId: "2", venueId: "9", interestLevel: .definitelyGoing),
        Interest(userId: "5", venueId: "9", interestLevel: .interested),
        Interest(userId: "9", venueId: "9", interestLevel: .definitelyGoing),
        
        // Venue 10 - The Punchdown
        Interest(userId: "5", venueId: "10", interestLevel: .interested),
        Interest(userId: "8", venueId: "10", interestLevel: .maybe),
        Interest(userId: "9", venueId: "10", interestLevel: .interested)
    ]
}
