//
//  ItinerarySummaryView.swift
//  TokyoTravelGuide
//

import SwiftUI

struct ItinerarySummaryView: View {
    var body: some View {
        NavigationStack {
            List(itineraryData) { day in
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(day.day)
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .cornerRadius(6)
                        
                        Text(day.date)
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    
                    Text(day.theme)
                        .font(.headline)
                    
                    HStack {
                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(.red)
                        Text(day.location)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 4)
                .listRowSeparator(.visible)
            }
            .navigationTitle("行程總覽")
            .listStyle(.plain)
        }
    }
}

#Preview {
    ItinerarySummaryView()
}
