# 不系之舟 · An Untethered Boat

The life and poems of Su Shi 苏轼 (Su Dongpo 苏东坡, 1037–1101), as a Chinese handscroll that unrolls right to left as you scroll.

- One ink river runs from Meishan, where he was born, to Changzhou, where he died. A small boat drifts along it.
- 16 stations, each poem in vertical brush columns with a line-by-line English translation (hover a line to see its partner).
- The corner readout shows year, age, coordinates, distance from Meishan, and years away from home.
- Sound is synthesised live in the browser (Web Audio): guqin-tuned plucks, river, rain, sea, a temple bell.
- No build tools or dependencies. Fonts come from Google Fonts.

## Files

| File | What it is |
| --- | --- |
| `src/scroll.html` | The page source (body only, the format claude.ai artifacts use). Edit this one. |
| `index.html` | Standalone page for hosting, generated from the source. |
| `build.sh` | Regenerates `index.html`: `bash build.sh` |

## Run locally

Open `index.html` in a browser, or serve the folder:

```bash
npx serve .
```

## Deploy

Static site, no build step: Vercel serves `index.html` from the repo root.
