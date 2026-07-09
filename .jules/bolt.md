## 2024-07-09 - AnimatedBuilder Optimization
**Learning:** Passing static parts of an animated widget tree via the `child` parameter of `AnimatedBuilder` prevents unnecessary frame-by-frame rebuilds of those static sub-trees.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter.
