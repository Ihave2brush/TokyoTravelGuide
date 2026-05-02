//
//  DayPlanView.swift
//  TokyoTravelGuide
//

import SwiftUI

struct DayPlanView: View {
    let tripDay: TripDay
    @State private var selectedSpotImage: String? 
    @Environment(\.horizontalSizeClass) var sizeClass

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            mapSection
            headerSection
            itineraryList
        }
        .background(Color(.systemGroupedBackground))
        .sheet(item: Binding(
            get: { selectedSpotImage.map { IdentifiableImage(name: $0) } },
            set: { selectedSpotImage = $0?.name }
        )) { item in
            VStack {
                Image(item.name)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(15)
                    .padding()
                
                Text(item.name)
                    .font(.headline)
                    .padding(.bottom)
            }
            .presentationDetents(sizeClass == .regular ? [.large] : [.medium, .large])
        }
    }
    
    // MARK: - Subviews
    
    private var mapSection: some View {
        ZStack {
            if let mapImg = tripDay.mapImageName {
                Button(action: {
                    selectedSpotImage = mapImg
                }) {
                    Image(mapImg)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 200)
                        .frame(maxWidth: .infinity)
                        .clipped()
                }
                .buttonStyle(PlainButtonStyle())
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 200)
                
                VStack {
                    Image(systemName: "map.fill")
                        .font(.largeTitle)
                        .foregroundColor(.gray)
                    Text("\(tripDay.day) 路線地圖截圖")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .cornerRadius(15)
        .padding([.horizontal, .top])
        .shadow(color: .black.opacity(0.1), radius: 5)
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(tripDay.day)
                    .font(.caption)
                    .fontWeight(.bold)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                
                Text(tripDay.date)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Text(tripDay.theme)
                .font(.title)
                .fontWeight(.bold)
            
            Text(tripDay.location)
                .font(.headline)
                .foregroundColor(.blue)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
    }
    
    private var itineraryList: some View {
        List {
            Section(header: Text("今日亮點：\(tripDay.summary)")) {
                ForEach(tripDay.spots) { spot in
                    HStack(spacing: 15) {
                        Text(spot.time)
                            .font(.system(.body, design: .monospaced))
                            .foregroundColor(.secondary)
                            .frame(width: 55, alignment: .leading)
                        
                        Image(systemName: spot.type.iconName)
                            .foregroundColor(.blue)
                            .frame(width: 25)
                        
                        Text(spot.name)
                            .font(.body)
                        
                        Spacer()
                        
                        if let img = spot.imageName {
                            Button(action: {
                                selectedSpotImage = img
                            }) {
                                Image(systemName: "chevron.right.circle.fill")
                                    .foregroundColor(.blue.opacity(0.7))
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            
            Section {
                if let url = URL(string: tripDay.url) {
                    NavigationLink(destination: WebView(url: url).navigationTitle(tripDay.location).navigationBarTitleDisplayMode(.inline)) {
                        Label("瀏覽 \(tripDay.location) 詳細資訊", systemImage: "safari")
                            .foregroundColor(.blue)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

// 輔助結構
struct IdentifiableImage: Identifiable {
    let id = UUID()
    let name: String
}

#Preview {
    DayPlanView(tripDay: itineraryData[0])
}
