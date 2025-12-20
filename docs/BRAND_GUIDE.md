# Brick & Sip Brand Guide (Website)

**This is the single source of truth for Brick & Sip's website branding. Keep it strict and practical.**

---

## 1) Brand Summary

Brick & Sip is an adult-only, LEGO-themed social night: build, sip, connect. Premium and minimal. Not affiliated with LEGO®.

---

## 2) Colors (Order of Importance + Usage Rules)

### Primary Background
- **Color:** `#0C1323` (site background)

### Primary Text
- **Color:** `#F5FBF9` (main text on dark bg)

### Primary Accent
- **Color:** `#6F0C1D` (buttons, links, highlights)

### Secondary Accent
- **Color:** `#F5CD49` (tiny highlights only, use sparingly)

### Rare
- **Color:** `#E5202C` (error-only, avoid in marketing UI, use very sparingly)

### Usage Ratios
- 80% background
- 15% text
- 5% accent

---

## 3) Typography (Must Follow)

- **Font Family:** Poppins

- **Titles / Headings:** Poppins Medium (500)
- **Body Text:** Poppins Light (300)

Keep headings short and confident; body text concise and readable.

---

## 4) Tailwind Implementation Rules

- Use Tailwind classes for layout/spacing/typography.

- Define colors in `tailwind.config.js` as semantic tokens:
  - `bg` - primary background
  - `text` - primary text
  - `accent` - primary accent
  - `gold` - secondary accent
  - `danger` - rare/error color

- Default page background must be `bg`, default text must be `text`.

- Links/buttons use `accent` with subtle hover states.

- Avoid gradients and loud shadows. Keep it clean.

---

## 5) Components Rules

### Buttons
- Rounded
- Solid accent background
- Off-white text

### Cards
- Subtle borders using text color with low opacity (e.g. `border-white/10`)

### Sections
- Clear vertical rhythm
- Don't cram content

---

## 6) Required Disclaimer

Add footer disclaimer on every page:

**"Not affiliated with LEGO®."**

