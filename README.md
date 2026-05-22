![Uber Signature](ubersignature.png)

> **Frozen.** This library is frozen and will not receive updates. It exists solely to support existing projects that depend on it until they migrate to an alternative solution. The `swift-only` branch is the recommended version — it removes all Objective-C code and adds Swift Package Manager support.

Mimicking pen-on-paper signatures with a touch screen presents a difficult set of challenges.

The rate touch events are emitted does not provide enough information to mimick the same smooth line the user made with their finger. Simply drawing straight lines between the touch points will yield an unnatural looking line made of discrete sections - especially when the user is moving their finger fast, as the number of touch events stays constant, providing even fewer points per unit of distance moved.

Touches are also collected on the main thread, so any bottleneck on the main thread can adversely affect the frequency with which touches are collected.

Real pen-on-paper signatures vary in line thickness, related to the speed the pen is moved and how hard/soft it is applied to paper. Emulating this requires the use of a more complex drawing routine invloving calculating shapes rather than a line of set weight simply plotted between the touch points.

With UberSignature, we attempted to engineer a solution that feels responsive and produces realistic looking signatures. The implementation separates responsiblities across multiple classes, making the logic easier to understand and maintain. The core algorithm is also written synchronously so its execution can be easily followed. A wrapping class then encapsulates this and provides it asynchronously.

The package provides a `SignatureDrawingViewController` that detects touches and draws a signature-styled line as the user moves their finger. It supports instantiating with a previous image, getting the current signature image, resetting, and changing signature color. It works at any size and responds to auto-layout resizing.

## Installation

### Swift Package Manager

In Xcode, go to **File → Add Package Dependencies** and enter the repository URL, or add it directly to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/uber/UberSignature.git", from: "1.0.4")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "UberSignature", package: "UberSignature")
        ]
    )
]
```

## Usage

Instantiate a `SignatureDrawingViewController`, optionally with an image as the starting signature:

```swift
let signatureVC = SignatureDrawingViewController(image: existingImage)
```

Add it as a child view controller and position its view with Auto Layout or a fixed frame. The backing signature image resizes automatically to fit.

```swift
addChild(signatureVC)
view.addSubview(signatureVC.view)
signatureVC.didMove(toParent: self)
```

Retrieve the current signature as a `UIImage` (transparent background):

```swift
let image = signatureVC.fullSignatureImage
```

Reset the signature:

```swift
signatureVC.reset()
```

![Signature Demo](sign.gif)
