## 2026-07-01 - [AnimatedBuilder static child optimization]
**Learning:** [In Flutter, building complex UI components directly inside the builder callback of `AnimatedBuilder` causes the entire subtree to be rebuilt on every animation tick. Passing the static parts of the subtree to the `child` parameter and rendering it inside the builder is much more efficient.]
**Action:** [Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.]
