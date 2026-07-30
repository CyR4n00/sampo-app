## 2024-05-24 - Flutter AnimatedBuilder Rebuild Optimization
**Learning:** In Flutter, using `AnimatedBuilder` without the `child` parameter causes the entire subtree inside the builder to rebuild on every animation frame. For complex static subtrees (like character drawing), this is very inefficient.
**Action:** Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder` to prevent needless frame-by-frame rebuilds. Use `child` within the builder to reference it.
