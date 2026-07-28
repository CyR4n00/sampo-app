## 2024-07-28 - Flutter AnimatedBuilder Optimization
**Learning:** In Flutter, `AnimatedBuilder` can cause unnecessary frame-by-frame rebuilds of complex widget trees if static parts are reconstructed inside the `builder` function.
**Action:** Always extract static, non-animated parts of the widget tree and pass them via the `child` parameter of `AnimatedBuilder`, then use that `child` within the `builder` function to optimize rendering performance.
