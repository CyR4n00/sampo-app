## 2024-07-15 - AnimatedBuilder Rebuild Optimization
**Learning:** In Flutter, passing complex or nested widgets directly into the `builder` function of an `AnimatedBuilder` causes the entire widget tree inside it to be needlessly rebuilt on every frame/tick of the animation.
**Action:** Always extract the static parts of animated widget trees and pass them via the `child` parameter of the `AnimatedBuilder`. Then, use the `child` parameter passed into the `builder` function to construct the animated UI, ensuring only the necessary layout logic is evaluated frame-by-frame.
