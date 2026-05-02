//
//  FeaturedPhotosView.swift
//  TokyoTravelGuide
//

import SwiftUI

struct FeaturedPhotosView: View {
    let photoData: [(image: String, title: String, subtitle: String)] = [
        ("雷門 淺草寺_精選", "雷門 淺草寺", "Day 1 - 淺草傳統地標"),
        ("晴空塔 夜景_精選", "晴空塔夜景", "Day 2 - 俯瞰東京璀璨燈火"),
        ("江戶川煙火", "江戶川煙火", "Day 3 - 夏日祭典的回憶"),
        ("清州橋 澄清白河_精選", "清州橋", "Day 3 - 隅田川畔的寧靜"),
        ("鎌倉 江之電電車_精選", "江之電電車", "Day 6 - 湘南海岸的經典回憶"),
        ("鎌倉 海岸_精選", "鎌倉海岸", "Day 6 - 聽著海浪聲漫步"),
        ("東京鐵塔_精選", "東京鐵塔", "Day 7 - 永恆的東京經典")
    ]

    var body: some View {
        VStack(spacing: 0) {
            Text("精選照片")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 20)

            TabView {
                ForEach(photoData, id: \.image) { photo in
                    VStack {
                        Spacer() // 垂直置中
                        
                        let isPortrait = isImagePortrait(name: photo.image)
                        
                        ZStack(alignment: .bottomLeading) {
                            if isPortrait {
                                // 直式：維持漂亮的滿版比例
                                Image(photo.image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 500)
                                    .cornerRadius(25)
                                    .clipped()
                            } else {
                                // 橫式：縮小讓寬度相同
                                Image(photo.image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(maxWidth: .infinity)
                                    .cornerRadius(15)
                            }
                            
                            // 圖片上的文字遮罩
                            VStack(alignment: .leading, spacing: 4) {
                                Text(photo.title)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                
                                Text(photo.subtitle)
                                    .font(.caption)
                                    .foregroundColor(.white.opacity(0.9))
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                LinearGradient(gradient: Gradient(colors: [.black.opacity(0.7), .clear]), startPoint: .bottom, endPoint: .top)
                            )
                            .cornerRadius(isPortrait ? 25 : 15)
                        }
                        .padding(.horizontal, 20)
                        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
                        
                        Spacer() // 垂直置中
                    }
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            
            Spacer(minLength: 20) // 將分頁圓點推至最底部
        }
        .background(Color(.systemGroupedBackground))
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }
    
    private func isImagePortrait(name: String) -> Bool {
        guard let image = UIImage(named: name) else { return true }
        return image.size.height > image.size.width
    }
}

#Preview {
    FeaturedPhotosView()
}
