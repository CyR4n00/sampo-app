## 2024-07-26 - Flutter Empty State Testing Constraints
**Learning:** In Flutter widget testing, using Spacer() in empty lists/sections can cause RenderFlex layout overflow exceptions when tests are run on default small viewports, failing tests incorrectly.
**Action:** Always wrap informational empty states in Expanded(child: SingleChildScrollView(...)) to gracefully handle small testing viewports and prevent false-positive test failures.
