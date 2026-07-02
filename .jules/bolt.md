## 2024-07-02 - AnimatedBuilder static subtree rebuilds
**Learning:** In Flutter, AnimatedBuilder rebuilds its entire `builder` closure on every animation tick. If a static widget tree is constructed inside the `builder`, it will cause needless, expensive frame-by-frame rebuilds of those widgets, reducing performance.
**Action:** Always extract the static parts of an animated widget tree and pass them via the `child` parameter of the `AnimatedBuilder`. This ensures the static components are built only once and reused during the animation.
