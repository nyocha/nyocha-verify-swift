# Nyocha Verify — Swift Package

On-device biometric liveness and presentation-attack detection. Runs fully
offline: no frame, landmark, or template leaves the device.

This repository contains the Swift package manifest and the model weights. The
library ships as a binary xcframework attached to each release; the engine
source is not public.

## Install

```swift
.package(url: "https://github.com/nyocha/nyocha-verify-swift", exact: "0.1.0-alpha04")
```

Use `exact:` — a `from:` requirement skips prereleases and resolves nothing
while the only published versions are `-alpha` tags.

## Usage

```swift
import NyochaVerify

try Nyocha.start(config: config, delegate: self)
```

`Nyocha` is the entry point; `NyochaVerify` is the module. The names differ on
purpose — a public type sharing its module's name cannot be imported from a
binary distribution at all.

## Models

The package carries them. Adding the dependency is all you do: eight files,
3.0 MB, in a resource-only target, which SwiftPM copies into a nested bundle
that `Nyocha.defaultModelDirectory()` knows how to find. An app that bundles
its own weights still takes precedence.

## Evaluating

The SDK runs with **no licence key**, for every bundle id, and does not expire.
That is the free tier rather than a trial clock. Every capture receipt it
issues is stamped `sandbox`.

Android draws a **TEST MODE** watermark over the preview; iOS does not yet, so
on iOS the receipt stamp is the only signal an unlicensed build gives.

To go to production, request access by email and we issue a licence bound to
your bundle id:

**nyochalens@gmail.com**

## Status

**Pre-alpha.**

- **The camera preview is `NyochaPreviewView`** — oval, prompts, progress, a
  direction chevron, retry and the result mark. It is less than Android's view:
  no challenge sector arc, no spoken prompts, no fill light, no watermark.
  `Nyocha.captureSession` is also exposed if you would rather drive your own
  `AVCaptureVideoPreviewLayer`.
- **No SwiftUI wrapper.** Wrap a `UIViewController` yourself.
- **Licence verification is not implemented.** `installLicense` caches the
  token; the engine returns `NY_ERR_LICENSE_SIGNATURE` when it tries to verify
  one.
- **The deepfake and injection half is not started.** the deepfake signal reports but never ends a session. The
  presentation-attack path (print, screen replay, mask) is implemented and
  verified on hardware; that is the part that works.

Read those before building a KYC flow on it.
