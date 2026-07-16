## 2024-07-16 - Prevent layout overflows with scrollable empty states & clarify disabled actions
**Learning:** Empty states using `Spacer()` can cause `RenderFlex` layout overflow errors during testing or on very small screens. Also, disabled buttons without context leave users confused about how to proceed.
**Action:** Always wrap empty state widgets in a `SingleChildScrollView` to prevent layout overflows, and use `Tooltip` on disabled buttons to guide the user on the required actions to enable them.
