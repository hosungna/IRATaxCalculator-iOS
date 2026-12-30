# IRA Tax Benefit Calculator (iOS)

iOS version of **IRA Tax Benefit Calculator**: a free, offline Traditional IRA tax-savings calculator for the **2025 and 2026** tax years — deductible amount with the workplace-plan phase-out, federal bracket savings, all 50 states + DC, age 50+ catch-up, Before/After table, bracket chart, Share and Copy summary.

**Bundle ID:** `com.hosungna.irataxcalc` · **Version:** 1.0.0 (build 1) · **iOS 16.0+**, iPhone.

## Architecture

SwiftUI app (4 files) wrapping the original calculator as a bundled offline `index.html` in a `WKWebView`, plus real native features:

- **`IRATaxCalculatorApp.swift`** — `@main` App; creates `AdsManager`, starts it on appear.
- **`ContentView.swift`** — `VStack { CalculatorWebView; BannerAdContainer }` with branded chrome behind the status bar / home indicator (`#0B6B4A` light, `#122E3D` dark) and page backgrounds `#EEF1EE` / `#0D1512`; light/dark follows the system.
- **`WebView.swift`** — `WebViewStore` loads `index.html` via `loadFileURL`, registers the `bridge` script message handler and bridges:
  - `{action:"share", text}` → `UIActivityViewController` share sheet
  - `{action:"copy", text}` → `UIPasteboard` + "Summary copied" toast + light haptic
  - `{action:"haptic"}` → `UIImpactFeedbackGenerator`
  External links (irs.gov sources) open in Safari.
- **`Ads.swift`** — `AdsManager` requests **App Tracking Transparency** first, then starts Google Mobile Ads; `BannerAdView` / `BannerAdContainer` show the anchored adaptive AdMob banner at the bottom.

The bundled HTML makes zero network requests (Google Fonts removed, system font fallbacks) and saves all inputs to `localStorage` (persists in the app's WebView data store) so the last numbers return on next launch.

## AdMob (hosungna.cpa@gmail.com / pub-2947983745736162)

- iOS App ID (Info.plist `GADApplicationIdentifier`, `AdsManager.admobAppID`): `ca-app-pub-2947983745736162~8857280054`
- Banner unit (`AdsManager.bannerUnitID`): `ca-app-pub-2947983745736162/2280951778` ("Bottom Banner")
- `NSUserTrackingUsageDescription` + 50 `SKAdNetworkItems` in `Info.plist`.

## Project layout

```
irataxcalc-ios-repo/
  project.yml                                   → XcodeGen spec
  codemagic.yaml                                → Codemagic "iOS Release -> TestFlight" + simulator compile-check workflows
  IRATaxCalculator.xcodeproj/                   → committed XcodeGen-equivalent project (objectVersion 56) + shared scheme
  IRATaxCalculator/
    IRATaxCalculatorApp.swift, ContentView.swift, WebView.swift, Ads.swift
    Info.plist                                  → display name "IRA Tax Calculator", ATT, SKAdNetworkItems, GADApplicationIdentifier
    index.html                                  → bundled offline calculator (same file as Android assets)
    Assets.xcassets/AppIcon.appiconset/AppIcon.png  → 1024×1024, no alpha
  LICENSE
```

## Build & release

- **Codemagic** (free tier): app connected to public GitHub repo `hosungna/IRATaxCalculator-iOS`, workflow `iOS Release -> TestFlight`, App Store Connect integration `pickle-golfhandicap-ci` (key `5WHLG5B553`), App Store provisioning profile for `com.hosungna.irataxcalc` uploaded as `irataxcalc_appstore_profile`, `APP_STORE_APPLE_ID` set to the app's App Store Connect ID.
- **App Store Connect:** app record "IRA Tax Benefit Calculator", TestFlight internal group `Internal Testers` (hosungna@yahoo.com) and external group `Family & Friends` (justinna777@gmail.com), Beta App Review submitted, public link enabled.
- `.xcodeproj` is generated from `project.yml` with `scratch-asc/gen_xcodeproj_ira.py` (XcodeGen-equivalent pbxproj); XcodeGen itself would regenerate an equivalent project on macOS.
