## 2024-07-15 - Prevent RenderFlex Overflows in Empty States
**Learning:** Using `Spacer()` for empty UI areas in Flutter can cause `RenderFlex` overflow errors on small viewports (like during widget testing). Empty states must be wrapped in `SingleChildScrollView`.
**Action:** Always wrap expandable empty states in `SingleChildScrollView` instead of using `Spacer()`, and add explanatory Tooltips to disabled buttons to improve accessibility.
