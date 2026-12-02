import SwiftUI
import UIKit
import MobileVLCKit

@main
struct ProofHelloApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 16) {
                Text("Video playback test")
                    .font(.headline)
                VideoView()
                    .aspectRatio(16 / 9, contentMode: .fit)
                Text("Public Apple HLS sample")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}

struct VideoView: UIViewRepresentable {
    final class Coordinator {
        let player = VLCMediaPlayer()
    }

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        context.coordinator.player.drawable = view
        let sample = URL(string: "https://devstreaming-cdn.apple.com/videos/streaming/examples/bipbop_16x9/bipbop_16x9_variant.m3u8")!
        context.coordinator.player.drawable = view
        context.coordinator.player.media = VLCMedia(url: sample)
        context.coordinator.player.play()
        return view
    }

    func updateUIView(_ view: UIView, context: Context) {}

    static func dismantleUIView(_ view: UIView, coordinator: Coordinator) {
        coordinator.player.stop()
        coordinator.player.drawable = nil
    }
}
