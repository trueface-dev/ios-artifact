# Changelog

## 0.3.5

### Added

* **New challenges**: look up, look down and move closer. They are off by default; users see them only if "More challenges" is on in the app's dashboard settings.
* **Close button** on the liveness screen. If the user taps it, `didFailWithError` is called once with the reason `cancelled`. The button is hidden once the capture is complete.
* **Stable failure reasons**: errors passed to `didFailWithError` now carry a reason your code can check, such as `cancelled`, `timeout`, `faceLost`, `permissionDenied` or `networkError`. Read it with `(error as NSError).userInfo[TrueFaceError.reasonKey] as? String`.
* **Drop-off reporting**: the SDK reports how far each session got, so the dashboard can show where users leave.

### Improved

* **Sharper selfies**: the SDK now keeps the sharpest frame where the user looks straight at the camera, so fewer selfies fail the face match because of blur.
* Verifications now record the exact device model, such as `iPhone15,3`, instead of only "iPhone".

### Changed

* If the session cannot start because of a network problem, the error's domain is now `com.trueface` with the reason `networkError`. The original error is in `NSUnderlyingErrorKey`. Update your code if it checks for `NSURLErrorDomain`.
* `Challenge` has three new cases: `lookUp`, `lookDown` and `moveCloser`. If you `switch` over it, handle them or add a default.
