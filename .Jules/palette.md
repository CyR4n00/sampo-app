## 2024-07-22 - Empty States and Conditional Tooltips
**Learning:** In Flutter, wrapping a widget in a `Tooltip` with an empty string (`''`) message can cause exceptions or render empty black squares on hover/long-press. Also, using `Spacer()` for empty states can lead to RenderFlex overflow errors on small viewports during widget testing.
**Action:** Always provide a valid string for `Tooltip` states, or conditionally include the `Tooltip` widget. Ensure scrollable or expandable UI elements (like empty states) are wrapped in a `SingleChildScrollView` rather than using `Spacer()`.
