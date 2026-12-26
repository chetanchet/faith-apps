# FaithApps

A production-structured iOS SwiftUI monorepo with one shared Swift package, **FaithCore**, and three widget-first faith + Screen Time apps:

| App | Tradition | Lock rule |
| --- | --- | --- |
| **Selah** | Christian | Locks selected apps until the daily prayer / devotion check-in |
| **NoorLock** | Muslim | Locks during salah windows or until the daily prayer / dhikr check-in |
| **Sankalp** | Hindu | Locks selected apps until the daily mantra / reflection check-in |

Each app has its own main target and WidgetKit extension. Brand colors, copy, App Group IDs, StoreKit product IDs, and ritual modules are injected through `FaithBrandConfig`.

## Quick start (Mac)

```bash
brew install xcodegen
xcodegen generate
open FaithApps.xcodeproj
```

Then choose the **Selah**, **NoorLock**, or **Sankalp** scheme and run on an iOS 17+ Simulator.

## Screenshots

Simulator captures of the Liquid Glass Today heroes, ritual counters, streak medallions, and paywall Lock Screen preview:

| Selah Today | NoorLock Today (Arabic RTL) | Sankalp Today (Hindi) |
| --- | --- | --- |
| ![Selah Today hero](docs/screenshots/selah_today_hero.png) | ![NoorLock Today hero in Arabic RTL](docs/screenshots/noorlock_today_hero_rtl.png) | ![Sankalp Today hero in Hindi](docs/screenshots/sankalp_today_hero.png) |

| NoorLock Tasbih | Sankalp Japamala | Selah streak medallions |
| --- | --- | --- |
| ![NoorLock Tasbih](docs/screenshots/noorlock_tasbih.png) | ![Sankalp Japamala](docs/screenshots/sankalp_japamala.png) | ![Selah streak medallions](docs/screenshots/selah_medallions.png) |

![Selah paywall Lock Screen preview](docs/screenshots/selah_paywall_lockscreen.png)

Requirements:

- macOS with Xcode 15 or newer
- [XcodeGen](https://github.com/yonaskolb/XcodeGen)
- iOS 17.0 deployment target

## Repository layout

```
Packages/FaithCore/          Shared models, services, onboarding, paywall, widgets
Apps/Selah/                  Christian app + SelahWidgets
Apps/NoorLock/               Muslim app + NoorLockWidgets
Apps/Sankalp/                Hindu app + SankalpWidgets
StoreKit/                    Local StoreKit 2 configuration files
project.yml                  XcodeGen spec for all six targets
```

## Simulator testing notes

Apple’s Family Controls entitlement is not required to exercise the product flow in Simulator.

- `AppBlockerFactory` returns `MockAppBlockerService` on Simulator and in SwiftUI previews.
- Onboarding shows a realistic catalog of distracting apps (Instagram, TikTok, YouTube, and others).
- Completing the daily prayer / salah / mantra check-in clears the mock shield and updates widgets through the App Group snapshot.
- Each scheme is wired to a local `.storekit` file so weekly and annual plans, free trials, and restore can be tested without App Store Connect.
- Widgets read `UserDefaults(suiteName:)` via `AppGroupStore` and reload with `WidgetCenter.shared.reloadAllTimelines()`.

On a physical device, after Apple grants Family Controls, the same `AppBlockerService` protocol uses `FamilyControls`, `ManagedSettings`, and `DeviceActivity`.

## FaithCore tests

```bash
xcodegen generate
xcodebuild \
  -project FaithApps.xcodeproj \
  -scheme FaithCore \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  CODE_SIGNING_ALLOWED=NO \
  test
```

`swift test --package-path Packages/FaithCore` also runs the same suite on the Mac host.

Coverage includes the streak engine, salah solar calculator, daily content rotation, App Group persistence, and the mock blocker unlock flow.

## App Store / Family Controls checklist

1. Enroll the Apple Developer team that will own `com.faithapps.selah`, `com.faithapps.noorlock`, and `com.faithapps.sankalp`.
2. Create matching App IDs and WidgetKit extension IDs (`*.widgets`).
3. Enable **App Groups** and create:
   - `group.com.faithapps.selah`
   - `group.com.faithapps.noorlock`
   - `group.com.faithapps.sankalp`
4. Request the **Family Controls** entitlement from Apple for each host app. Distribution builds cannot shield other apps until this is approved.
5. Enable **In-App Purchase** and create auto-renewable subscriptions:
   - `com.faithapps.selah.weekly` / `com.faithapps.selah.annual`
   - `com.faithapps.noorlock.weekly` / `com.faithapps.noorlock.annual`
   - `com.faithapps.sankalp.weekly` / `com.faithapps.sankalp.annual`
6. Add a subscription group per app, configure free trials, and attach the products in App Store Connect.
7. For background enforcement while the app is suspended, add a `DeviceActivityMonitor` extension plus Shield Configuration / Shield Action extensions. The current targets schedule `DeviceActivity` from the host app; the monitor extension is the production follow-up once the entitlement is granted.
8. Provide privacy nutrition labels for Screen Time, purchases, and (NoorLock) optional location used only for salah calculation.
9. Replace the generated placeholder app icons before submission.
10. Test the full path on device: authorize Screen Time → pick apps → complete the daily ritual → confirm the shield lifts → confirm Lock Screen and Home Screen widgets refresh.

## Content notes

- Selah verses ship in public-domain **WEB** and **KJV**.
- NoorLock ayah English follows the public-domain Pickthall rendering, with Arabic and transliteration.
- Sankalp Gita and mantra English lines are original concise meanings written for this app, with Devanagari and transliteration.

## CI

`.github/workflows/ios-build.yml` installs XcodeGen on macOS, generates `FaithApps.xcodeproj`, and builds all three schemes for the iOS Simulator.
