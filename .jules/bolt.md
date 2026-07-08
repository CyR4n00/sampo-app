## 2024-07-08 - AnimatedBuilder rebuild optimization
**Learning:** In Flutter, `AnimatedBuilder` rebuilds its entire builder function on every animation tick. If static child widgets are created inside the builder, they are needlessly rebuilt frame-by-frame, causing performance bottlenecks.
**Action:** Always extract the static, non-animating parts of the widget tree and pass them to `AnimatedBuilder` via the `child` parameter. The builder function will receive this child and only needs to apply the animated transform, preventing redundant rebuilds.
