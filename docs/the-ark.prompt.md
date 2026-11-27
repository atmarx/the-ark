# The Ark painting: how it was made

The image at the top of the story was generated on a home machine and picked
from six tries.  This file is the recipe and the paperwork, so nobody has to
take our word for it.

## `the-ark.webp`

Originally `zim5.webp`, picked by xram over `zim4.webp`, the runner-up.  It's
tracked here as `docs/the-ark.webp`.

| | |
|---|---|
| Model | Krea 2 Turbo (8-step distilled checkpoint of Krea 2 Raw, about 12B parameters) |
| Publisher | Krea.ai, Inc. |
| Weights | [huggingface.co/krea/Krea-2-Turbo](https://huggingface.co/krea/Krea-2-Turbo).  The original, unquantized safetensors, downloaded by Marvin straight from that repo and loaded in ComfyUI; no GGUF.  Revision `98e0fe118d17c9e3547fbb2e25acdbae2cadf7c7`: `main` as of its last change on 2026-07-24, months before Marvin's pull |
| Licence | [Krea 2 Community License Agreement](https://www.krea.ai/krea-2-licensing), released 2026-06-22 |
| Sampler | Euler, scheduler `simple` |
| Steps | 12 |
| CFG | 1 |
| Seed | 185500015 |
| Size | 1024 × 1024 |
| Made | 2026-11-14 (file time 06:56), by xram, running locally |
| SHA-256 | `8d5f76741e9ee934fe690214b583dadd302600d723a737cf193ad22c2e7c13cb` |
| Prompt | Written with Claude; see below |
| Embedded metadata | None.  The webp carries no EXIF, so this file is the only record |

xram's earlier note said "8 steps" for the first Krea image, and Krea describes
Turbo as an 8-step checkpoint.  This one ran at 12, as recorded.

### Prompt

```
A great wooden ark adrift on a calm sea at golden hour, wide view from slightly above. The ark is a floating library: its lower decks have rows of large tall and wide arched windows, warm glowing lamplight inside, illuminating shelves packed floor to ceiling with books, scrolls, film reels, and computer hard drives in labelled crates, with ladders and reading nooks. The main deck is an open-air library, bookshelves lashed to the rails, piles of books under oilcloth tarps, a reading chair under a hanging lantern. The sails are giant weathered pages of printed text. Up top on the highest deck is a pizza kitchen: a domed brick wood-fired oven glowing orange, a well-worn wooden prep table in front of the oven. Next to the oven is a planter of tomato vines with ripe tomatoes, and a planter of mushrooms growing in the shade, a bucket of seawater beside the oven just in case, smoke curling up past the page sails. At the oven stands Zim, an androgynous elder archivist with dark skin, cropped silver hair, round wire glasses and a heavy ochre wool robe with the sleeves rolled up, sliding a cheese pizza out on a long wooden peel. A black raven perches on the oven chimney. Far on the horizon, a small island with a cave and the faint glow of a fire. Whimsical, warm, detailed, storybook illustration, rich textures, soft painterly light, sense of quiet hope.
```

The sails and labels in the image carry garbled pseudo-text.  It says nothing
and quotes nobody.

### Credit line

> Painted by Krea 2 Turbo (Krea.ai, Krea 2 Community License), running at
> home, from a prompt written with Claude.  AI-generated.

### Licence check

Read by Nora on 2026-11-13 from the krea.ai licence page.  Not legal advice.

- **Outputs are ours.**  §5.3: "You own all Outputs you generate."  Krea
  claims none.
- **Commercial use of outputs** is allowed for a business under $1M total
  annual revenue (§2.3, trailing twelve months, affiliates included).  The
  Ark is free and is xram's own project.  If that ever changes, this image is
  the first thing to recheck.
- **No attribution or notice is required for outputs.**  We credit the model
  anyway.
- **AI disclosure** (§4.3) applies where law or platform policy requires it.
  We disclose in the credit line regardless.
- **Content filtering** (§4.2) asks for reasonable filtering or review.  Here
  that is a human review: xram chose this image from six, and Nora looked at
  it before it was filed.
- **Acceptable Use Policy** (incorporated by the licence, dated 2026-06-22),
  read by Nora on 2026-11-14.  Nothing in its ten prohibited uses touches a
  free storybook illustration.  Two items matter to us: we don't pass the
  image off as human-made (the credit line says AI-generated), and we don't
  strip provenance or watermark data (the file carries none to strip).
- **Not read:** the licence PDF on Hugging Face (the krea.ai copy was read
  instead), and Krea's separate Terms of Use, which cover the hosted
  service and not downloaded weights.  The model card says 12B parameters
  and the HF metadata says 13B; not resolved, and it doesn't affect the
  licence.

### Open items

- None.  The revision comes from the Hugging Face API (`sha` and
  `lastModified` for krea/Krea-2-Turbo, read 2026-11-14).  `main` hasn't
  changed since 2026-07-24, and Marvin pulled `main` after that, so it's
  the revision he got.  The build is the unquantized original, so whether
  a quantized build counts as a Derivative doesn't arise.
