# `omarchy-library` — Project Overview & Architecture

`omarchy-library` (`sero.library`) is a local, offline, typeset book-reader plugin for the **Omarchy** desktop bar (Quickshell / Qt Quick). It bundles 126 complete public-domain and openly licensed books with cover art and the Literata serif typeface, presenting them as paginated spreads rather than scrolling walls of text.

---

## 1. Plugin Metadata & Entry Point

- **Manifest:** `manifest.json`
  - **ID / IPC Target:** `sero.library`
  - **Kind:** `bar-widget` (default section: `right`, `allowMultiple: false`)
  - **Entry Point:** `ReaderPanel.qml`
- **Bar Icon:** `Book.qml` draws a compact open-book SVG (`QtQuick.Shapes`) in the Omarchy bar so it does not depend on Nerd Font glyph variants.

---

## 2. Core Architecture

The plugin separates **state/orchestration** (QML), **pure data/typesetting logic** (JavaScript), and **presentation views** (QML):

### State & Orchestration (`ReaderPanel.qml`)
- **Persistent State:** Stored in `~/.local/state/omarchy/sero.library/library.json` via Quickshell `FileView`. Nothing is written until a book is opened. Persists:
  - Last reading position (`book`, `chapter`, `verse`)
  - Recent books list
  - Highlights (6 color slots), bookmarks, and notes (keyed by `<book>:<chapter>:<verse>`)
  - Typography & display preferences (`fontSize` 14–30 px, default 18 px; `followTheme`; `fullscreen`)
- **View Modes:** Switches between four primary modes:
  1. `read` — `Pages.qml` (paginated reading view)
  2. `library` — `Library.qml` (126-book shelf & filter)
  3. `search` — `SearchView.qml` (full-text search)
  4. `keys` — `KeysView.qml` (keyboard shortcut reference)
- **Card vs. Fullscreen:** Both modes use the same `ReaderPanel.qml` at two sizes; pressing `f` toggles a two-page full-screen spread.
- **Clipboard:** Copying a passage (`y`) invokes `wl-copy` with the passage text and formatted citation.

### Data & Typesetting Engine (`Model.js`)
`Model.js` is a pure JavaScript module with **no QML dependencies**, allowing it to be tested headlessly in Node.js (`test/model.test.cjs`). It handles:
- **Catalog & Navigation:** `hasBook`, `bookName`, `chapterCount`, `chapterLabel`, `nextChapter`, `partTitle`.
- **Typesetting & Rich Flow:** `chapterItems`, `chapterFlow`, and `flowHtml` convert raw chapter/passage data into formatted HTML—preserving block quotes (with indented quote rules), italics, bold weights, and small caps.
- **Pagination:** `paginate` splits chapter flows into discrete pages.
- **Full-Text Search:** `buildSearchIndex` and `search` support multi-word queries, exact phrases (`"a phrase"`), and exclusions (`-excluded`), returning highlighted snippets.
- **Citations & Utilities:** `referenceLabel` formats citations (e.g. `Notes from Underground · Part II: À Propos of the Wet Snow · IV · ¶5`), `plainText` strips markup, and `parseGutenberg` parses Project Gutenberg search JSON.

### Theming & Typography (`Theme.qml`)
- **Dual Palette:** Supports a dedicated light/dark Library palette or `followTheme` (`o`) to derive surfaces, ink, rules, and accents dynamically from the live Omarchy shell theme (`Commons.Color`).
- **Script-Aware Fonts:** Uses bundled `fonts/Literata.ttf` and `fonts/Literata-Italic.ttf` for Latin and Cyrillic text, and automatically selects appropriate system serif/Naskh/Nastaliq/CJK fonts with adjusted scale, leading, and RTL support when needed.

---

## 3. UI Views & Components

| File | Role |
| :--- | :--- |
| `Pages.qml` | Page-based reader with hanging passage numbers, running folios, click/scroll page turns, passage selection (`j`/`k` or click), highlights (`1`–`6`, `0` clear), bookmarks (`b`), notes (`n`), and copy (`y`). |
| `Library.qml` | Shelf listing all 126 books with covers (`assets/covers/`), reading parts, and *Continue reading*. Supports instant filtering by title/author and direct part jumps (e.g., `dracula 12` + Enter). |
| `SearchView.qml` | Full-text search across the open book as you type, showing highlighted snippets and jumping to the matching passage on Enter. |
| `KeysView.qml` | Interactive keyboard shortcut reference (`?`). |
| `TypeMenu.qml` | Typography and palette popover (`a`) for adjusting font size (`+`/`-`, `Ctrl+0` reset) and toggling the Omarchy theme. |
| `LibraryField.qml` | Styled text input used for library filtering and search. |
| `Pill.qml`, `Caps.qml`, `Dove.qml` | Reusable UI primitives for badges/pills, small-caps labels, and decorative icons. |

---

## 4. Content & Registry Sync

- **Catalog:** `data/library.json` lists all 126 editions, their metadata (author, translator, license, source URL, word/page counts, chapter titles, cover path), thematic groups (`existential`, `ancient`, `dark`, `classics`), and recommended titles.
- **Book Data:** Each edition's full text lives offline in `data/<edition>/all.json`.
- **Registry Sync (`tools/sync_registry.py` & `registry.lock.json`):** Materializes pinned releases from `sybil-library-registry` into `data/`, `Model.js`, `LICENSES.md`, and `SOURCE-STATUS.md`, verifying SHA-256 digests and file sizes.

---

## 5. Key Functionality Summary

- **Offline Page-Based Reading:** 126 complete public-domain/openly licensed works split into original chapters/parts with continuous page turns across parts.
- **Keyboard-First Navigation:**
  - `Space` / `→` (next page), `Shift+Space` / `←` (previous page), `Home` / `End` (first/last)
  - `[` / `]` (previous/next part), `{` / `}` (previous/next book)
  - `c` (library shelf), `/` (search), `g` (find book), `Backspace` (history back), `Esc` (step back / close), `?` (shortcuts)
- **Study Tools:** Passage-level 6-color highlighting, bookmarks, personal notes, temporary search-landing highlights, and citation-aware clipboard copy.
- **Headless Testing & Validation:**
  - `npm test` (`test/model.test.cjs`): Validates all 126 editions, covers, reading flow, search, and rich-text rendering.
  - `omarchy plugin validate .` & `omarchy agent look plugin .`: Validates manifest/QML and renders isolated previews.
  - `tools/test_desktop.sh` (`tools/desktop_test.qml`): Runs a private headless Wayland desktop test without touching live state.
