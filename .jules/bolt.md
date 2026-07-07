## 2024-07-07 - Optimize AnimatedBuilder rebuilds
**Learning:** AnimatedBuilder without the `child` parameter rebuilds the entire widget tree inside its `builder` function on every animation tick. This is a severe performance anti-pattern for complex widget trees when only a small portion actually depends on the animation value.
**Action:** Always extract static, non-animated parts of the widget tree into the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
