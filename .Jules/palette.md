## 2024-05-24 - Improve empty state and disabled button UX
**Learning:** Empty states with informative text and icons help guide the user better than a blank screen or a generic `SizedBox`. Additionally, disabled buttons can be frustrating if users do not know *why* they are disabled. Adding a `Tooltip` to disabled interactive elements provides necessary context and improves accessibility.
**Action:** When implementing lists that can be empty, always include an empty state with clear instructions. For disabled buttons, ensure there is an explanatory tooltip or helper text.
