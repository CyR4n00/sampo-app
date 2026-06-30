## 2024-10-24 - AnimatedBuilder static child optimization
**Learning:** In Flutter, AnimatedBuilder rebuilds the widget tree returned by its builder function on every animation frame. If a portion of this tree does not depend on the animation's value, rebuilding it continuously is a performance bottleneck.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder`.
