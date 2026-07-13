## 2024-07-13 - Informative Empty States and Disabled Tooltips
**Learning:** Empty states built with `Spacer()` can cause RenderFlex overflow errors during testing on small viewports. Additionally, disabling buttons without explanations is a poor experience.
**Action:** Always wrap expandable empty state UI in `Expanded(child: Center(child: SingleChildScrollView(...)))`. Wrap disabled buttons in a `Tooltip` that explains why they are disabled and how to enable them.
