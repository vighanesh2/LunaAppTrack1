//
//  ContentView.swift
//  Luna
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var hideStatusBar = true

    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                // Discover tab: allow immersive, edge-to-edge
                VerticalVideoFeedView()
                    .ignoresSafeArea() // allow full-screen content in this tab
                    .tabItem {
                        Label("Discover", systemImage: "play.rectangle.fill")
                    }
                    .tag(0)

                MatchesView()
                    .tabItem {
                        Label("Matches", systemImage: "person.2.fill")
                    }
                    .tag(1)

                SavedInterestsView()
                    .tabItem {
                        Label("Saved", systemImage: "heart.fill")
                    }
                    .tag(2)

                MessagesView()
                    .tabItem {
                        Label("Messages", systemImage: "message.fill")
                    }
                    .tag(3)

                ProfileView()
                    .tabItem {
                        Label("Profile", systemImage: "person.circle.fill")
                    }
                    .tag(4)
            }
            .tint(.blue)
        }
        // Hide the status bar only on the Discover tab for a true full-screen look
        .statusBarHidden(selectedTab == 0 ? hideStatusBar : false)
        // Make tab bar background transparent so video can reach the screen edges
        .onAppear {
            let appearance = UITabBarAppearance()
            appearance.configureWithTransparentBackground()
            UITabBar.appearance().standardAppearance = appearance
            if #available(iOS 15.0, *) {
                UITabBar.appearance().scrollEdgeAppearance = appearance
            }
        }
    }
}

#Preview {
    ContentView()
}
