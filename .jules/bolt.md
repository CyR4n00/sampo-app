## 2024-07-22 - Optimize AnimatedBuilder static child rebuilds
**Learning:** In Flutter, `AnimatedBuilder` re-executes its `builder` function every time the animation ticks. If static widget trees (like `_buildCharacterBody()`) are constructed inside the `builder` instead of being passed as the `child` parameter, they are needlessly rebuilt frame-by-frame, causing significant CPU/UI thread overhead for continuous animations.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
