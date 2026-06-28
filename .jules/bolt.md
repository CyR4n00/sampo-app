## 2024-05-18 - AnimatedBuilder Rebuild Optimization
**Learning:** Found a performance bottleneck where a complex character widget tree (`_buildCharacterBody()`) was being rebuilt on every frame of a continuous breathing animation, despite its state being static relative to the translation.
**Action:** Extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
