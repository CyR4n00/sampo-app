## 2024-06-26 - AnimatedBuilder Optimization
**Learning:** In Flutter, `AnimatedBuilder` can cause unnecessary frame-by-frame rebuilds of complex widget trees if static parts are placed directly inside the `builder` function.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds.
