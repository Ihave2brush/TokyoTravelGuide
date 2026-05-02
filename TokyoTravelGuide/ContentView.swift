//
//  ContentView.swift
//  TokyoTravelGuide
//
//  Created by Kimi on 2026/5/2.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ItinerarySummaryView()
                .tabItem {
                    Label("行程總覽", systemImage: "calendar.day.timeline.left")
                }

            ItineraryListView()
                .tabItem {
                    Label("行程清單", systemImage: "list.bullet.rectangle")
                }

            FeaturedPhotosView()
                .tabItem {
                    Label("精選照片", systemImage: "photo.on.rectangle.angled")
                }
        }
    }
}

#Preview {
    ContentView()
}
