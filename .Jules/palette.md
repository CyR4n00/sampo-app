## 2024-07-01 - Empty States and Disabled Buttons
**Learning:** Using `Spacer()` for empty UI areas can lead to confusing blank screens and layout errors on small devices. Disabled buttons without context leave users confused about what action is required.
**Action:** Wrap scrollable/expandable empty states in `SingleChildScrollView` to prevent `RenderFlex` overflow errors. Provide clear instructions for empty lists and wrap disabled interactive elements with an explanatory `Tooltip`.
