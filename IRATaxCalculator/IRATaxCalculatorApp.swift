import SwiftUI

@main
struct IRATaxCalculatorApp: App {
    @StateObject private var ads = AdsManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(ads)
                .onAppear { ads.start() }
        }
    }
}
