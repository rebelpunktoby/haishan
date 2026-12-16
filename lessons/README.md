# Lessons page

`oceanmountainlai.art/lessons/`: a quiet page for private piano lessons. The QR on the printed lesson posters opens it, and the homepage links to it once, in Contact.

It is unlisted (`noindex`), English first, 中文 one tap away (`?zh` opens it in 中文).

## Files

| File | What it is |
|---|---|
| `index.html` | The whole page: words, styles and the small script |
| `sea.webp` | The After the Wind painting without the leaf |
| `leaf.webp` | The leaf on its own, so it can move |

## Change something

**Settings.** One line in `index.html`, marked `SETTINGS`:

```html
<main data-open="yes" data-whatsapp="" data-email="Tobycantonese@gmail.com">
```

| Setting | What it does |
|---|---|
| `data-open="no"` | Shows "My hours are full right now", keeps the email |
| `data-whatsapp="5215512345678"` | Digits with country code. Adds a WhatsApp line to the label |
| `data-email` | Where lesson mail goes |

**Words.** Each text comes as a pair: `class="en"` is English, `class="zh"` is 繁中. One `<span class="l">` is one line. Write 繁中 in its own voice, not as a translation.

**Keep these, because the posters depend on them:**
- the address `/lessons/`
- the email address

## How it is built

**Layout.** It follows the poster:
- the vertical 海山創意音樂工作室 title, with its three columns appearing only in 中文;
- in English, the headline and the poem;
- "HAISHAN" on the rock (English only);
- the contact set as type on the painting, where the poster's QR sat, with a feathered glow behind it. Motion: the leaf sways on a 13s loop, and the poem line "keeps changing" opens and greens slightly on the same 13s clock, just before the leaf moves, as if the same wind passed through both. Both stop under reduced motion.

**Spacing.** It uses the golden ratio. `--H` is the headline size:
- the gap above the poem is `--H × 1.618`;
- the poem's line height is 1.618;
- the steps are 0.618 and 1.236 (headline), and 1 and 1.618 (poem).

**Motion.** It stays small:
- the leaf sways on a 13 s loop;
- the 中文 columns arrive one by one;
- with reduced motion turned on, both stay still.

**The email.** "Ask for a lesson" opens it with the subject "Private lessons" and a short prompt already started (what they play, in person or online). The text lives in the script at the bottom (`M`).

## Homepage link

The Lessons line sits in `index.html` at the site root, in Contact under "Based". It is a small fold with two links, "Write to me" and "Open the page". Opening the fold brings the Wind Field poster colours in behind Contact. Keys: `link_ls_*` and `ls_*`.

## Before pushing

Check phone sizes (320, 360, 390), tablet (820) and desktop (1440), in English and 中文, with `data-open` both yes and no. Nothing should wrap or scroll sideways, and no text should touch the leaf or the label.
