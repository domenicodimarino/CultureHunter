import SwiftUI
import AVKit

struct SplashView: View {
    @Binding var isActive: Bool
    @State private var player: AVPlayer? = nil
    @State private var timer: Timer? = nil

    var body: some View {
        ZStack {
            if let player = player {
                VideoPlayerContainer(player: player) {
                    timer?.invalidate()
                    timer = nil
                    isActive = false
                }
                .edgesIgnoringSafeArea(.all)
            }
        }
        .onAppear {
            if player == nil {
                if let url = Bundle.main.url(forResource: "intro", withExtension: "mp4") {
                    let item = AVPlayerItem(url: url)
                    let avPlayer = AVPlayer(playerItem: item)
                    avPlayer.isMuted = true
                    player = avPlayer
                }
            }
            timer = Timer.scheduledTimer(withTimeInterval: 10, repeats: true) { _ in
                player?.seek(to: .zero)
                player?.play()
            }
        }
        .onDisappear {
            timer?.invalidate()
            timer = nil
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

        if let item = player.currentItem {
            let observer = PlayerReadyObserver(player: player)
            item.addObserver(observer, forKeyPath: "status", options: [.new, .initial], context: nil)
            objc_setAssociatedObject(controller, "playerReadyObserver", observer, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }

        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: player.currentItem, queue: .main) { _ in
            onFinish?()
        }

        return controller
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

class PlayerReadyObserver: NSObject {
    private weak var player: AVPlayer?

    init(player: AVPlayer) {
        self.player = player
    }

    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        guard keyPath == "status",
              let item = object as? AVPlayerItem else { return }
        if item.status == .readyToPlay {
            player?.play()
        }
    }
}
