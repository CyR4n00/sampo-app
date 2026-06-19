## 2024-05-24 - Flutter AnimatedBuilder Rebuild Optimization
**Learning:** `AnimatedBuilder` triggers its `builder` function on every tick. If the widget being animated contains static or complex parts that don't depend on the animation value, putting them directly inside the `builder` causes needless re-renders.
**Action:** Use the `child` parameter of `AnimatedBuilder` to pass in the static or independently managed parts of the widget. This ensures they are built only once and passed as a reference to the `builder`, improving frame-rate efficiency.
