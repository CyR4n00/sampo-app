## 2024-06-24 - [Empty States and Disabled Interactions]
**Learning:** In Flutter, lists that can be empty need an informative empty state wrapped in `SingleChildScrollView` (or similar scrollable/expandable view) to prevent `RenderFlex` overflow errors on small viewports and provide an accessible description. Disabled buttons must include explanations, typically achieved by wrapping them in a `Tooltip` widget.
**Action:** Always wrap informative empty states in a scrollable widget and use `Tooltip` for disabled interactive elements.
