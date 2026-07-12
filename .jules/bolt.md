## 2024-05-24 - Optimize Flutter AnimatedBuilder Render Pipeline
**Learning:** In Flutter, AnimatedBuilder rebuilds its entire tree every frame if static parts aren't separated. `_buildCharacterBody()` was being unnecessarily rebuilt at 60fps during a simple translation animation.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
