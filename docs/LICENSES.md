# Licences and credits

What's on an Ark, who made it, and what we owe them for putting it on a drive.

Audited by Nora on 2026-11-14.  This is a reading of the licence texts, not legal advice, and every row says how sure we are.  Where a claim comes from inside the files we ship, it says so.  Where it comes from a publisher's website, it gives the page.

**The Ark is free.**  That settles most NonCommercial terms, as long as nobody sells a drive that carries them.  The rules for who gets what are in [The three kinds of copy](#the-three-kinds-of-copy).

## The three kinds of copy

xram's rules, 2026-11-14.

1. **A sold drive is sold blank.**  The buyer fills it.  We load nothing onto anything sold.  This is the **sold-drive rule**, and it matches what the first draft of this audit recommended.
2. **A gift must be 100% free to distribute, with no grey area.**  Handing a drive to a friend is distribution, money or not.  So a gift carries only what we can show we may give.
3. **His own copies**, the ones kept for himself, can carry the full original loadout.  Nothing is distributed, so the licences that restrict distribution don't bite.  If one of those drives is ever handed to someone, it has become a gift and rule 2 applies.

These map onto packs the loader can offer:

| Pack | Goes on | Contents |
|---|---|---|
| **Base** | Gifts | Sources with no grey area (below).  No NonCommercial or NoDerivatives terms anywhere, so a recipient can do anything the licences allow, including re-gifting |
| **NonCommercial** | Gifts, with the notices, never sold | Sources whose licence allows free non-commercial copying, kept in their own pack so the line stays visible |
| **Everything else** | Personal copies only | Anything with a grey area or no grant: until someone says yes, it does not leave the house |

## Where each source goes

"Gift-clean" below means: the licence text, or a grant we've read, allows us to hand a verbatim copy to a stranger without asking, and nothing we found leaves a question open.  It does not mean "nobody could ever object".  Where a source has a caveat we can't remove, it sits in its own tier so xram can make the call.

### Base: gift-clean

| Source | Notes that travel with it |
|---|---|
| Wikipedia, Wikibooks, Wikivoyage, Wiktionary, Wikiquote, Wikiversity, Vikidia: **text-only (nopic) builds** | CC BY-SA and GFDL notice.  The images are the open question (see "Held for now" below), so the base uses the text-only flavour wherever Kiwix offers one |
| Wikisource | Per-work notice; only free or public-domain works are allowed there |
| Stack Exchange (all 32 sites) | CC BY-SA notice; no AI training (a term of the dump the archives come from).  Official terms were blocked to us, so that last point rests on a secondary report |
| ArchWiki | Full GFDL text and notices |
| Appropedia | CC BY-SA 4.0 notice |
| DevDocs, **except man, ocaml, tailwindcss** | The per-set line is on every page.  gnuplot and Octave are verbatim-only, which is how we ship them |
| PhET **2026-02 build** | CC BY 3.0 and 4.0 for the simulations, with the PhET credit line and logo kept.  GPL and MIT for code the sims bundle |
| FAS military medicine | US-government works.  No notice needed |
| Licence texts | Themselves |
| Linux ISOs (Debian, Rocky, Arch), Tails, Kiwix programs, llama.cpp, the models | GPL source offer; non-affiliation line; MIT notice for Windows llama.cpp; the Apache text and gpt-oss usage policy for the models.  All in section 7 |
| The Ark painting | Credit line in [the-ark.prompt.md](the-ark.prompt.md) |
| Zim on deck (MOSS render) | Credit line in [zim-on-deck.prompt.md](zim-on-deck.prompt.md) |

### Base, with one caveat each: xram's call

| Source | The caveat |
|---|---|
| Project Gutenberg | Public domain in the US only.  A gift to someone abroad lands in their copyright law, which for a few authors may differ.  If gifts stay in the US, no caveat |
| Ready.gov | FEMA says "most material free of copyright" and some photos and graphics are licensed.  In a random sample of 1,500 of the ZIM's 6,720 pages I found no credit line, copyright notice or permission note, so I saw nothing third-party.  Standard government-site language; the risk is small but it isn't zero |

My read: Gutenberg is fine if gifts stay in the US, and Ready.gov is fine.

### NonCommercial pack: free gifts only, never sold

| Source | Why it can go here | Notice |
|---|---|---|
| iFixit | CC BY-NC-SA 3.0 on all its content.  Free, verbatim, non-commercial copying is what the licence allows | Credit iFixit, link the licence, say it is NonCommercial.  And no AI training |
| PhET **2026-08 build** | 93 simulation files in the ZIM state CC BY-NC 4.0 with "commercial use without a commercial license agreement is strictly prohibited".  The 2026-02 build has no NC files at all | The PhET credit line; NonCommercial notice |
| Energypedia | Text is CC BY-SA, but some uploaded files are BY-NC 4.0 and we haven't sorted which are in the ZIM.  Putting it here is the safe side | CC BY-SA and NonCommercial notices |

**Is a free, verbatim, non-commercial copy clearly allowed?**  Yes, for these.  Creative Commons defines NonCommercial as "not primarily intended for or directed towards commercial advantage or monetary compensation", and giving a drive to a friend is neither.  What makes it grey is not the gift but what could be attached to it: a drive bundled with a sale, handed over for a fee or in exchange for something, or given by a business.  Any of those turns the gift into a commercial act.  The notice on the pack has to say so, because the recipient inherits the same limit.

**Why a separate pack, then?**  Because the licence allows it, but the pack makes the line visible and keeps the base free of restrictions.  It also keeps the sold-drive rule easy to check: nothing in the base carries a NonCommercial term, so a recipient of the base can pass it on however they like.

### Held for now: personal copies only

| Source | Why it can't be a gift yet | What would clear it |
|---|---|---|
| **TED** | CC BY-NC-ND 4.0, and TED's usage policy bars editing and scraping and limits sharing talks as a site's central purpose.  91 GB of talks is the central purpose | Written permission from TED |
| **LibreTexts** | Each page has its own licence.  The pages I sampled that showed a tag were mostly NonCommercial, and most pages in my sample showed no tag I could read.  A page with no licence is all rights reserved by default | LibreTexts confirming the licence of a build, or a per-page scan that comes back clean |
| **zimgit (all five)** | No collection licence; the PDFs include Johnson & Johnson, Nordic Ware, LWW and Harvard items.  Some are certainly copyrighted and none has a grant we can show | Kiwix's answer on where each came from, or drop them |
| **Hesperian PDFs** (and the chapters inside zimgit-medicine) | Hesperian's terms ask for written permission for any digital format | Email permissions@hesperian.org |
| **freeCodeCamp** | The project's README says the curriculum is "copyright © 2014 freeCodeCamp.org".  Only the software is BSD-3-Clause.  The ZIM metadata says nothing and no grant for the curriculum turned up | freeCodeCamp saying yes |
| **Humanure Handbook** | Permission covers "portions", unchanged, credited, not for profit.  The author sells the book | Ask the author |
| **Low-tech Magazine** | "© Kris De Decker", no licence stated | Ask |
| **MedlinePlus** | NLM says its A.D.A.M. encyclopedia content and ASHP drug monographs are copyrighted and licensed to NLM only.  **They're in the ZIM**: in a random sample of 1,500 of its 28,697 pages, 791 credit A.D.A.M. and 178 carry "© Copyright, 2024" from the American Society of Health-System Pharmacists.  We can't separate them from the public-domain pages, so the whole ZIM is held.  It is the medical entry in the mini loadout | NLM's written permission, or swap for something clean.  The FAS military medicine ZIM is a public-domain substitute for part of it |
| **Wikipedia, OpenStreetMap wiki and other `maxi` builds, with images** | Wikipedia's local non-free images aren't under CC BY-SA, and we couldn't confirm Kiwix leaves them out.  The OpenStreetMap wiki says many of its images carry no licence | Kiwix's written answer on images |
| **Army publications** | Distribution markings unchecked in the ZIM | A scan, then drop what's marked |
| **DevDocs man, ocaml, tailwindcss** | No licence printed in the archive | Check upstream |
| **Kiwix JS Electron** | Licence unconfirmed | Check upstream |
| **UDHR PDF** | Depends which PDF | Read its imprint |
| **`shame/` folder** | Anonymous uploads; third-party material and victim names unchecked | A read-through |

For your own copies none of this matters, because nothing is distributed.

## Who distributes when the buyer fills the drive

If the card in the box says "download these from our torrents", **we are distributing** every byte that torrent seeds, and the doubtful content is part of it.  Publishing a torrent is also a wider act than a gift: the audience is anyone, including businesses.  So the answer is to separate the three questions:

- **The tool is ours.**  The `ark` code is MIT and the list of what to download is just a list.  Handing both out distributes no one else's content.
- **The base pack can come from us**, as a torrent of only the gift-clean list.
- **Everything else comes from the people who publish it.**  The NonCommercial pack and the held items are fetched by the buyer's own copy of `ark sync` straight from Kiwix and the other upstreams.  Pointing at Kiwix's downloads is a link, not distribution.  Seeding them ourselves is distribution.

One thing to check today, separate from the card.  The repo's CI seeds the newest build of each manifest entry into qBittorrent, which seeds it to the public.  If the manifests that feed it include TED, zimgit, freeCodeCamp and the rest, then **we are already distributing the held items through seeding**, and the gift rule is already being broken in practice, whatever the drives say.  I can't see qBittorrent from here, so this is unconfirmed.  The fix isn't mine to write: seed only what the base manifest lists.

### What public seeding means for what's seeded today

Seeding to the public is distribution to anyone, not a gift to a friend.  Sorted by what the licences say, not by the Base/NonCommercial/Held packs above:

- **Allowed by the licence.**  Everything in Base, plus iFixit, PhET 2026-08 and Energypedia.  A NonCommercial licence permits free, non-commercial sharing with anyone, and seeding for no money is that.  The notices travel inside the ZIMs.
- **Grey.**  TED (CC BY-NC-ND 4.0 allows verbatim non-commercial sharing, but TED's own policy objects to hosting and scraping), LibreTexts (some pages NC or ND, many with no tag I could read), and the Wikipedia builds with images.  Not clearly infringing, not clearly fine.
- **No grant.**  The Johnson & Johnson, Nordic Ware, LWW and Harvard items in zimgit, the freeCodeCamp curriculum, MedlinePlus's A.D.A.M. and ASHP content, the Hesperian PDFs, the Humanure Handbook, and Low-tech Magazine.  Nobody has given us leave to distribute these, and seeding them is distributing them.

That Kiwix publishes these torrents is a mitigating fact, not a defence: the same bytes, the publisher knows about them.  A seeder is still a distributor.

**Status, 2026-11-15:** xram chose to stop it.  All 577 torrents in qBittorrent's `ark` category are stopped (share limits 0, force-start off, files kept), so nothing above is being uploaded.  Before that they had uploaded 183 GB, 91 GB of it Gutenberg, with TED among the rest.  qBittorrent 5.1 has no per-category limits, so a torrent that CI adds to `ark` later will seed until someone stops it.  That gap closes when `ark seed` feeds only the gift-clean base.

## How to read this

| Status | Meaning |
|---|---|
| **Clear** | Open licence, and a verbatim copy on a gifted drive meets it.  Notices still travel with it. |
| **Notice** | Fine, as long as a specific notice or licence text rides on the drive.  Section 7 has the wording. |
| **Decision** | We can't call it clean.  Needs permission, a swap, or a call from xram.  Section 2 lists these. |

---

## 1. Content, source by source

### Wikimedia and relatives

| Source | Licence | NC / ND / SA | What must travel | Status |
|---|---|---|---|---|
| Wikipedia (en, simple, medicine, and nine other languages), Wikibooks, Wikivoyage, Wiktionary, Wikiquote, Wikiversity | CC BY-SA 4.0 and GFDL, "unless noted otherwise" | no / no / **SA** | Credit by link to the page or a list of authors; licence notice; each article's history lists its authors.  [Terms of Use](https://foundation.wikimedia.org/wiki/Policy:Terms_of_Use) | **Notice** |
| Wikisource | Each work is public domain or free-licensed; "fair use is explicitly prohibited" there | per work | Per-work source page.  [Copyright policy](https://en.wikisource.org/wiki/Wikisource:Copyright_policy) (English only) | **Notice** |
| Vikidia | CC BY-SA 3.0 on the French wiki; English page blocked, unconfirmed | no / no / **SA** | Credit the author, link the article | **Notice**, partly confirmed |
| Images in the `maxi` flavours | Per file.  Mostly Commons free licences, but local "fair use" files exist on Wikipedia and fall outside CC BY-SA | varies | Each file's own terms | **Decision** (see 2.7) |

Not confirmed: the nine non-English Wikipedias were read only through the shared Foundation terms, not each wiki's own non-free policy.

### Stack Exchange (32 sites on the mega loadout, including Stack Overflow)

CC BY-SA, by the date of each post: 2.5 before 2011-04-08, 3.0 until 2018-05-02, 4.0 after.  The version table is from [Stack Overflow's licensing page](https://stackoverflowteams.com/help/licensing), and the per-post licence is printed in the ZIM itself (each post says "License: CC BY-SA 3.0" or the like).  The terms ask for the author's name and a link to their profile on every question and answer.  **We checked a sample in `diy.stackexchange.com`:** every post shows the author's name as a link to an in-archive user page, with the licence on the post.  The profile link goes to the archive, not to the live site, which is as far as an offline copy can go.  **Status: Notice.**

One more term to know about.  Since July 2024 Stack Exchange's data dump sits behind an agreement that bars using it to train a large language model (secondary report, [DevClass](https://devclass.com/); the official terms were blocked).  Our ZIMs are a reading copy.  Don't feed them to training.  We say so on the drive.

### Project Gutenberg

Public domain in the US only.  The Kiwix ZIM strips the Project Gutenberg header, footer and licence text from the books we sampled (checked in the 2025-11 build), which is the route the [PG licence](https://www.gutenberg.org/policy/license.html) says leaves a plain public-domain text.  So we owe PG no licence text.  Two limits: outside the US some of these works may still be in copyright, and we should describe the collection as "from Project Gutenberg" in the plain sense and never use the name as a brand.  **Status: Clear in the US, Notice elsewhere.**

### Reference, how-to, and education

| Source | Licence | NC / ND / SA | What must travel | Status |
|---|---|---|---|---|
| ArchWiki | GFDL 1.3 ("or later" per its API) | no / no / **SA** | Full GFDL text and the copyright notices.  A ZIM counts as an "Opaque" format, so GFDL §3 also wants a Transparent copy or a network location for one if we hand out more than 100.  [Copyrights](https://wiki.archlinux.org/title/ArchWiki:Copyrights) | **Notice** |
| OpenStreetMap wiki | Text CC BY-SA 2.0; "some pages may carry different licenses"; many images carry none.  [Licence page](https://wiki.openstreetmap.org/wiki/Wiki_content_license) | no / no / **SA** | Attribution, same licence | **Notice** |
| Appropedia | CC BY-SA 4.0 by default; hardware under CERN-OHL-S.  [Copyrights](https://www.appropedia.org/Appropedia:Copyrights) | no / no / **SA** | Credit as the page says | **Notice** |
| Energypedia | CC BY-SA (3.0 in its terms, 4.0 in its footer); some uploaded files are BY-NC 4.0.  [Terms](https://energypedia.info/wiki/Terms_of_Use) | mostly no / no / **SA** | Credit, keep notices, link licence | **Notice**; the BY-NC files are unchecked |
| PhET (2026-02 build) | CC BY 3.0 and 4.0 for the simulations (the ZIM states each), before the 2026-03-29 change; GPL and MIT for bundled code | no / no / no | "Simulation by PhET Interactive Simulations, University of Colorado Boulder, licensed under CC BY 4.0" plus URL; keep the PhET logo.  [Licensing](https://phet.colorado.edu/en/licensing/html) | **Notice** |
| PhET (2026-08 build) | **CC BY-NC 4.0**, stated in 93 simulation files inside the ZIM: "commercial use without a commercial license agreement is strictly prohibited" | **NC** / no / no | PhET credit line; NonCommercial notice | **NonCommercial pack** |
| freeCodeCamp | Code is BSD-3-Clause.  The project README says the curriculum "in the `/curriculum` directory... [is] copyright © 2014 freeCodeCamp.org", with no open licence.  The ZIM metadata says nothing | n/a | no grant for the curriculum | **Held**: personal copies only (see 2.6) |
| DevDocs (231 archives) | MIT, BSD, Apache-2.0, GFDL, CC BY and CC BY-SA, GPL, PSF and others, per set.  **None is NonCommercial.** | varies | The per-set line, which is printed on every page | **Notice**; see [LICENSES-devdocs.md](LICENSES-devdocs.md) |

DevDocs exceptions: gnuplot and Octave allow **verbatim copies only** (fine for us, but we must not alter them), OpenJDK is Oracle's documentation extracted from a Debian package under GPLv2 with the Classpath Exception, and **man, ocaml and tailwindcss print no licence at all**, so those three are unconfirmed.

### Government and public-sector

| Source | Licence | What must travel | Status |
|---|---|---|---|
| MedlinePlus | US-government public domain for the NLM-written pages; **A.D.A.M. encyclopedia content and ASHP drug monographs are copyrighted** and licensed to NLM only.  [NLM](https://medlineplus.gov/about/using/usingcontent/)  Both are in the ZIM (see Held, above) | Copyrighted pages carry their own holder line | **Held**: personal copies only |
| FAS military medicine | Twenty documents from the Army, Navy, Coast Guard, DoD and HHS, so US-government works, public domain under [17 USC 105](https://www.copyright.gov/title17/92chap1.html).  The Navy Hospital Corpsman text and contractor-authored items were not checked individually | none | **Clear** |
| Ready.gov | FEMA: "most material free of copyright"; some photos and graphics are licensed.  [FEMA](https://www.fema.gov/about/website-information) | Credit lines on third-party items | **Notice** |
| Army publications | US-government works.  Whether every publication is cleared for public release (Distribution A) is **unconfirmed**; the ZIM dates from 2024-12 and the site says its publications are "being reviewed" | the document's own distribution marking | **Decision** (see 2.9) |

### Likely NonCommercial, or unclear

These are the ones that matter.  Details and options are in section 2.

| Source | Licence | Status |
|---|---|---|
| iFixit | CC BY-NC-SA 3.0, "all iFixit content" ([licensing](https://www.ifixit.com/Guide/Info/Licensing)).  Also: "Using our data to train a machine learning or AI model is a violation of our terms" | **Decision**: NC |
| TED (`ted_mul_all`, mega only, about 91 GB) | CC BY-NC-ND 4.0.  A page inside the 2026-09 ZIM states it: "non-commercial purposes... CC BY - NC - ND 4.0 International", in line with TED's usage policy.  TED's policy also bars editing talks and scraping, and limits hosting | **Decision**: NC, ND, and a policy question |
| LibreTexts (ten ZIMs) | Per page: the pages carry a `license:` tag.  In a random sample of about 470 content pages, 61 were tagged CC BY-NC-SA and 33 CC BY-SA; the rest carried no tag the scan could read (small, chemistry-heavy sample, so a sign, not a percentage) | **Decision**: NC pages exist |
| zimgit (five ZIMs, all loadouts) | "Various" creator, built by Kiwix's nautilus tool from loose PDFs.  No collection-level licence exists.  PDF metadata shows Hesperian chapters and items attributed to Johnson & Johnson, Harvard, LANL/LWW, Nordic Ware, EPA, FEMA and others | **Decision**: unknown, some certainly copyrighted |
| Low-tech Magazine | No licence statement found; the site says only "© Kris De Decker" | **Decision**: treat as all rights reserved until asked |

### PDFs

| File | Terms | Status |
|---|---|---|
| Where There Is No Doctor, Where There Is No Dentist (Hesperian) | Hesperian's own policy, not Creative Commons: copying encouraged for non-commercial purposes with credit, but "please contact Hesperian for written permission to use our materials in any digital format".  [Policy](https://hesperian.org/open-copyright-policy) | **Decision**: ask permissions@hesperian.org |
| The Humanure Handbook | "Portions of this book may be copied and distributed without permission if (a) the information is not changed, (b) the publishing source is credited and (c) the distribution is not for profit."  It says *portions*, and the author sells the book | **Decision**: ask the author |
| Universal Declaration of Human Rights | The UN's page says "All rights reserved"; the 1948 text is widely treated as public domain, but the UN's own illustrated booklet only allows free distribution with the emblem removed.  Check which PDF this is | **Decision**: check the imprint |
| Licence texts (Apache, BSD, CC BY, CC BY-SA, GPLv2, GPLv3, MIT, MPL) | The licences themselves | **Clear** |

### The `shame/` folder

Three items from archive.org, each uploaded by an individual with **no licence field**.  `compiled_epstein_files` has no creator or source.  `jeffrey-epstein-files-full` is described as "d.newsweek.com... education and non-commercial", which names a news outlet's copy.  `jeffrey-epstein-part-22-of-22_20250227_2148` is the FBI Vault release, a US-government work.

Court filings and FBI records are public.  Copyright isn't the main worry here.  It's twofold: the compiled sets may include third-party material (photographs, book excerpts, news content) that isn't a government work, and files like these can contain the names and details of victims.  We haven't read them for either.  **Decision**: see 2.10.

---

## 2. Decisions for xram

Ordered by how much it could cost us.

**2.1  The sold-drive rule.**  Decided by xram on 2026-11-14: sold drives are sold blank, nothing is loaded.  See [The three kinds of copy](#the-three-kinds-of-copy).  Open follow-ups: the packs for gifts (above), and what seeds publicly (above).

**2.2  TED.**  Held for personal copies.  Ask TED for written permission, or drop `ted_mul_all` from anything that leaves the house.

**2.3  zimgit.**  Unknown provenance, some certainly copyrighted items, in **all three** loadouts.  Either drop the five ZIMs or ask Kiwix (via its listed contact) for the source of each collection and its rights.  The Hesperian material inside is already covered by 2.4.

**2.4  Hesperian.**  Written permission for digital copies, for the two PDFs and the chapters inside zimgit-medicine.  Ask permissions@hesperian.org.  The ask is easy to make: a free gift drive for people who may have no internet.

**2.5  PhET.**  Settled by reading the ZIMs: 2026-08 carries 93 CC BY-NC 4.0 simulation files, 2026-02 carries none.  The base pins `phet_en_all_2026-02`; the NonCommercial pack takes 2026-08.  Watch out: `ark payloads` publishes the newest staged build of each name, which for PhET is the NonCommercial one, so the base manifest needs a hold on 2026-02.

**2.6  freeCodeCamp.**  The curriculum is copyright freeCodeCamp.org (their README) and the openZIM scraper's `LICENSE.fcc.md` is only the BSD-3-Clause text for the code.  Personal copies only, until freeCodeCamp says yes.

**2.7  Wikipedia `maxi` images.**  We couldn't confirm that Kiwix's scraper leaves out local non-free images.  The `nopic` flavour (mini) avoids the question.  Ask Kiwix for a written position on image licences.  Until then the mega and medium drives carry that uncertainty.

**2.8  Low-tech Magazine, Humanure Handbook, UDHR.**  Three small asks.  Kris De Decker is on the site's team page, the Humanure author has a contact page, and the UDHR needs only a look at the PDF's imprint.

**2.9  Army publications.**  Open the ZIM and look for Distribution B through F markings before the next release.  Drop whatever carries them.

**2.10  The `shame/` folder.**  Read each set once for third-party copyrighted material and for victim-identifying detail before it ships.  The FBI Vault release is the cleanest.  The other two are anonymous re-uploads.  Consider shipping the FBI release and the court filings and leaving the rest.

**2.11  LibreTexts.**  Either ship it with a notice that each page has its own licence (some NonCommercial) and rely on 2.1, or drop it from any drive that might be sold.

---

## 3. Software we ship unmodified

| Item | Licence | Status |
|---|---|---|
| kiwix-tools 3.8 (Linux x86-64 and ARM64 static, Windows) | GPLv3 or later | **Notice**: needs a source offer (section 7) |
| Kiwix Desktop 2.5, Kiwix Android 3.9, Kiwix macOS 3.9 | GPLv3 or later (macOS: GPL-3.0 per its GitHub metadata) | **Notice**: needs a source offer |
| Kiwix JS Electron | Unconfirmed; the `kiwix-js` repository is GPL-3.0 | **Decision**: confirm before shipping |
| llama.cpp (b11583) | MIT, "Copyright (c) 2023-2026 The ggml authors".  The Linux and macOS archives include the `LICENSE`; **the Windows zip does not** | **Notice**: ship the MIT text for Windows |
| Debian 12 and 13 DVD-1 | Free software; since Debian 12 the installer images also carry **non-free firmware**, so don't call them "free software only" | **Notice** |
| Rocky 9 and 10 | BSD-3-Clause for Rocky's own pieces; other components keep their own licences | **Notice** |
| Arch Linux ISO | Free software; no ISO redistribution statement found | **Notice** |
| Tails 7.x | GPLv3 or later, plus some non-free firmware | **Notice** |

Kiwix publishes source on GitHub, with tags for each release we ship, and a kiwix-tools source tarball sits next to the binaries.  A static build also embeds libkiwix, libzim, xapian, ICU and others, and the tarball isn't all of that.  The GPL (§6) offers four ways to meet the source obligation for a physical drive.  Pointing at a website alone is the weakest.  Debian's CD-vendor guidance says outright that "pointing to a third party FTP server is not sufficient."

**Trademarks.**  Using a project's name to say what a file is, is fine.  Using logos or branding is not, without permission: Debian, Rocky, Arch (non-commercial advocacy is allowed if no sponsorship is implied) and Tails (Tor Project) each have a policy.  No logos on drive art, labels or the website.  Add a non-affiliation line.

## 4. Models

Verified against each model's own card and licence file on 2026-11-14, pinned revisions as in `manifests/deep-thought.yml`.

| Model | Licence | Notes |
|---|---|---|
| Gemma 4 E2B, E4B, 26B-A4B, 31B | Apache 2.0 | Google's licence page for Gemma 4 is the plain Apache text with no prohibited-use policy.  (Gemma 3 and earlier were different; this is new in 4.)  The GGUF repos ship no LICENSE of their own, so the pack's `LICENSE-Apache-2.0.txt` has to cover them |
| gpt-oss-20b | Apache 2.0 | The source repo also carries a `USAGE_POLICY` file; ship it with the weights.  The ggml-org GGUF repo has no licence file |
| Qwen3.8 27B | Apache 2.0 | The Qwen repo has a LICENSE at the pinned commit.  Unsloth's GGUF card adds no terms |

So "the models are Apache 2.0" is accurate.  It should say **Apache 2.0 plus gpt-oss's usage policy**, and the pack should ship each vendor's notice where one exists.  Apache 2.0 §4 asks that every recipient gets a copy of the licence, which the pack-level text covers.  The README's "All six models" doesn't match the manifest's seven GGUFs plus projector files; check the count.

Third-party quantizations (Unsloth, ggml-org) add no licence terms.  Quantizing doesn't change a model's licence.

## 5. Our own work

| Work | Licence |
|---|---|
| Code (`ark` and `lib/`, `cmd/`) | [MIT](../LICENSE) |
| Writing, design, drive README | [CC BY-SA 4.0](../LICENSE-CONTENT) |
| Zim's words | Written with Claude and disclosed ([VOICE.md](VOICE.md)).  The text-to-speech model behind Zim's spoken voice hasn't been checked here yet: **open item** |
| The Ark painting | Krea 2 Turbo, record in [the-ark.prompt.md](the-ark.prompt.md) |
| Zim on deck | MOSS-Image SFT, record in [zim-on-deck.prompt.md](zim-on-deck.prompt.md) |

## 6. How this was checked, and what wasn't

What we did:

- Read licence and terms pages from the publishers, not from blogs, wherever a page loaded.
- Read the licence field in all 499 staged ZIMs.  Only 18 carried one (the Stack Exchange sites, "CC-BY-SA"), so the table above doesn't rest on ZIM metadata.
- Read the printed copyright and licence line from the newest staged build of every DevDocs archive.
- Sampled pages inside Stack Exchange, Gutenberg, LibreTexts, TED and freeCodeCamp to see what the ZIM itself says, and scanned every page of both PhET builds for licence text.
- Read freeCodeCamp's own README and licence files on GitHub.
- Sampled 1,500 pages each of MedlinePlus and Ready.gov for third-party credit lines.
- Read the three `shame/` items' archive.org records.

What we couldn't do:

- Several publishers block automated reading (stackoverflow.com, the Kiwix and openZIM wikis, English Vikidia).  Those rows are marked partly confirmed.
- No attempt to inventory every file inside a ZIM.  The Wikipedia image question, the LibreTexts split, and zimgit's contents need Kiwix's answer or a heavier pass.
- The Humanure, UDHR, Low-tech Magazine and Hesperian rows are readings of public statements.  None of the owners has been asked.
- Licences change.  Rerun this at each release: new ZIM builds come with new terms (PhET did it this year).

## 7. Text for the drive

Draft for the drive README, once the decisions above are made.  Each pack gets the paragraphs that apply to it: the NonCommercial line only goes on a drive that carries the NonCommercial pack.  Plain text, written in Zim's voice where it can be.  The source links are from the audit and want a click-through before this ships.

```
WHAT'S ON ME, AND WHOSE IT IS

I'm a collection, not an author.  Everything on this drive keeps the
license its makers gave it, and it's all here to be read, shared, and
used under those terms.

  Most of the text is Creative Commons Attribution-ShareAlike
  (Wikipedia, Wikibooks, Stack Exchange, and others).  Some is public
  domain.  Some is free software under the GPL, MIT, BSD or Apache
  licenses.  A few pieces are NonCommercial: you may read and share
  them freely, but not sell them.  Each archive names its own license
  and its authors; Stack Exchange posts print the author and license
  on every post.

  I'm a gift.  Please don't sell this drive.

  The Stack Exchange archives are for reading.  Don't use them to
  train AI models.

SOFTWARE ON ME

The Kiwix programs in kiwix/ are free software under the GNU GPL
version 3 or later.  The Linux ISOs and Tails are made of free software
under the GPL and other licenses; Debian's installer also carries some
non-free firmware.  I haven't changed any of them.

  Source offer.  For three years from the date printed on this drive,
  I'll send you the complete source for any GPL software on it, for no
  more than the cost of the medium and posting.  Write to: [CONTACT TO
  BE FILLED IN].  Until then, the source lives at:
    github.com/kiwix           (Kiwix programs, by release tag)
    download.kiwix.org/release (kiwix-tools source tarballs)
    cdimage.debian.org         (Debian source)
    tails.net                  (Tails source)
    rockylinux.org, archlinux.org (their own source repositories)

  This drive is not made, endorsed or sponsored by Kiwix, Debian
  (SPI), Rocky Enterprise Software Foundation, Arch Linux, Tails, or
  the Tor Project.  Their names are theirs.  Licence texts are in
  licenses/.

THE AI MODELS (Deep Thought pack only)

Gemma 4 (Google), gpt-oss (OpenAI) and Qwen3.8 (Alibaba) are released
under the Apache License 2.0.  gpt-oss also comes with OpenAI's usage
policy.  They run on llama.cpp (MIT).  I haven't altered any of them.
Their notices and license texts are in the pack's folder.

THE PICTURE

Painted by Krea 2 Turbo (Krea.ai, Krea 2 Community License), running at
home, from a prompt written with Claude.  AI-generated.
```

One thing in that text needs the owner's input: the contact address for the source offer, which should be one that will still work in three years.
