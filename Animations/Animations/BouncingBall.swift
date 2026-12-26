import UIKit

/// Draws the frames of a ball that jumps once and lands where it started.
@MainActor
enum BouncingBall {
    static func frames(count: Int) -> [UIImage] {
        let size = CGSize(width: 300, height: 300)
        let renderer = UIGraphicsImageRenderer(size: size)
        return (0..<count).map { frame in
            let progress = Double(frame) / Double(count)
            // 0 on the ground, 1 at the top.
            let height = 1 - pow(2 * progress - 1, 2)
            return renderer.image { context in
                let shadowWidth = 110 - 60 * height
                UIColor.systemGray.withAlphaComponent(0.5).setFill()
                context.cgContext.fillEllipse(
                    in: CGRect(x: 150 - shadowWidth / 2, y: 278, width: shadowWidth, height: 12)
                )
                UIColor.systemOrange.setFill()
                context.cgContext.fillEllipse(in: CGRect(x: 100, y: 184 - 170 * height, width: 100, height: 100))
            }
        }
    }
}
