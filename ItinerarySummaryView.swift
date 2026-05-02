//
//  ItinerarySummaryView.swift
//  TokyoTravelGuide
//

import SwiftUI

struct ItinerarySummaryView: View {
    var body: some View {
        NavigationStack {
            List(itineraryData) { day in
                NavigationLink(destination: DayPlanView(tripDay: day).navigationTitle(day.day).navigationBarTitleDisplayMode(.inline)) {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text(day.day)
                                .font(.caption)
                                .fontWeight(.bold)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(6)
                            
                            Text(day.date)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Text(day.theme)
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        HStack(spacing: 4) {
                            Image(systemName: "mappin.and.ellipse")
                                .font(.caption)
                                .foregroundColor(.red)
                            Text(day.location)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("行程總覽")
            .listStyle(.insetGrouped)
        }
    }
}

#Preview {
    ItinerarySummaryView()
}
