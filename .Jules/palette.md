## 2026-06-17 - Replaced Spacer with Actionable Empty State
**Learning:** Replaced empty spacers with descriptive empty states containing explicit actionable text, icons, and wrapping it in Semantics provides both visual direction and improved accessibility. Further, wrapping inside a `SingleChildScrollView` ensures small viewports don't trigger layout overflow errors during testing.
**Action:** Always replace uninformative empty states (e.g. `Spacer()`) with a clear Semantics-wrapped actionable empty state inside scrollable views to handle viewport constraints.
