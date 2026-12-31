# Library for Omarchy (`omalab`)

![Dracula open in the two-page reader](preview.png)

A quiet, typeset library in the Omarchy bar: full public-domain books **and your own local `.txt` / `.pdf` files** set as pages instead of a scrolling wall, with a shelf, full-text search, highlights, notes, and bookmarks. **100% local and offline — no account, no runtime network requests.**

> **Quick Navigation:** [Install](#install) · [Add Local Books (`.txt` & `.pdf`)](#add-local-books-txt--pdf) · [How to Use](#how-to-use) · [Keyboard Shortcuts](#keyboard-shortcuts) · [Testing](#tests)

---

## Install

```bash
omarchy plugin add https://github.com/Aliyan-cmd/omalab.git
omarchy plugin enable sero.library --section right
```

The plugin registers the IPC target `sero.library`. Optional desktop hotkey (`~/.config/hypr/bindings.lua`):

```lua
o.bind("SUPER + CTRL + ALT + L", nil, "omarchy-shell shell toggle sero.library")
```

---

## Add Local Books (`.txt` & `.pdf`)

You can add your own books directly from your computer without any external tools or GitHub sync:

1. Open the Library shelf (click the header title or press `c`).
2. Click the **`+ Add book`** button in the top-right bar.
3. Choose any **`.txt`** or **`.pdf`** file from your system:
   - **`.txt` files** are automatically formatted into paginated chapters/parts and rendered with the same clean typography as built-in books.
   - **`.pdf` files** are rendered **directly as PDF pages** (no text conversion), supporting both single-page card view and two-page fullscreen spread (`f`).
4. Added books appear under **Local books** at the top of the shelf and are saved in `~/.local/state/omarchy/sero.library/local_books.json`.

---

## How to Use

Click the **book mark icon** in the Omarchy bar to open the reader card; press **`f`** to toggle a two-page full-screen spread. The first open starts at *Notes from Underground*.

### Mouse Controls
- **Turn pages:** Click the left or right edges of the page, or scroll with the mouse wheel.
- **Select a passage:** Click any passage (double-click to copy it with its citation).
- **Open Library:** Click the book title in the header.
- **Toggle Card:** Click the book mark icon in the Omarchy bar.

### Features
- **Paginated Reading:** Each book is split into its original chapters or reading parts. Page turns carry into the next part, with hanging passage numbers, running folios, indented block quotes, italics, bold weights, and small caps.
- **Library Shelf (`c`):** Browse all 126 built-in books + your local books. Type to filter by title or author (`dostoevsky`, `dracula`), or type a title with a part number (`dracula 12`) and press `Enter` to jump directly there.
- **Full-Text Search (`/`):** Search the open book as you type. Every word must appear; use `"a phrase"` for exact phrases or `-word` to exclude. Press `Enter` on a result to jump to the passage.
- **Study Tools:** Select a passage with `j`/`k` or a click, then highlight (`1`–`6`), clear (`0`), bookmark (`b`), add a note (`n`), or copy with citation (`y`).
- **Typography & Theme:** Adjust font size (`+`/`-` or `Ctrl` + wheel, `14–30 px`, `Ctrl+0` resets to `18 px`), open type controls (`a`), or toggle between the Library palette and your live Omarchy theme (`o`).

---

## Keyboard Shortcuts

<details>
<summary><strong>Click to expand all keyboard shortcuts</strong></summary>

| Key | Action |
| :--- | :--- |
| `Space` / `→` / `PageDown` | Next page |
| `Shift+Space` / `←` / `PageUp` | Previous page |
| `Home` / `End` | First / last page |
| `[` / `]` | Previous / next part (chapter) |
| `{` / `}` | Previous / next book |
| `f` | Toggle two-page full-screen spread |
| `c` / `g` | Open Library shelf / find a book |
| `/` | Search inside the open book |
| `j` / `k` | Select next / previous passage |
| `1`–`6` / `0` | Highlight selected passage / clear highlight |
| `b` | Toggle bookmark on selected passage |
| `n` | Add or edit note on selected passage |
| `y` | Copy passage with formatted citation |
| `+` / `-` / `Ctrl+0` | Increase / decrease / reset font size |
| `a` | Open type & palette menu |
| `o` | Toggle Omarchy theme vs. Library palette |
| `Backspace` | Go back to previous reading place |
| `Esc` | Step back one view, then close |
| `?` | Show keyboard shortcuts inside the reader |

</details>

---

## Built-in Collection

<details>
<summary><strong>126 complete public-domain & openly licensed editions included offline</strong></summary>

- **Fyodor Dostoevsky** — *Notes from Underground*, *Crime and Punishment*, *The Brothers Karamazov*, *Demons*, *The Idiot*, *Poor Folk*, *White Nights*, *The Gambler*, *The Grand Inquisitor*, *The Dream of a Ridiculous Man*
- **Leo Tolstoy** — *War and Peace*, *Anna Karenina*, *The Death of Ivan Ilyich*, *The Heavenly Christmas Tree*, *Where Love Is, God Is*, *The Young Tsar*, *A Confession*
- **Franz Kafka** — *The Metamorphosis*
- **Dante Alighieri** — *La Vita Nuova* (Rossetti), *The Divine Comedy* (Longfellow)
- **Anton Chekhov** — *The Duel*
- **Alexander Pushkin** — *The Queen of Spades*
- **Nikolai Gogol** — *Dead Souls*
- **Ivan Turgenev** — *Fathers and Sons*
- **Gothic & Classics** — Bram Stoker (*Dracula*), Mary Shelley (*Frankenstein*), Arthur Conan Doyle (*The Adventures of Sherlock Holmes*), H. G. Wells, H. P. Lovecraft, Edgar Allan Poe, Charles Dickens, Jules Verne, John Milton, William Blake, Marcus Aurelius, and more.

Complete list, source URLs, and licenses are in [data/library.json](data/library.json), [LICENSES.md](LICENSES.md), and [SOURCE-STATUS.md](SOURCE-STATUS.md).

</details>

---

## State & Removal

- **Saved state:** Reading place, recent books, highlights, notes, bookmarks, type size, palette choice, and local books live in `~/.local/state/omarchy/sero.library/`. Nothing is written until a book is opened.
- **Remove plugin:**
  ```bash
  omarchy plugin remove sero.library
  ```
  To also remove saved reading state and local book entries, delete `~/.local/state/omarchy/sero.library/`.

---

## Tests

```bash
npm test
omarchy plugin validate .
tools/test_desktop.sh   # private headless Wayland desktop; writes no live state
omarchy agent look plugin .
```

## License

MIT for the plugin code ([LICENSE](LICENSE)). Bundled texts are public domain under their original notices ([LICENSES.md](LICENSES.md)). Literata is under the SIL Open Font License 1.1.
