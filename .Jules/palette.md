## 2024-07-04 - Empty State and Disabled Buttons
**Learning:** Empty lists in UI layout without semantic empty states create visual disconnect and risk RenderFlex overflows on smaller devices, and disabled buttons without tooltips lack clarity.
**Action:** Always provide an informative, scrollable empty state (e.g., wrapped in SingleChildScrollView) instead of Spacer(), and ensure disabled buttons include a descriptive Tooltip.
