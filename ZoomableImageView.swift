//
//  ZoomableImageView.swift
//  TokyoTravelGuide
//

import SwiftUI
import UIKit

struct ZoomableImageView: UIViewRepresentable {
    let imageName: String

    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.delegate = context.coordinator
        scrollView.maximumZoomScale = 4.0
        scrollView.minimumZoomScale = 1.0
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.showsVerticalScrollIndicator = false
        scrollView.backgroundColor = .black

        let imageView = UIImageView()
        if let image = UIImage(named: imageName) {
            imageView.image = image
            imageView.contentMode = .scaleAspectFit
            // 不要直接用 image.size，而是先設一個佔位 size，後續在 layout 中調整
            imageView.frame = .zero 
        }
        
        scrollView.addSubview(imageView)
        context.coordinator.imageView = imageView
        
        return scrollView
    }

    func updateUIView(_ uiView: UIScrollView, context: Context) {
        guard let imageView = context.coordinator.imageView, let image = imageView.image else { return }
        
        // 根據 scroll view 的大小計算圖片應該呈現的縮放比例，使其「完整顯示 (Fit)」
        let containerSize = uiView.bounds.size
        guard containerSize.width > 0 && containerSize.height > 0 else { return }
        
        let widthScale = containerSize.width / image.size.width
        let heightScale = containerSize.height / image.size.height
        let minScale = min(widthScale, heightScale)
        
        imageView.frame = CGRect(x: 0, y: 0, width: image.size.width * minScale, height: image.size.height * minScale)
        uiView.contentSize = imageView.frame.size
        
        // 居中圖片
        let offsetX = max((containerSize.width - uiView.contentSize.width) * 0.5, 0)
        let offsetY = max((containerSize.height - uiView.contentSize.height) * 0.5, 0)
        imageView.center = CGPoint(x: uiView.contentSize.width * 0.5 + offsetX,
                                   y: uiView.contentSize.height * 0.5 + offsetY)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    class Coordinator: NSObject, UIScrollViewDelegate {
        var imageView: UIImageView?

        func viewForZooming(in scrollView: UIScrollView) -> UIView? {
            return imageView
        }
        
        func scrollViewDidZoom(_ scrollView: UIScrollView) {
            // 確保縮放時圖片居中
            if let imageView = imageView {
                let offsetX = max((scrollView.bounds.width - scrollView.contentSize.width) * 0.5, 0)
                let offsetY = max((scrollView.bounds.height - scrollView.contentSize.height) * 0.5, 0)
                imageView.center = CGPoint(x: scrollView.contentSize.width * 0.5 + offsetX,
                                           y: scrollView.contentSize.height * 0.5 + offsetY)
            }
        }
    }
}
