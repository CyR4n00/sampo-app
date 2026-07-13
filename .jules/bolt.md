## 2026-07-13 - AnimatedBuilder Child Optimization
**Learning:** In Flutter, AnimatedBuilder rebuilds its entire builder function every frame of the animation. If static widget subtrees are placed directly inside the builder, they are unnecessarily rebuilt frame-by-frame, causing performance bottlenecks.
**Action:** Always extract the static parts of an animated widget tree and pass them to the `child` parameter of `AnimatedBuilder`, then use that `child` within the builder function to prevent needless rebuilds.
