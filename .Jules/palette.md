## 2024-07-05 - Empty States and Disabled Actions in Flutter
**Learning:** Using `Spacer()` for empty spaces in Flutter can cause `RenderFlex` overflow errors on smaller viewports. Additionally, disabled buttons in Flutter lack inherent feedback, which harms accessibility.
**Action:** Replace `Spacer()` with informative empty states wrapped in `Expanded(child: SingleChildScrollView(...))` to handle small screens gracefully. Always wrap disabled interactive elements like `ElevatedButton` with a `Tooltip` (or provide helper text) explaining why they are disabled.
