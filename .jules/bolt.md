## 2024-05-19 - Optimize AnimatedBuilder rebuilds
**Learning:** AnimatedBuilder without the `child` parameter rebuilds the entire returned widget tree on every frame (e.g., 60fps). For complex static subtrees (like the character illustration), this is a significant and unnecessary CPU/battery bottleneck.
**Action:** Always extract the static, non-animated parts of the widget tree built inside an `AnimatedBuilder` and pass them in via the `child` parameter. The builder function should then only return the animated transformation wrapped around that `child`.
