import Combine
import SwiftUI
import UIKit

@main
struct ShotDetectApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.light)
        }
    }
}

struct ContentView: View {
    @State private var showDetectedAlert = false

    var body: some View {
        Color.white
            .ignoresSafeArea()
            .onReceive(
                NotificationCenter.default.publisher(
                    for: UIApplication.userDidTakeScreenshotNotification
                )
            ) { _ in
                showDetectedAlert = true
            }
            .alert("监测已截图", isPresented: $showDetectedAlert) {
                Button("知道了", role: .cancel) {}
            }
    }
}
