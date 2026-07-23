## 2024-05-18 - AnimatedBuilder Rebuild Optimization
**Learning:** Using `AnimatedBuilder` without the `child` property rebuilds the entire widget subtree on every frame, which is inefficient.
**Action:** Always extract the static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
