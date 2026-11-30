import SwiftUI

@main
struct QiyasMasterApp: App {
    @StateObject private var progressStore = UserProgressStore()
    @StateObject private var storeManager = StoreManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progressStore)
                .environmentObject(storeManager)
        }
    }
}
