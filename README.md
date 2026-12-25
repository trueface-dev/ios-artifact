# TrueFace iOS Liveness SDK

Standalone native Swift SDK for integrating secure biometric liveness check in iOS applications.

## Integration

Add this package to your `Package.swift` dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/trueface-dev/ios-artifact.git", from: "0.3.5")
]
```

Or add it directly via Xcode Package Manager.

See [CHANGELOG.md](CHANGELOG.md) for what changed in each version.

## Usage

1. Configure camera permission description in your app's `Info.plist`:
   ```xml
   <key>NSCameraUsageDescription</key>
   <string>TrueFace needs access to your camera for liveness verification.</string>
   ```

2. Construct and present the `TrueFaceLivenessViewController`:

```swift
import UIKit
import TrueFaceLiveness

class ViewController: UIViewController, TrueFaceLivenessDelegate {

    func startVerification() {
        let config = TrueFaceConfig(
            backendBaseUrl: "https://api.trueface.dev",
            publicKey: "pk_test_SFJdgYdzDh84SO2jKDwL6qTxQINZCOi6",
            verificationId: "ca93f062-7c46-43b1-be08-5136fc02e83b",
            clientSecret: "vs_4f4PZPic2lkqlY8UEgFcQHLdrMdaY3VM"
        )
        
        let vc = TrueFaceLivenessViewController(config: config)
        vc.delegate = self
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }

    // MARK: - TrueFaceLivenessDelegate

    func livenessViewController(_ vc: TrueFaceLivenessViewController, didUpdateEvent event: [String : Any]) {
        print("Liveness Event: \(event)")
    }

    func livenessViewController(_ vc: TrueFaceLivenessViewController, didCompleteWithResult result: [String : Any]) {
        print("Liveness Success: \(result)")
        vc.dismiss(animated: true)
    }

    func livenessViewController(_ vc: TrueFaceLivenessViewController, didFailWithError error: Error) {
        // "cancelled" when the user tapped the close button; otherwise timeout,
        // faceLost, permissionDenied, networkError…
        let reason = (error as NSError).userInfo[TrueFaceError.reasonKey] as? String
        print("Liveness Error: \(reason ?? "unknown") \(error.localizedDescription)")
        vc.dismiss(animated: true)
    }
}
```

## Waiting for the result

By default the SDK returns as soon as the capture is submitted, usually with status `processing`. The liveness check then finishes on the server, and your backend learns the result from the webhook or `GET /v1/verifications/:id`.

Turn on `waitForResult` to keep the screen open ("Verifying...") until the server decides, for up to the timeout (default 30 s). The SDK then returns the final status: `approved`, `rejected` or `failed`. Your backend then needs **one** `GET /v1/verifications/:id` call to confirm, instead of polling.

- If the timeout passes first, the status is still `processing`. Handle it as "submitted": fall back to the webhook or a poll.
- The status the SDK returns is for your UI only. **Always confirm the verdict on your server** with your secret key before acting on it.

```swift
let config = TrueFaceConfig(
    publicKey: publicKey,
    verificationId: verificationId,
    clientSecret: clientSecret,
    waitForResult: true,
    waitTimeout: 30
)
// result["status"]: approved | rejected | failed | processing (timed out)
```

