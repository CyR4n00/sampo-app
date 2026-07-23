## 2024-07-23 - Empty State RenderFlex Overflows in Tests
**Learning:** During UI testing on smaller default viewports (like in `flutter test`), replacing a `Spacer` with an empty state (icon + text) can cause `RenderFlex` overflow errors if the new content is taller than the available space.
**Action:** Always wrap expandable or dynamic empty states in an `Expanded` containing a `SingleChildScrollView` to ensure layout safety across all viewports and test environments.
