## 2024-05-24 - Flutter AnimatedBuilder Rebuild Optimization
**Learning:** `AnimatedBuilder` rebuilds its entire `builder` function on every tick of the animation. If the builder contains a large widget tree (like a complex character body) that doesn't actually change based on the animation value, those rebuilds are wasted CPU cycles.
**Action:** Always use the `child` parameter of `AnimatedBuilder` to pass in the static parts of the widget tree. This allows Flutter to cache the child widget and only rebuild the specific transform or effect that depends on the animation value, significantly improving performance (especially for continuous animations like breathing).

## 2024-05-24 - Flutter Timer Test Hangs
**Learning:** Infinite loops with `Future.delayed` (like a blinking routine) will cause Flutter widget tests to hang indefinitely because the test framework waits for all pending timers to complete before finishing.
**Action:** Use `const bool.hasEnvironment('FLUTTER_TEST')` to conditionally disable continuous timer-based routines during widget testing to prevent tests from failing with "A Timer is still pending even after the widget tree was disposed" errors.
