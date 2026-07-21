## 2024-07-21 - Optimize AnimatedBuilder rebuilds
**Learning:** Rebuilding static widget subtrees inside `AnimatedBuilder`'s builder function on every animation frame is a common performance anti-pattern in Flutter.
**Action:** Always extract static parts of the animated widget tree and pass them via the `child` parameter to `AnimatedBuilder` to prevent needless frame-by-frame rebuilds and improve rendering performance.
