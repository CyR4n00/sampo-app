## 2024-07-10 - Replace Spacer in Empty States
**Learning:** Using `Spacer()` in empty states for lists that can grow or shrink causes `RenderFlex` overflow errors during testing on smaller viewports.
**Action:** Always wrap empty state components in an `Expanded(child: SingleChildScrollView(...))` combination rather than pushing them down with a `Spacer()` to ensure flexibility on varied screen sizes.
