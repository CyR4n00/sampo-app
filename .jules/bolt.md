## 2026-07-18 - [AnimatedBuilder Performance Optimization]
**Learning:** [Flutter rebuilds the entire widget tree inside `builder` of `AnimatedBuilder` on every frame if static parts are not extracted.]
**Action:** [Always extract static parts of animated widget trees and pass them via the `child` parameter of `AnimatedBuilder`.]
