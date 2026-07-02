## 2024-07-02 - Empty States in Flutter
**Learning:** Using `Spacer()` for empty UI areas in Flutter can cause `RenderFlex` overflow errors on small screens and provides poor UX.
**Action:** Always use an informative empty state wrapped in `Expanded(child: SingleChildScrollView(...))` for areas that can be empty to ensure responsive layout and better user guidance.
