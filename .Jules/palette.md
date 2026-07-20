## 2024-07-20 - Empty States & RenderFlex Errors
**Learning:** Using `Spacer()` for empty states can cause RenderFlex overflow errors on small viewports during testing. Empty states should provide clear instructions and be scrollable.
**Action:** Replace `Spacer()` with an informative empty state wrapped in an `Expanded` and `SingleChildScrollView`. Wrap disabled buttons with an explanatory `Tooltip`.
