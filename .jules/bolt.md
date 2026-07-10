## 2024-07-10 - AnimatedBuilder Rebuild Optimization
**Learning:** In Flutter, complex static widget trees inside an `AnimatedBuilder`'s `builder` function are needlessly rebuilt every frame (60fps) during the animation, causing significant performance overhead.
**Action:** Always extract the static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder`. Reuse the `child` within the `builder` function to prevent unnecessary frame-by-frame rebuilds.
