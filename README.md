# SkeSketch

![platform](https://img.shields.io/badge/platform-iOS%206.0+-blue) ![language](https://img.shields.io/badge/language-Objective--C-orange) ![framework](https://img.shields.io/badge/framework-AVFoundation%20%2B%20UIKit-lightgrey) ![ads](https://img.shields.io/badge/ads-iAd-purple) ![status](https://img.shields.io/badge/status-archived-inactive)

![SkeSketch hero banner](assets/hero.png)

> A camera-backed light-box for tracing: overlay a reference picture on top of the live camera feed and sketch what you see.

## Features

- **Live camera light-box** — the rear camera feed renders full-screen via `AVCaptureSession`, with a chosen reference image laid over it as a semi-transparent tracing sheet.
- **Pick any reference** — load a reference picture from the photo library or capture a fresh one with the camera (`UIImagePickerController`).
- **Built-in drawing aids** — a bundled set of overlay sheets: *Dessin Scale B*, *Dessin Scale F*, *Red Sheet*, and *Green Sheet*, selectable from a list.
- **Adjustable opacity** — a stepper sets the overlay alpha from 0.1 to 1.0 so the trace sheet can be faded against the live view.
- **Aspect & rotation controls** — toggle the overlay between aspect-fill and aspect-fit, and rotate it 90°.
- **Torch control** — turn the LED flash on/off, or freeze the camera frame, from a segmented control (iPad gracefully reports no flash).
- **Stay-awake while tracing** — the idle timer is disabled while the tracing view is on screen.
- **iAd banner** — an `ADBannerView` shows at the bottom (hidden in `DEBUG` builds and when no ad is available).

## Usage

1. Open `SkeSketch.xcodeproj` in Xcode.
2. Select an iPhone device or simulator running iOS 6.0 or later, then build and run.
3. On the intro screen, choose a reference image from the photo library or take one with the camera (a built-in overlay sheet can be picked instead).
4. Point the camera at your drawing surface; the reference appears over the live feed.
5. Use the stepper to fade the overlay, the segmented controls to set aspect / rotation, and the torch control to light the scene or freeze the frame, then trace.

> The app uses the real camera, so a physical device is recommended over the simulator.

## Project layout

```text
.
├── SkeSketch.xcodeproj/            # Xcode project
├── SkeSketch/                      # App target sources & resources
│   ├── AppDelegate.{h,m}           # Launch + storyboard selection (3.5" vs 4")
│   ├── SkeSkeViewController.{h,m}  # Camera capture + overlay tracing screen
│   ├── ExtraViewController.{h,m}   # List of built-in overlay sheets
│   ├── main.m
│   ├── SkeSketch-Prefix.pch
│   ├── SkeSketch-Info.plist
│   ├── MainStoryboard_iPhone.storyboard       # 3.5" layout
│   ├── MainStoryboard_iPhone_568h.storyboard  # 4" layout
│   ├── Default*.png                # Launch images
│   └── en.lproj/
│       ├── MainStoryboard_iPhone.storyboard
│       └── InfoPlist.strings
├── IntroViewController.{h,m}       # Reference-image picker (library/camera)
├── DessinScaleB.png                # Built-in overlay sheets
├── DessinScaleF.png
├── RedSheet.png
├── GreenSheet.png
├── top_icon.png
├── Icon*.png / iTunesArtwork*      # App icons & store artwork
└── .idea/                          # AppCode/JetBrains project files
```

## Tech stack

- **Language:** Objective-C
- **UI:** UIKit, Storyboards (separate 3.5" and 4" layouts, chosen at launch by screen height)
- **Camera:** AVFoundation (`AVCaptureSession`, `AVCaptureVideoDataOutput`), CoreVideo / CoreMedia for per-frame pixel-buffer rendering, CoreGraphics for the bitmap context
- **Ads:** iAd (`ADBannerView`)
- **Deployment target:** iOS 6.0, iPhone (device family 1)
- **Tooling:** Xcode project; JetBrains AppCode metadata under `.idea/`

<sub>Migrated from Bitbucket. Commit history preserved as-is.</sub>
