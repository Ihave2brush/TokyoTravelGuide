//
//  PawPathAnimationView.swift
//  TokyoTravelGuide
//

import SwiftUI

struct PawPathAnimationView: View {
    @State private var visibleSteps = 0
    let totalSteps = 10
    
    // 定義路徑上的座標點，模擬 S 型曲線（將 Y 座標集體上移約 100 單位）
    let stepPositions: [CGPoint] = [
        CGPoint(x: 50, y: 350),
        CGPoint(x: 80, y: 310),
        CGPoint(x: 120, y: 280),
        CGPoint(x: 170, y: 270),
        CGPoint(x: 220, y: 290),
        CGPoint(x: 260, y: 330),
        CGPoint(x: 300, y: 360),
        CGPoint(x: 340, y: 340),
        CGPoint(x: 370, y: 300),
        CGPoint(x: 390, y: 250)
    ]
    
    var body: some View {
        ZStack {
            // 背景虛線（預先畫好或隨腳印出現）
            Path { path in
                path.move(to: stepPositions[0])
                for i in 1..<stepPositions.count {
                    path.addLine(to: stepPositions[i])
                }
            }
            .stroke(Color.brown.opacity(0.1), style: StrokeStyle(lineWidth: 2, dash: [5]))
            
            // 一步一步踏出的腳印
            ForEach(0..<stepPositions.count, id: \.self) { index in
                if visibleSteps > index {
                    Image(systemName: "pawprint.fill")
                        .resizable()
                        .frame(width: 25, height: 25)
                        .foregroundColor(.brown.opacity(0.8))
                        // 左右交替偏移，模擬走路姿勢
                        .offset(x: index % 2 == 0 ? -8 : 8)
                        .rotationEffect(.degrees(index % 2 == 0 ? -15 : 15))
                        .position(stepPositions[index])
                        .transition(.scale.combined(with: .opacity))
                }
            }
        }
        .onAppear {
            animateSteps()
        }
    }
    
    func animateSteps() {
        visibleSteps = 0
        for i in 0..<totalSteps {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.4) {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                    visibleSteps += 1
                }
            }
        }
    }
}

struct SplashScreenView: View {
    @State private var isActive = false
    @State private var opacity = 0.5
    
    var body: some View {
        if isActive {
            ContentView()
        } else {
            VStack {
                VStack(spacing: 20) {
                    Image(systemName: "suitcase.rolling.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("Tokyo Travel Guide")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("跟著腳印去旅行...")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .scaleEffect(opacity)
                .onAppear {
                    withAnimation(.easeIn(duration: 1.2)) {
                        self.opacity = 1.0
                    }
                }
                
                PawPathAnimationView()
                    .frame(height: 300)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
