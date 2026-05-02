//
//  ItineraryListView.swift
//  TokyoTravelGuide
//

import SwiftUI

struct ItineraryListView: View {
    @State private var selectedDayIndex = 0
    
    var body: some View {
        NavigationStack {
            TabView(selection: $selectedDayIndex) {
                ForEach(0..<itineraryData.count, id: \.self) { index in
                    DayPlanView(tripDay: itineraryData[index])
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .navigationTitle("東京行程：第 \(selectedDayIndex + 1) 天")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ItineraryListView()
}
