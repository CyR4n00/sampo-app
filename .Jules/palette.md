## 2023-10-24 - Empty States & Tooltips
**Learning:** Using `Spacer()` for empty areas can cause `RenderFlex` overflow errors on small screens during testing, and disabled interactive elements need explanatory tooltips. Empty tooltip messages can cause exceptions.
**Action:** Replace `Spacer()` with informative empty states wrapped in `SingleChildScrollView`. Always wrap disabled buttons in a `Tooltip` with a valid, non-empty explanatory string.
