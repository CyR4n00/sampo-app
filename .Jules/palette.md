## 2024-06-26 - Add Empty States and Tooltips for Disabled States
**Learning:** Empty states in listviews provide better initial guidance to users than plain blank spaces, and explaining *why* a button is disabled using a tooltip avoids user confusion. Also, wrapping empty states in SingleChildScrollView prevents RenderFlex overflow on small viewports.
**Action:** Always include an informative empty state for lists that can be empty. Wrap them in SingleChildScrollView. Add tooltips explaining the required action for disabled buttons.
