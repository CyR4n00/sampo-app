## 2024-06-23 - Empty States & Disabled Action Explanations
**Learning:** Found a specific UX pattern gap where empty lists resulted in an empty spacer taking up space, offering no direction to users, while primary action buttons remained disabled without context.
**Action:** When implementing lists that can be empty, always include a scrollable empty state (via `SingleChildScrollView`) to prevent layout issues and provide clear instructional text. Additionally, ensure disabled primary buttons are wrapped in a `Tooltip` to communicate exactly what action the user must take to unlock them.
