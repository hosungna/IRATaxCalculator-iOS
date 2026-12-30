import SwiftUI
import UIKit

struct ContentView: View {
    @EnvironmentObject private var ads: AdsManager
    @StateObject private var store = WebViewStore()

    /// Branded chrome behind the status bar and home indicator (#0B6B4A light / #122E3D dark).
    private var chrome: Color {
        Color(UIColor { traits in
            traits.userInterfaceStyle == .dark
                ? UIColor(red: 0x12 / 255.0, green: 0x2E / 255.0, blue: 0x3D / 255.0, alpha: 1)
                : UIColor(red: 0x0B / 255.0, green: 0x6B / 255.0, blue: 0x4A / 255.0, alpha: 1)
        })
    }

    /// Page background matched to the calculator's light / dark themes (#EEF1EE / #0D1512).
    private var pageBackground: Color {
        Color(UIColor { traits in
            traits.userInterfaceStyle == .dark
                ? UIColor(red: 0x0D / 255.0, green: 0x15 / 255.0, blue: 0x12 / 255.0, alpha: 1)
                : UIColor(red: 0xEE / 255.0, green: 0xF1 / 255.0, blue: 0xEE / 255.0, alpha: 1)
        })
    }

    var body: some View {
        VStack(spacing: 0) {
            CalculatorWebView(store: store)
                .background(pageBackground)
            if ads.isReady {
                BannerAdContainer(adUnitID: AdsManager.bannerUnitID, background: pageBackground)
            }
        }
        .background(chrome.ignoresSafeArea())
    }
}
