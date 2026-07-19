## 2024-07-19 - Informative Empty States & Disabled Action Guidance
**Learning:** Using `const Spacer()` for empty lists misses an opportunity to guide users and can cause layout issues on smaller viewports. Similarly, disabled buttons without context leave users wondering how to proceed.
**Action:** Always provide an informative empty state wrapped in a `SingleChildScrollView` for empty lists, and wrap disabled actions in a `Tooltip` explaining the required steps to enable them.
