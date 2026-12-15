# Elf Workshop

The computer version of Elf Workshop: the kids run Santa's toy workshop, with memory (Santa's
List, the Toy Bench), stop-and-go (Freeze!) and rule-switching (Sorting Line) games for ages 3
to 6. It's the same game as the Android tablet app, built as a web page that can be installed
like an app and played offline.

**Play it:** https://amdelaney95-ux.github.io/Elf-Workshop/

It's set up the same way as Witchy Words: hosted on GitHub Pages, with `index.html` at the top
of the repo. That `index.html` isn't written by hand. It's built from the game's project folder
(`elf-workshop`, next to this one), and it has the whole game inside it: code, the drawn art,
and any voice recordings you add (about 2 MB without recordings).

---

## Install it on the computer

Open the site in **Chrome** or **Edge** and click the install icon at the right end of the
address bar (or the browser menu → *Install Elf Workshop* / *Apps → Install this site as an
app*). It gets its own window, a Start menu and taskbar icon, and works without internet once
it's been opened online once.

A big screen helps: the game scales to fill the window, and **F11** makes it full screen.
It also works on a phone or tablet browser ("Add to Home Screen").

## Connect this folder to GitHub (once)

The repository already has this website in it. To let `build-pwa.bat` upload new versions
from this computer, double-click **`connect-github.bat`** here once. It links the folder to
`amdelaney95-ux/Elf-Workshop` without uploading or changing anything. The first time, Git may
open a browser window to sign in to GitHub.

---

## Updating it

After the game changes (in the `elf-workshop` folder), double-click **`build-pwa.bat`** in
**that** folder. It rebuilds `index.html` here, shows what changed, and asks before uploading
to GitHub. The website updates a minute or two later, and an installed copy picks up the new
version the next time it's opened with internet.

Don't edit `index.html` here by hand; the next build replaces it. Everything else in this
folder (manifest, service worker, icons, this README) is kept as is.

## Things to know

- **Progress is saved in the browser** on that computer: each elf, their levels and stats, the
  toy shelf, the workshop rooms and the mirror outfits. It's separate from the tablet's
  progress, and separate between Chrome and Edge. Clearing the browser's site data for this
  site erases it.
- **Sound:** browsers don't allow sound until the page has been clicked once, so the first
  "Who's working today?" may be silent; everything after the first click talks normally. The
  voice is the computer's built-in voice until you add your own recordings to the game.
- **Grown-ups screen** (hold the gear in the top-right corner): players, progress, tips and
  settings work the same as on the tablet.
- **December decorations** come on by the computer's date, the same as the tablet.

---

## How it's built

| File | What it is |
|---|---|
| `index.html` | The whole game, built by `npm run pwa` in the game project (Phaser 3 + Vite, one file with everything inlined). Its `<meta name="elf-workshop-version">` says which version it is |
| `manifest.webmanifest` | App name, colors and icons for installing |
| `sw.js` | Offline support: network first, falling back to the saved copy (same strategy as Witchy Words) |
| `icon-*.png`, `apple-touch-icon.png` | App icons: the elf hat on a present, drawn by the game's `scripts/make-icons.mjs --pwa` |
| `connect-github.bat` | One-time: links this folder to the GitHub repository |
| `tests/` | Checks the site in a real browser, including offline |

## Testing

```bash
bash tests/run-all.sh     # syntax checks, then the browser test
python3 tests/e2e.py      # just the browser test
```

The browser test needs Playwright (`pip install playwright && playwright install chromium`).
It serves this folder on a local web server at `/Elf-Workshop/` (like GitHub Pages) and checks:
the manifest and icons, that the game starts and Start shift opens Santa's List, that the
service worker takes over, that the game still opens with the network switched off, and that a
player made earlier is still there. Screenshots land in `tests/shots/`.
