# Lottie Quick Look

A macOS Quick Look extension for previewing Lottie (.json) animations with the spacebar in Finder.

## Features

- Preview Lottie animations directly in Finder using Quick Look (spacebar)
- Animations play automatically in a loop
- Validates JSON files to ensure they're valid Lottie animations
- Native macOS app with SwiftUI

## Requirements

- macOS 13.0 or later
- Xcode 15.0 or later (for building)

## Installation

### Option 1: Build from Source

1. Open `LottieViewer.xcodeproj` in Xcode
2. Wait for Swift Package Manager to resolve dependencies (Lottie library)
3. Select the "LottieViewer" scheme
4. Build and run (⌘R)
5. The app will be installed along with its Quick Look extension

### Option 2: Archive and Export

1. In Xcode, select Product → Archive
2. Export the app
3. Move `LottieViewer.app` to `/Applications`
4. Launch the app once to register the Quick Look extension

## Usage

1. Keep `LottieViewer.app` installed (the Quick Look extension lives inside it)
2. Select any Lottie JSON file in Finder
3. Press the spacebar
4. The animation will play in the Quick Look preview window

## How It Works

The app contains a Quick Look Preview Extension (`LottieQuickLook`) that:

1. Intercepts Quick Look requests for JSON files
2. Validates if the JSON is a valid Lottie animation (checks for `v`, `w`, `h`, `layers` keys)
3. Renders the animation using the [lottie-ios](https://github.com/airbnb/lottie-ios) library
4. Plays the animation in a loop

## Project Structure

```
LottieViewer/
├── LottieViewer.xcodeproj    # Xcode project
├── LottieViewer/             # Main app (container)
│   ├── LottieViewerApp.swift
│   ├── ContentView.swift
│   └── Info.plist
└── LottieQuickLook/          # Quick Look extension
    ├── PreviewViewController.swift
    ├── PreviewProvider.swift
    └── Info.plist
```

## Troubleshooting

### Quick Look doesn't show Lottie previews

1. Make sure LottieViewer.app is in `/Applications`
2. Run `qlmanage -r` in Terminal to reset Quick Look
3. Try logging out and back in

### Extension not loading

Run in Terminal:
```bash
pluginkit -mAvvv -p com.apple.quicklook.preview
```

This shows registered Quick Look plugins. Look for `com.lottieviewer.app.quicklook`.

## License

MIT License
