## 2024-07-14 - Empty States & Disabled Buttons
**Learning:** Empty lists using Spacer() can cause RenderFlex overflow errors on small viewports. Furthermore, users lack guidance on what to do. Disabled buttons without tooltips leave users confused about why an action is unavailable.
**Action:** Always replace Spacer() in empty list areas with an informative empty state wrapped in SingleChildScrollView. Wrap disabled interactive elements in a Tooltip to explain their disabled state.
