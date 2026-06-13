# SkeSketch — Project Context

> **Migration note:** This repository was migrated from Bitbucket to GitHub.
> The commit history is preserved as-is and is intentionally minimal
> (`Initial Commit`, `first commit`). Do not rewrite history.

## What this is

SkeSketch is a 2012-era iPhone app: a **camera-backed light-box for tracing**.
The rear camera feed is rendered full-screen, and a user-chosen reference image
is overlaid on top of it as a semi-transparent "tracing sheet" so the user can
sketch what they see on paper placed under the device.

This is an **archived legacy app** — it targets iOS 6.0 and depends on iAd,
a framework Apple has since discontinued. It is preserved for history, not
active development.

## Tech stack

- **Language:** Objective-C (manual `@synthesize`, pre-ARC-conventions style but ARC-era project)
- **UI:** UIKit + Storyboards. Two storyboards exist — `MainStoryboard_iPhone`
  (3.5" / 480pt) and `MainStoryboard_iPhone_568h` (4" / 568pt). The correct one
  is chosen at launch in `AppDelegate` by checking `[[UIScreen mainScreen] bounds].size.height`.
- **Camera:** AVFoundation — `AVCaptureSession` with an `AVCaptureVideoDataOutput`
  whose sample-buffer delegate converts each `CVImageBuffer` to a `UIImage` via a
  CoreGraphics bitmap context (CoreVideo / CoreMedia for the buffer types).
- **Ads:** iAd (`ADBannerView`) — banners hidden under `DEBUG` and on ad-load failure.
- **Deployment target:** iOS 6.0, iPhone only (`TARGETED_DEVICE_FAMILY = 1`);
  the Info.plist references an iPad storyboard but the target family is iPhone.
- **No third-party dependencies** — no Podfile, no Cartfile. Only Apple system
  frameworks: UIKit, Foundation, CoreGraphics, AVFoundation, CoreVideo,
  CoreMedia, iAd.
- **Tooling:** Xcode project. JetBrains AppCode metadata lives under `.idea/`.

## Layout

```text
.
├── SkeSketch.xcodeproj/            # Xcode project (objectVersion 46)
├── SkeSketch/                      # App target sources & resources
│   ├── AppDelegate.{h,m}           # Launch; picks storyboard by screen height
│   ├── SkeSkeViewController.{h,m}  # Core screen: camera capture + overlay
│   ├── ExtraViewController.{h,m}   # UITableView listing built-in overlay sheets
│   ├── main.m
│   ├── SkeSketch-Prefix.pch
│   ├── SkeSketch-Info.plist
│   ├── MainStoryboard_iPhone.storyboard       # 3.5" layout
│   ├── MainStoryboard_iPhone_568h.storyboard  # 4" layout
│   ├── Default*.png                # Launch images
│   └── en.lproj/                   # Localized storyboard + InfoPlist.strings
├── IntroViewController.{h,m}       # Reference-image picker (library / camera)
├── DessinScaleB.png / DessinScaleF.png / RedSheet.png / GreenSheet.png  # overlay sheets
├── top_icon.png
├── Icon*.png / iTunesArtwork*      # App icons & App Store artwork
└── .idea/                          # AppCode/JetBrains project metadata
```

## Architecture / flow

1. **`AppDelegate`** — `application:didFinishLaunchingWithOptions:` selects the
   storyboard by screen height, instantiates its initial view controller, and
   makes it the root.
2. **`IntroViewController`** — entry screen. The user picks a reference image
   from the photo library or camera via `UIImagePickerController`. On selection,
   it performs the `didFinishPickingMedia` segue and hands the chosen `UIImage`
   to `SkeSkeViewController` in `prepareForSegue:`.
3. **`ExtraViewController`** — alternative source: a `UITableView` of bundled
   overlay sheets (`Dessin Scale B/F`, `Red/Green Sheet`). Selecting one segues
   (`didFinishSelectExtra`) and passes `[UIImage imageNamed:]` to the tracing screen.
4. **`SkeSkeViewController`** — the heart of the app:
   - Starts an `AVCaptureSession` on the default video device; the
     `captureOutput:didOutputSampleBuffer:fromConnection:` delegate turns each
     frame into a `UIImage` (BGRA pixel buffer → CG bitmap context → image,
     rotated `UIImageOrientationRight`) and shows it in `camPreview`.
   - Overlays the reference image (`skeskeView`) on top, with alpha driven by a
     `UIStepper` (0.1–1.0).
   - Segmented controls switch the overlay between aspect-fill / aspect-fit and
     rotate it 0° / 90°; a third toggles torch on/off or freezes the frame
     (`cameraPause`).
   - Disables the idle timer while visible so the screen stays awake during tracing.

## Conventions (observed in this codebase)

- Tabs for indentation; opening brace on the same line.
- Manual ivar declarations inside the `@interface { ... }` block, plus
  IBOutlets as `__weak`.
- `@synthesize` is written explicitly (`skeskeImage = _skeskeImage`).
- iAd banners are only revealed in non-`DEBUG` builds (`#ifndef DEBUG` around
  `bannerViewDidLoadAd:`).
- Match the existing Objective-C style if editing; this is legacy code and is
  not a place to introduce Swift or modern patterns unless explicitly asked.

## Build & run

- Open `SkeSketch.xcodeproj` in Xcode.
- Select an iPhone target/simulator on iOS 6.0+ and Run.
- A **physical device is recommended** — the core feature is the live camera,
  which the simulator cannot provide.
- **Caveat:** iAd no longer exists in current SDKs, so building against a modern
  Xcode/iOS SDK will fail to link `iAd.framework`. Treat this as a historical
  artifact; building it likely requires an old Xcode + iOS 6/7-era SDK.

## Notes

- `.idea/` (AppCode/JetBrains metadata) is committed to the repo. It is editor
  state rather than app source and would normally be gitignored; the existing
  `.gitignore` only excludes a few JetBrains subpaths, not the whole directory.
  Leave it as-is unless asked to clean it up (history preservation).
- `.DS_Store` is also committed at the repo root despite being listed in
  `.gitignore` — it was added before the ignore rule. Same: leave unless asked.
