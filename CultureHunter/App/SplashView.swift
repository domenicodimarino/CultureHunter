//
//  SplashView.swift
//  CultureHunter
//
//  Created by Domenico Di Marino on 27/07/25.
//


import SwiftUI
import AVKit

struct SplashView: View {
    @Binding var isActive: Bool
    @State private var player: AVPlayer? = nil

    var body: some View {
        ZStack {
            if let player = player {
                VideoPlayerContainer(player: player) {
                    isActive = false
                }
                .edgesIgnoringSafeArea(.all)
            }
        }
        .onAppear {
            if player == nil {
                if let url = Bundle.main.url(forResource: "intro", withExtension: "mp4") {
                    player = AVPlayer(url: url)
                }
            }
        }
    }
}

struct VideoPlayerContainer: UIViewControllerRepresentable {
    let player: AVPlayer
    var onFinish: (() -> Void)? = nil

    func makeUIViewController(context: Context) -> UIViewController {
        let controller = UIViewController()
        let playerLayer = AVPlayerLayer(player: player)
        playerLayer.frame = UIScreen.main.bounds
        playerLayer.videoGravity = .resizeAspectFill
        controller.view.layer.addSublayer(playerLayer)
        player.play()

        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: player.currentItem, queue: .main) { _ in
            onFinish?()
        }

        return controller
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
    }
}
