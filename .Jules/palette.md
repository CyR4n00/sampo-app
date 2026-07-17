## 2024-07-17 - Flutter Empty States & Disabled Buttons
**Learning:**
1. Empty UI states in Flutter (replacing `Spacer()`) can trigger `RenderFlex` overflow errors on small viewports if not properly wrapped in `SingleChildScrollView`.
2. Disabled buttons in Flutter do not provide semantic context to screen readers by default. Adding a `Tooltip` wrapper around a disabled button provides both visual helper text on hover/long-press and semantic guidance for assistive technologies explaining *why* it is disabled.
**Action:** When adding empty states in Flutter, ensure they are inside a scrollable container. Always wrap disabled interactive elements with informative Tooltips or helper text to explain the disabled state constraint.
