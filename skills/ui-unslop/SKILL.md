---
name: ui-unslop
description: Checklist for building or reviewing app UI that looks AI-generated, such as accent stripes on cards, helper text under every field, nested modals, ad-style copy, a badge on every row, layout shift, tiny row buttons and mismatched skeletons. Use when building a product screen or reviewing one for generated-looking defaults.
metadata:
  category: visual-media
---

# Unslop your UI

Generated UI goes wrong in the same places once a screen gets complex. Run this checklist when you build a screen and again when you review it.

These are not blanket bans. A rule gives way when a choice carries real intent: a colored border that encodes state, a helper line that prevents a costly mistake, a second dialog that guards destructive work. Cutting things is not the goal. The goal is that every element on screen was chosen on purpose. If you keep an exception, be able to say why in one sentence.

## Related skills

- `frontend-design` sets the visual direction and voice for new UI. This skill checks the result.
- `better-ui` holds exact values for radius, shadows, icons and hover.
- `design-taste-frontend` covers marketing pages and landing sites, not app screens.
- `writing` covers long-form prose. Interface copy follows check 4.

## The checklist

### 1. No accent stripes on cards

Remove the colored bar down the left edge of rounded cards and list items. Borders between rows, table rules and dividers are fine. When color carries meaning, such as an error or the selected item, use it once and say the same thing in text or an icon too.

- Before: each order is a rounded card with a blue, teal, purple or red left stripe.
- After: plain rows with item, customer, price and time, separated by hairline borders.

### 2. Delete extra text

Remove helper sentences that repeat the label, describe the control or explain what a button does. Keep a hint only when it holds a fact the user cannot see, such as a limit, a format or what happens next.

- Before: "Choose the account you would like to export transactions from." under Account, and "Clicking this button will start your export." under the button.
- After: title, the Account, Dates and Format labels, the controls and an Export button.

### 3. Never nest modals

One dialog at a time. Put sub-steps inline in the dialog that is already open: an expanding section, a picker or a step. Do not stack another dialog on top. To confirm discarding work, use an inline confirm or undo, not a modal over a modal.

- Before: New event, then Add guests, then Create group, then a "Discard this group?" dialog, four layers deep.
- After: one New event dialog with guests picked inline, plus Cancel and Create event.

### 4. Write plain copy

Name things by what they are. Label buttons with the action they take. Watch for three habits:

- copy that sells, like an ad
- copy that assumes context the user does not have
- copy that tries to be funny or charming

Examples:

- "Your files, finally free" + "Let's go!" becomes "Files" + "Upload files".
- "Room to breathe" becomes "Storage".
- "Sleep well tonight" becomes "Backups".
- "Goodbye, clutter!" becomes "Deleted files".

### 5. Critique it, then delete more

After a screen works, review it once more just to remove things. Usual candidates are greetings, stat cards nobody asked for, filter chips with one useful option and metadata lines that repeat on every row. Keep what the user's next action needs.

- Before: "Welcome back, Sam", three stat cards, four filter chips, and "Booked 3 days ago on the website" on every row.
- After: the Bookings title, Add booking, and rows with guest, cabin and dates.

### 6. Badges are for exceptions

When every row has a badge, no badge stands out. Show the normal state as plain text and save the badge for the row that needs attention.

- Before: Delivered, On time, On time, Delayed, On time, Delivered.
- After: "Arrives Dec 23" in plain text, and only "Arrives Dec 29, was Dec 24" gets the Delayed badge.

### 7. No layout shift

Reserve space for anything that loads late, such as images, embeds, async counts and fonts. Set `width` and `height` or `aspect-ratio` on media. Content must not move after it first renders.

- Before: the room photo loads in above the title and pushes the price and the Book room button down.
- After: a fixed-ratio photo slot that is there from the first paint, so nothing moves.

### 8. Make the whole row clickable

If a row opens one thing, make the whole row the target instead of a small View button. Use a chevron or hover state to show that the row opens. Get these right:

- **Real link or button.** One `<a>` or `<button>` covers the row, or the row's main link stretches over it. It is reachable with Tab and opens with Enter. It has a visible focus ring. Do not attach a click handler to a bare `div`.
- **Secondary controls still work.** A checkbox, menu or copy button inside the row stays a separate target and stops the event from reaching the row. Do not nest one interactive element inside another.
- **Text selection still works.** Users can still drag to select or double-click a name. If people copy from these rows, add a drag guard: ignore the click when `window.getSelection()` has text or the pointer moved more than a few pixels between down and up. If they do not, skip the guard.

- Before: five patient rows, each with a small View button on the right.
- After: each row is the target, with a chevron and a hover highlight.

### 9. Study real apps

Before you invent a layout for a common screen, such as checkout, settings, an inbox or a list with detail view, look at how two or three mature apps lay out the same screen. Follow the convention unless you have a reason to break it.

- Before: a made-up checkout with the total and the action buried mid-page.
- After: address, delivery date, card, then Total and Place order fixed at the bottom, as real checkouts do.

### 10. Use one skeleton

The loading state uses one skeleton shaped like the content it stands for. Do not show a generic block grid, a spinner and then an empty state in turn. Show "No messages yet" only after loading has finished with no results.

- Before: four large grid blocks, then "No messages yet" for a moment, then the message list.
- After: rows with an avatar circle and two text lines, swapped in place for the real rows.

## Before you finish

Walk the screen in its loading, empty, normal, error and narrow states, and check each item above. Use only the keyboard on any clickable rows. In a review, report each finding with the check number, the element and the fix. Say which states you could not open.
