# Nyocha Verify — Swift Package

On-device biometric liveness and presentation-attack detection. Runs fully
offline: no frame, landmark, or template leaves the device.

This repository contains the Swift package manifest and the model weights. The
library ships as a binary xcframework attached to each release; the engine
source is not public.

## Install

```swift
.package(url: "https://github.com/nyocha/nyocha-verify-swift", exact: "0.1.0-alpha01")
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
That is the free tier rather than a trial clock. Every proof receipt it issues
is stamped `sandbox`, and a production verifier refuses those — which is the
boundary, and on iOS it is the only one.

Android and web also draw a **TEST MODE — NOT FOR PRODUCTION** watermark over
the preview. **iOS does not**, because this binding has no preview to draw on
(below). Nothing on screen distinguishes an unlicensed iOS build from a
licensed one, so check the receipt, not the UI.

To ship to production you need a lease bound to your bundle id. That is an
email, not a configuration step.

## Status

**Pre-alpha**, and the iOS binding is the least finished of the five.

- **There is no camera preview.** `start(config:delegate:)` opens the
  `AVCaptureSession` internally and does not expose it, so there is no layer to
  attach an `AVCaptureVideoPreviewLayer` to. You get a `FrameResult` per frame
  and can render guidance and challenge state, but you cannot show the user
  their own face. Android ships `NyochaVerifyView` for this; iOS has no
  equivalent. If your flow needs a visible selfie view, this binding cannot
  carry it yet.
- **No SwiftUI wrapper.** Wrap a `UIViewController` yourself.
- **Licence verification is not implemented.** `installLicense` caches the
  token; the engine returns `NY_ERR_LICENSE_SIGNATURE` when it tries to verify
  one.
- **The deepfake and injection half is not started.** `deepfakeScore` carries
  blend-consistency statistics and never ends a session. The
  presentation-attack path (print, screen replay, mask) is implemented and
  verified on hardware; that is the part that works.

Read those before building a KYC flow on it.
