## 2024-06-21 - [Flutter AnimatedBuilder Optimization]
**Learning:** Rebuilding static child widgets inside an `AnimatedBuilder`'s builder function can cause unnecessary re-renders up to 60 times a second, creating a performance bottleneck for complex UI trees.
**Action:** Always extract static portions of the widget tree into the `child` parameter of `AnimatedBuilder` and use the `child` reference in the builder function so it is built once and passed down.
