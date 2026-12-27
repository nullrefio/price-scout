# Shelf tag layouts

What the reader rules (`Features/Extraction/Utilities/TagRules.cs`) assume about shop tags. Each layout comes from one or two sample
images read on 2026-12-15/16. **None has been run through the real model**: the images were not on the development PC. The test
fixtures in `TagRulesTests.cs` and `ShelfCaptureServiceTests.cs` say what the rules do with a transcription, not that a model
transcribes a tag this way.

## Walmart (2 tags: printed towel tag, electronic bath mat tag)

- Seen: name, price, unit price ("$6.96 EACH", "PER EACH"), size "1.0EA" / "ONESZ", an item number (9 digits), department codes, a
  label date, "SRP", "Cap", "Fac", a barcode.
- A 10 or 11 digit printed number looks like a UPC-A without its check digit: `01871362830` -> `018713628305`,
  `68113115039` -> `681131150392`. **Guess.** It is kept as a candidate only: it becomes the verified code when the catalog
  already has that product, or the person taps "Use this code", or a scan matches or replaces it.
- **Not known:** what the tag's barcode encodes, whether the item number is a store code, whether other tag types look like this.
- **Site check (2026-12-17):** Walmart product pages carry `product.upc`, and `/search?q=<item id>` finds the product, but searching any UPC or in-store barcode returned 0 results; the electronic tag's shop EAN and `UPC 4840` cannot be bridged on the website.

## Target (1 tag, "as advertised")

- Seen: "as advertised", "Prices Valid 3/9-3/13" with no year, "Quantity limited", `207-21-0008` (looks like a DPCI), `810043723`.
- Promotion; validity kept as printed; no year is made up. No code is derived. **Not known:** what `810043723` is.
- **Site check (2026-12-17):** a current DPCI (`284-02-0005`) searched in Target's own RedSky endpoint returns its TCIN; the product's PDP and page HTML carry `primary_barcode` (a UPC-A). The old ad-tag DPCI returned 24 unrelated products. Terms ban automated access.

## Publix (3 templates with placeholder codes, 1 shelf photo)

- Second row `0001234 001-00001-00001 6-128 OZ`; unit price in cents (`5.27¢ PER OZ`); name in the middle or at the top.
- In `N-SIZE UNIT` the `N-` is taken to be a case count and ignored. **Guess**, supported by the arithmetic on three tags:
  6.75/128 = 5.27¢, 6.49/13 = 49.92¢, 10.00/2/9 = 55.56¢.
- `OZ` is weight or fluid by product (milk fluid, pizza weight). The model says which; with no answer the unit is marked "Check".
- `2/10.00`: the price of one is 5.00, the type is Promotion, and the deal is kept and shown.
- "SAVE 1.66" is a promotion; "LOW PRICE" is not.
- Shelf photo: large tags readable, small white tags not. A tag's position does not say which package it belongs to.

## To refine

Tag to product association, small tags, glare, angled and multi-row shelves, other stores and tag types, and the box the model
draws (crops have only been tested on blank images).

## Rimi, Estonia (3 drink tags, read by eye from photos, 2026-12-16)

- Seen: Estonian name ending in the size ("0,33l", "prk" = can, "karb." = carbonated), large price "1.35" over "€/Tk" (euros per item), unit price "4.09 €/l", "+PANT 0,10 €" (deposit), a vertical EAN-13 with its digits beside it, a print timestamp `dd.mm.yyyy hh:mm:ss`, and a 7 digit store item number.
- Tags: Coca-Cola Lemon `5000112694765` (item 1376386), Fanta orange `5000112683073` (1354572), Sprite `5000112683059` (1367109). All three pass the check digit.
- The barcode is the product's own EAN. On Cola and Fanta the can shows the same code; the Sprite can held up reads `5000112694895`, so tag and product can differ.
- The unit price leaves the deposit out. Cans also print other countries' deposits ("KAUCIJA 0,50 ZŁ"); only the tag's counts.
- **Not known:** whether a model transcribes these this way. The photos have not been run.

**Rimi Estonia is listed as verified** (`TagBarcodes:VerifiedChains`, 2026-12-16): its tag barcode is taken as the product code. Evidence is the three tags above and the maintainer's decision. No other chain is listed.

The tag photos can be run through the app on a phone with **Upload** (Capture, Batch or Shelf), 2026-12-16.

**Rimi price layout (2026-12-16):** big euros, small raised cents, "€/Tk" beneath, unit price and "+PANT 0,10 €" below. The phone once read the size 0,33 as the price; the size is now excluded and used to check the price against the unit price.

**Two codes in one shot (2026-12-16):** on the Coca-Cola Lemon photo the tag's barcode stands vertical and the can's is larger and upside down, both `5000112694765`. The phone reported one, as the tag's. It now takes several looks, and the label reader also transcribes the printed digits with where they are. Not yet run on that photo.

## Estonian sale tags (2026-12-16; Rimi-style, chain not printed in what we know)

Two yellow tags from one photo the maintainer sent (SARANDREA grissini, "naturaalne" and "võiga"), read by the coordinator session; the photo is not in the repo.

| | Left | Right |
|---|---|---|
| Price now (large) | 5.49 | 5.99 |
| "Tavahind" (regular price, struck through) | 6.79 € | 7.49 € |
| Unit price now / regular, per kg | 27.45 / 33.95 | 29.95 / 37.45 |
| Size | 200 g | 200 g |
| Barcode | 8056459867505 | 8056459867512 |
| Also | "Uus hind - 21.12.26" | "Uus hind - 21.12.26" |

- The large price is the one recorded (`Price`, type Promotion). The struck-through one is `regularPrice` in the reading, never `Price`.
- Words: `Tavahind` regular price, `Soodushind` sale price, `Kampaania` promotion, `Uus hind` new price.
- **Not known:** whether 21.12.26 is when the price starts or ends. It is kept as `priceDateText` / `priceDate`, shown as "Date on tag", and is not used as a validity date.
- If the two prices arrive the wrong way round they are swapped, and the price is marked to check. A price that disagrees with its own unit price is marked to check.
- **Stored** in the reading (`Capture.Extraction`, jsonb) only. No `RegularPrice` column: nothing queries it yet, and a migration would be one more thing to apply before the server works.
- **Not tried** with a real model on this photo.
