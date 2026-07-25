## 2024-07-25 - AnimatedBuilder Rebuild Optimization
**Learning:** In Flutter, passing complex widget trees directly inside the `builder` of `AnimatedBuilder` causes them to unnecessarily rebuild on every animation frame, acting as a significant performance bottleneck.
**Action:** Always extract the static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
