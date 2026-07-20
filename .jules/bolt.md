## 2024-07-20 - AnimatedBuilder static child caching
**Learning:** In Flutter, using `AnimatedBuilder` without passing the static parts of the widget tree to the `child` parameter causes those static parts to be needlessly rebuilt on every animation frame.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
