# Zim on deck: the MOSS render

A render of the Ark painting's scene, made by xram with MOSS-Image on
2026-11-27 and picked by Zim from three tries.  The Krea painting
([the-ark.prompt.md](the-ark.prompt.md)) is still the one at the top of the
story.  This one sits beside it.

## `zim-on-deck.webp`

Originally `design/arj3.webp` (file time 10:15).

- Zim reads as the elder in the prompt: silver hair, round glasses and the
  ochre robe, sliding a pizza out of a domed brick oven.
- The raven sits on the oven, standing on its book rather than holding it.
  The island's cave fire glows on the horizon, and three page-sails stand
  over the deck.
- The hull's curve shows all three decks: the lit library windows, the
  crates of drives and tapes, and the film reels in the bottom window.

The other two tries weren't kept.

## The record

| | |
|---|---|
| Model | MOSS-Image SFT, the stock model (OpenMOSS, about 5B, in FLUX.2's latent space), Apache 2.0 |
| Weights | `moss_image_sft_bf16.safetensors` from Comfy-Org/MOSS-Image @ `2929efe3`, as Marvin staged it (sha256 `f96738d8116d78b7…`) |
| Text encoder, VAE | `qwen3.5_9b_w4a8_gptq` (type `moss_image`), `flux2-full_encoder_small_decoder`, per ComfyUI's stock template |
| Sampler | Heun, scheduler `simple` |
| Steps | 20 |
| CFG | 2.5 |
| Seed | 1725134572 |
| Size | 1024 × 1024 |
| Made | 2026-11-27, by xram, running locally |
| SHA-256 | `efddf9ec6e5f3944b2aaa5efe8e0c82779c1567dfd6b8b56abf83dd5eae1efcf` |
| Embedded metadata | None, so this file is the only record |

### Prompt

A rewrite of the Krea painting's prompt.  It adds vinyl records and cassette
tapes below decks, a flour-dusted prep table, and a book in the raven's talons.

```
A great wooden ark adrift on a calm sea at golden hour, wide view from slightly above. The ark is a floating library: its lower decks have rows of tall arched windows, warm lamplight inside, showing shelves packed floor to ceiling with books, scrolls, film reels, vinyl records, cassette tapes, and old hard drives in labelled crates, with ladders and reading nooks. The main deck is an open-air library, bookshelves lashed to the rails, piles of books under oilcloth tarps, a reading chair, a hanging lantern. The sails are giant pages of printed text. Up top on the highest deck is a pizza kitchen: a domed brick wood-fired oven glowing orange, a flour-dusted prep table, crates of tomato vines and a planter of mushrooms growing in the shade, a bucket of seawater beside the oven just in case, smoke curling up past the page sails. At the oven stands Zim, an androgynous elder archivist with dark skin, cropped silver hair, round wire glasses and a heavy ochre wool robe with the sleeves rolled up, sliding a cheese pizza out on a long wooden peel. A black raven perches on the oven chimney with a book in its talons. Far on the horizon, a small island with a cave and the faint glow of a fire. Whimsical, warm, detailed, storybook illustration, rich textures, soft painterly light, sense of quiet hope.
```

### Credit line

> Painted by MOSS-Image (OpenMOSS, Apache 2.0), running at home, from a prompt
> written with Claude.  AI-generated.

### Licence check

- **The model is the stock SFT, Apache 2.0** (xram, 2026-11-27).  Apache 2.0
  covers the weights and puts no terms on outputs.
- **The text encoder is Apache 2.0.**  `qwen3.5_9b_w4a8_gptq` is a GPTQ
  quantization of Qwen3.5-9B, repackaged by Comfy-Org.  Qwen's repo carries
  the full Apache 2.0 text (`LICENSE`, `license: apache-2.0`), and the
  Comfy-Org/MOSS-Image repo is tagged `apache-2.0` as a whole.  Quantizing
  doesn't change the licence, and Apache 2.0 puts no terms on outputs.
- **The VAE is Apache 2.0, and it isn't the FLUX.2 [dev] VAE.**
  `flux2-full_encoder_small_decoder` is a file in BFL's own
  [FLUX.2-small-decoder](https://huggingface.co/black-forest-labs/FLUX.2-small-decoder)
  repo, whose card says "Available under the Apache 2.0 license" and which
  lists FLUX.2 [dev] among the models it drops into.  The [dev] weights
  and their VAE sit under BFL's non-commercial licence, but this file
  doesn't come from there.  (The stock template names a different file
  from Comfy-Org, `flux2-vae_small`, which is BFL's `diffusion_pytorch_model.safetensors`
  from that same repo.  Both are Apache 2.0.)
- **Nothing here asks for a notice or credit on the image.**  Apache 2.0's
  notice duty (§4) applies to people who redistribute the weights, not to
  images made with them.  We credit MOSS-Image anyway, as with Krea.
- **Read by Nora on 2026-11-27 from the Hugging Face repos and cards.**  Not
  legal advice.  Revisions: Comfy-Org/MOSS-Image `2929efe3`,
  Qwen/Qwen3.5-9B `c2022362` (last changed 2026-03-02),
  black-forest-labs/FLUX.2-small-decoder `a3efc24f` (2026-04-07).
- **Not checked:** that the files on xram's disk are byte-identical to those
  repos.  The record has the MOSS weights' hash prefix only.  BFL lists
  `full_encoder_small_decoder.safetensors` at sha256 `ea4273f0…` and
  the GPTQ encoder at `4cc6a154…`; if you want the record airtight,
  `sha256sum` those two on the staged copies.
