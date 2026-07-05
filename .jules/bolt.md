## 2024-07-05 - AnimatedBuilder Rebuild Optimization
**Learning:** In Flutter, using `AnimatedBuilder` without passing the static parts of the widget tree to the `child` parameter causes the entire subtree inside the `builder` function to rebuild on every single animation frame, leading to unnecessary CPU and layout overhead.
**Action:** Always extract the static, non-animating parts of the widget tree and pass them via the `child` parameter of `AnimatedBuilder`, then use that `child` within the `builder` function to only apply the animation transformation.
