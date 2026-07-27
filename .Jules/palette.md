## 2024-05-18 - Explaining Disabled States and Empty Lists
**Learning:** Users can feel lost when core actions (like generating an OST) are disabled without explanation, and when main content areas (like a mood list) are completely empty.
**Action:** Always provide an informative empty state with instructions for lists, and use `Tooltip` widgets on disabled buttons to explain what the user needs to do to enable them. Never leave `Tooltip` messages empty in Flutter to avoid rendering issues.
