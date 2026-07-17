## 2024-05-24 - AnimatedBuilder Static Child Optimization
**Learning:** In Flutter, if an `AnimatedBuilder` encloses a widget tree that does not depend on the animation's value, it will cause unnecessary frame-by-frame rebuilds of that entire static tree.
**Action:** Always extract the static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless rebuilds and improve rendering performance.
