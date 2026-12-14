# Studio skeleton

Snippets taken from studios that worked. Adapt the names; keep the behaviour.

## Screening-room shell

```html
<div class="shell">
  <main class="stage">
    <div class="seg" role="group" aria-label="Theme">
      <button data-theme="dark" class="active">Dark</button>
      <button data-theme="light">Light</button>
    </div>
    <section class="window"><!-- real app frame, real copy, live canvas --></section>
    <p class="status"><span id="pickLabel"></span> Press 1 to 6 to switch, Space to replay.</p>
  </main>
  <aside class="rail">
    <h1>Beam and sound</h1>
    <section><h2>Visual</h2><div id="visualGrid"></div></section>
    <section><h2>Sound</h2><div id="soundList"></div></section>
    <footer>
      <button id="replay">Replay</button>
      <button id="copyPick">Copy my pick</button>
    </footer>
  </aside>
</div>
```

```css
.shell { display: grid; grid-template-columns: minmax(0, 1fr) 360px; min-height: 100vh; }
@media (max-width: 980px) { .shell { grid-template-columns: 1fr; } }
@media (prefers-reduced-motion: reduce) { * { animation: none !important; transition: none !important; } }
```

Gallery variant: `.page { max-width: 1200px; margin: 0 auto; }`, a top stage with the live context (Dock, Spotlight, size ladder) at `grid-template-columns: 1.45fr 1fr`, then `.grid { grid-template-columns: repeat(3, minmax(0, 1fr)); }`.

## Options as data

```js
const OPTIONS = [
  { slug: "prism", name: "Prism", blurb: "…", pro: "…", con: "…", uri: "data:image/webp;base64,…" },
];
```

Render every card, label and the copy payload from this array, so names never drift.

## Keyboard

```js
addEventListener("keydown", (e) => {
  if (/INPUT|TEXTAREA/.test(e.target.tagName)) return;
  if (e.key >= "1" && e.key <= String(OPTIONS.length)) select(Number(e.key) - 1);
  else if (e.code === "Space") { e.preventDefault(); replay(); }
  else if (e.key === "ArrowDown" || e.key === "ArrowRight") step(1);
  else if (e.key === "ArrowUp" || e.key === "ArrowLeft") step(-1);
  else if (e.key === "Escape") closeDetail();
});
```

## Copy my pick

`navigator.clipboard` can fail on `file://`, so keep the fallback.

```js
async function copyPick() {
  const text = `Visual: ${visual().name}\nSound: ${sound().name}`;
  let ok = false;
  try { await navigator.clipboard.writeText(text); ok = true; } catch {
    const ta = Object.assign(document.createElement("textarea"), { value: text });
    ta.style.cssText = "position:fixed;opacity:0";
    document.body.append(ta); ta.select();
    try { ok = document.execCommand("copy"); } catch {}
    ta.remove();
  }
  btn.textContent = ok ? `Copied: ${text.replace(/\n/g, " + ")}` : text;
  setTimeout(() => (btn.textContent = "Copy my pick"), 2200);
}
```

## Embedding assets

```bash
cwebp -quiet -q 88 -resize 512 512 icon.png -o icon.webp
printf 'data:image/webp;base64,%s' "$(base64 < icon.webp | tr -d '\n')"
```

Audio: encode short AAC (`.m4a`) or MP3 clips, embed as base64, decode once with `AudioContext.decodeAudioData`, and start audio only after the first user click.

## Canvas and WebGL

- Size the canvas with `devicePixelRatio`, capped at 2.
- Show a visible error banner if WebGL2 is missing or a shader fails to compile. A blank stage hides the failure from QA.
