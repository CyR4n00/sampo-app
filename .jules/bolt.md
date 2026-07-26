## 2024-07-26 - AnimatedBuilder Optimization
**Learning:** In Flutter, passing the static part of an animated widget tree to `AnimatedBuilder` via its `child` parameter prevents needless frame-by-frame rebuilds of the static part.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder`.
