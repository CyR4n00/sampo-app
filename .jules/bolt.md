## 2026-07-31 - AnimatedBuilder Rebuild Optimization
**Learning:** Extracting static parts of animated widget trees (like `_buildCharacterBody()`) and passing them via the `child` parameter of `AnimatedBuilder` prevents needless frame-by-frame rebuilds of complex widget trees during animations.
**Action:** Always extract static widgets and use the `child` parameter in `AnimatedBuilder` instead of instantiating them inside the `builder` function.
