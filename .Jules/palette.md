## 2024-05-24 - Supportive Empty States and Tooltips
**Learning:** Using `Spacer()` for empty UI areas in Flutter can lead to `RenderFlex` layout overflow errors on small screens, especially when content is expected to expand. Additionally, disabled buttons without explanation can be frustrating for users.
**Action:** Replace `Spacer()` with supportive empty states (like icons and helper text) wrapped in a `SingleChildScrollView` to prevent overflow. Always use `Tooltip` to explain why a disabled button cannot be clicked.
