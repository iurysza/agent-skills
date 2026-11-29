# UI craft and motion cheatsheet

Distilled from `emilkowalski/skills` (`64eb3de`, Nov 2026: `ui-cheatsheet.md`, `performance-cheatsheet.md`, and `emil-design-eng`). Read this when adding motion, press states, popovers, or fixing janky UI.

## UI details

| Problem | Fix |
| --- | --- |
| Old timestamps read "340 days ago" | Switch to an absolute date after a week |
| Numbers jitter as they change | `font-variant-numeric: tabular-nums` |
| Large headings look loose | Tighter tracking such as `-0.02em` |
| Body text reads awkwardly | Cap line length near `65ch` |
| Button feels unresponsive | `transform: scale(0.97)` on `:active` |
| Avatar squishes into an oval | `flex-shrink: 0` on the avatar |
| Gradient fade shows a hard edge | Use an eased gradient with extra stops along an ease curve |
| Transition still feels abrupt | Add subtle `filter: blur(2px)` during the transition |
| Dropdown feels sluggish | `ease-out` under `300ms`, never `ease-in` |
| Popover grows from the wrong spot | Set `transform-origin` at the trigger (modals stay centered) |
| Count reads "1 members" | Pluralize with `Intl.PluralRules` |

## Motion rules

- Keep UI transitions under `300ms`. Documented exceptions: modals and drawers up to `500ms`, toasts around `400ms`.
- Never animate from `scale(0)`. Enter from `scale(0.95); opacity: 0` so elements feel grounded.
- Never write `transition: all`. List exact properties (`transition: transform 200ms var(--ease-out)`).
- Use `motion/react` (not `framer-motion`) when importing Motion springs (`useSpring`, `useTransform`, `useMotionValue`).
- Respect `prefers-reduced-motion`: disable or shorten non-essential movement.

## Performance

| Problem | Fix |
| --- | --- |
| Animation stutters | Animate `transform` and `opacity`, not `width`, `height`, or `top` |
| Long list scrolls slowly | Virtualize so only visible rows render |
| Blur causes frame drops | Keep animated `blur()` under `20px` |
| Motion `x`/`y` drops frames | Use `motion` 14.2+ or animate a `transform` string |
| React re-renders every frame | Mutate `ref.current.style` or a motion value, not React state |
| Element shifts 1px as motion starts | Add `will-change: transform` only where observed |
