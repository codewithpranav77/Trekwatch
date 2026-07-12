# 🏕️ TrekWatch

> **Explore | Protect | Rescue**

TrekWatch is a Flutter-based geofencing safety app that monitors your real-time location and automatically alerts you when you enter a designated danger zone. Built for trekkers, campus safety, and any scenario where location-based awareness is critical.

---

## 📱 Screenshots

| Home Screen | Geofencing Map | Emergency Alert |
|:-----------:|:--------------:|:---------------:|
| Welcome screen with navigation | Live Google Maps with safe/danger zones | Instant alert when entering danger zone |

---

## ✨ Features

- 🗺️ **Live Google Maps Integration** — Real-time map view powered by Google Maps Flutter
- 📍 **GPS Location Tracking** — Continuously tracks the user's current position using Geolocator
- 🔵 **Live Position Marker** — Shows your current location on the map with a blue marker
- 🟢 **Safe Zone Visualization** — Green circle overlay marks the designated safe area (200m radius)
- 🔴 **Danger Zone Geofencing** — Red circle overlay marks the danger zone (50m radius); entry triggers an instant alert
- 🚨 **Emergency Alert Screen** — Full-screen warning with an SOS call button when a danger zone is entered
- ↩️ **Return to Safety** — One-tap navigation back to the map from the alert screen

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| [Flutter](https://flutter.dev) `3.24.4` | Cross-platform UI framework |
| [Dart](https://dart.dev) `^3.5.4` | Programming language |
| [`google_maps_flutter`](https://pub.dev/packages/google_maps_flutter) `^2.10.1` | Google Maps rendering |
| [`geolocator`](https://pub.dev/packages/geolocator) `11.1.0` | GPS & location services |

---

## 📂 Project Structure

```
trekwatch/
├── lib/
│   ├── main.dart         # App entry point, routing (Home → Map → Alert)
│   ├── geo.dart          # MapScreen: live GPS tracking + geofencing logic
│   └── emergency.dart    # AlertScreen: danger zone warning + SOS button
├── android/              # Android platform files
├── ios/                  # iOS platform files
├── web/                  # Web platform files
├── windows/              # Windows platform files
└── pubspec.yaml          # Dependencies & project config
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `>=3.24.4`
- A Google Maps API Key ([Get one here](https://console.cloud.google.com/))
- Android Studio / VS Code with Flutter plugin

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/codewithpranav77/Trekwatch.git
   cd Trekwatch
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add your Google Maps API Key**

   - **Android** → `android/app/src/main/AndroidManifest.xml`:
     ```xml
     <meta-data
         android:name="com.google.android.geo.API_KEY"
         android:value="YOUR_API_KEY_HERE"/>
     ```
   - **iOS** → `ios/Runner/AppDelegate.swift`:
     ```swift
     GMSServices.provideAPIKey("YOUR_API_KEY_HERE")
     ```

4. **Run the app**
   ```bash
   flutter run
   ```

---

## 🗺️ How Geofencing Works

```
User enters app
      │
      ▼
GPS permission requested
      │
      ▼
Real-time position stream starts (every 5m movement)
      │
      ▼
Distance calculated to danger zone center
      │
   < 50m?
   /     \
 YES      NO
  │        │
Alert    Continue
shown    monitoring
```

- **Safe Zone** — Centered at College (17.5987°N, 78.5429°E), radius **200m**
- **Danger Zone** — Centered at Canteen (17.6000°N, 78.5440°E), radius **50m**
- Alert fires **once per entry** and resets when the user returns to map

---

## 📋 Permissions Required

| Platform | Permission |
|---|---|
| Android | `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION` |
| iOS | `NSLocationWhenInUseUsageDescription` |
| Web | Browser Geolocation API |

---

## 🔮 Roadmap

- [ ] SOS call / SMS integration
- [ ] Custom geofence zone creation by user
- [ ] Push notifications for background geofence triggers
- [ ] Multiple danger zones support
- [ ] Trek route recording & history

---

## 👨‍💻 Author

**Pranav Reddy**
- GitHub: [@codewithpranav77](https://github.com/codewithpranav77)

---

## 📄 License

This project is for educational purposes. All rights reserved © 2024 Pranav Reddy.
