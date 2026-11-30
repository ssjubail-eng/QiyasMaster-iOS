import SwiftUI

@main
struct QiyasMasterApp: App {
    @StateObject private var progressStore = UserProgressStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progressStore)
        }
    }
}
