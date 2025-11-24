//  VenueVideoPlayerView.swift
//  Luna
//

import SwiftUI
import AVKit
import AVFoundation
import Combine

struct VenueVideoPlayerView: View {
    enum ScalingMode {
        case fit
        case fill
    }
    
    let videoName: String
    var scaling: ScalingMode = .fill // default to fit to avoid zoom/cropping
    
    @StateObject private var playerViewModel = VideoPlayerViewModel()
    
    var body: some View {
        ZStack {
            if let player = playerViewModel.player {
                GeometryReader { proxy in
                    PlayerLayerView(player: player, videoGravity: .resizeAspectFill)
                        .frame(width: proxy.size.width, height: proxy.size.height)
                        .ignoresSafeArea()
                        .onAppear { player.play() }
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .background(Color.black) // letterbox bars when using .fit
                    .clipped()
                    .onAppear { player.play() }
                    .onDisappear { player.pause() }
                }
                .ignoresSafeArea() // video can extend edge-to-edge
            } else {
                // Fallback if video fails to load
                LinearGradient(
                    colors: [Color.blue.opacity(0.4), Color.purple.opacity(0.4)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .overlay(
                    VStack {
                        Image(systemName: "video.slash")
                            .font(.system(size: 60))
                            .foregroundColor(.white.opacity(0.5))
                        Text("Video not available")
                            .foregroundColor(.white.opacity(0.7))
                    }
                )
                .ignoresSafeArea()
            }
        }
        .onAppear {
            playerViewModel.loadVideo(named: videoName)
        }
        .onDisappear {
            playerViewModel.cleanup()
        }
    }
}

// MARK: - PlayerLayerView (no controls)
private struct PlayerLayerView: UIViewRepresentable {
    let player: AVQueuePlayer
    let videoGravity: AVLayerVideoGravity
    
    func makeUIView(context: Context) -> PlayerContainerView {
        let view = PlayerContainerView()
        view.playerLayer.player = player
        view.playerLayer.videoGravity = videoGravity
        view.isUserInteractionEnabled = false // prevent any accidental gesture overlays
        return view
    }
    
    func updateUIView(_ uiView: PlayerContainerView, context: Context) {
        uiView.playerLayer.player = player
        uiView.playerLayer.videoGravity = videoGravity
    }
}

private final class PlayerContainerView: UIView {
    override class var layerClass: AnyClass { AVPlayerLayer.self }
    var playerLayer: AVPlayerLayer { layer as! AVPlayerLayer }
}

// MARK: - ViewModel to manage AVPlayer lifecycle
@MainActor
final class VideoPlayerViewModel: ObservableObject {
    // Use AVQueuePlayer + AVPlayerLooper for seamless looping
    @Published var player: AVQueuePlayer?
    private var looper: AVPlayerLooper?
    
    func loadVideo(named name: String) {
        // Try to load from bundle
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp4") else {
            print("❌ Video not found: \(name).mp4")
            player = nil
            looper = nil
            return
        }
        
        print("✅ Loading video: \(name).mp4")
        
        let item = AVPlayerItem(url: url)
        let queuePlayer = AVQueuePlayer()
        queuePlayer.isMuted = true // optional, keep behavior similar to your original
        
        // Create looper for seamless, no-replay looping
        let looper = AVPlayerLooper(player: queuePlayer, templateItem: item)
        
        self.player = queuePlayer
        self.looper = looper
    }
    
    func cleanup() {
        player?.pause()
        looper = nil
        player = nil
    }
}
