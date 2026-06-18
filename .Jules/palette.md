## 2026-06-18 - Prevent RenderFlex Overflows in Empty States
**Learning:** Empty states (like when there is no list data) can cause RenderFlex overflow errors during widget testing on small viewports if they are not scrollable.
**Action:** Always wrap the main content column of empty states in a `SingleChildScrollView` within an `Expanded` or `Flexible` container to ensure content can scroll if the viewport is too small.
