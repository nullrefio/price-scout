# Inflation

A crowdsourced grocery price tracker. People photograph shelf labels or scan barcodes in stores. Each scan becomes a price observation:
product, price, currency, time and store location. Over months and years the observations add up to price trends for towns, regions
and countries.

Status: version 1.1 built, not yet tried on a physical phone. It adds the barcode catalog on the phone, two-step capture, on-phone price reading, the 100 m store rule and the store pre-load. The spec is `docs/design.md`; the .NET code is under `src/` (start at `AGENTS.md`).

## Where things are

- `AGENTS.md`: how to build and run it, and where things are. Read it first.
- `docs/concept.md`: the design so far. It covers the data model, the capture-to-index pipeline, geocoding, and the edge cases found so far.
- Work notes (decisions, mistakes, open questions, dated) are private and not in git. If `deploy-private/notes/` exists, add to `deploy-private/notes/docs/log.md` as you work. Do not put personal or server details in tracked files: this repository is public.
- `samples/labels/`: real shelf-label photos from an Estonian supermarket, taken 2026-12-14.
- `samples/expected.json`: the data that should be extracted from each sample photo, checked by hand. Use it as the test set for the extraction step.

## Terms

- **Geocode**: tag an observation with a location. Here that means matching it to a store, and the store's town, region and country.
- **GTIN**: the product barcode number (EAN-13, EAN-8, UPC). It is the key that joins observations across stores and over time.
