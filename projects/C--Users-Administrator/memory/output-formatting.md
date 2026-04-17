---
name: Output Formatting Rules for Windows Terminal
description: Avoid garbled characters (mojibake) when outputting mixed Chinese and markdown on Windows bash terminal
type: feedback
originSessionId: 25867696-4b58-4f65-90fa-ad478e96063d
---
Rule: Never mix Chinese characters inside markdown formatting markers (`**bold**`, `*italic*`, `|table|`, `` `code` ``). Use English for content that will be wrapped in markdown formatting, or move Chinese text outside the formatting markers.

**Why:** Windows bash terminal (codepage vs UTF-8) corrupts Chinese characters when they appear inside `**` bold markers or `|` table cells, rendering them as Unicode replacement characters (`FFFD`).

**How to apply:** In any markdown table, bold, italic, or code span, use English only. Chinese is fine in plain paragraphs, bullet points, and headings without inline formatting.
