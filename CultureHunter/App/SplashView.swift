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
                VideoPlayer(player: player)
                    .onAppear {
                        player.play() // AUTOPLAY!
                        // Notifica quando il video è finito
                        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: player.currentItem, queue: .main) { _ in
                            isActive = false
                        }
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
