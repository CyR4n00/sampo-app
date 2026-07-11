## 2024-07-24 - Empty States and SingleChildScrollView
**Learning:** Using `Spacer()` in scrollable layouts or when an empty state is more appropriate can cause `RenderFlex` overflow errors on small screens and misses an opportunity to guide the user. Furthermore, informative empty states are better for accessibility and user experience.
**Action:** Always prefer informative empty states over empty space, and wrap scrollable or expanding UI blocks in `SingleChildScrollView` to handle different device sizes properly. Ensure disabled buttons have a `Tooltip` explaining why they are disabled.
