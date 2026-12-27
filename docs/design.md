# Basic design (version 1)

The background and edge cases are in `concept.md`. This file is what the code implements. The coding rules are in `C:\code\standards\standards.md`.

## Parts

```
Flutter app  --HTTPS/JSON-->  RestApi (.NET 10)  -->  PostgreSQL 17
  scan, photo, price,           |  CaptureProcessor (hosted service)
  store, offline queue          |    -> ILabelExtractor (Claude vision)
                                |    -> validate -> product -> price observation
                                +--> photo storage (local folder, metadata stripped)
```

Single tenant (`ContextBase`). API port in development: **47318**. There is no website in version 1.

## Layout

```
src/
  Nullref.Inflation.slnx
  Nullref.Inflation.Domain.Types
  Nullref.Inflation.Infrastructure[.Tests]
  Nullref.Inflation.DataStorage
  Nullref.Inflation.DataStorage.Migrations
  Nullref.Inflation.DataStorage.Services.Core[.Tests]
  Nullref.Inflation.RestApi[.Tests]
  Nullref.Inflation.Mobile            (Flutter, package name nullref_inflation)
```

## Data model

All entities derive from the `Nullref` base classes. Dates are UTC `DateTime`. `numeric(18,4)` by convention.

| Entity | Fields | Notes |
|---|---|---|
| `Contributor` | SecretHash, IsBlocked | A pseudonymous device. No name or email. |
| `Store` | Name, Chain?, Latitude, Longitude, CountryCode (ISO 3166-1 alpha-2), State?, Region?, City | The location of record. 4 decimals of latitude is about 11 m. |
| `Product` | Gtin (14 digits, unique), Brand?, NameRaw, NameEn?, Quantity, Unit, Grade? | Created by the first accepted capture of a GTIN. |
| `Capture` | ContributorId, ClientCaptureId (unique per contributor), StoreId, ObservedAt, UtcOffsetMinutes, Status, PhotoPath?, ScannedBarcode?, entered fields (all optional: Price, CurrencyCode, PriceType, NameRaw, Brand, Quantity, Unit, UnitPriceLabel), Extraction (jsonb), ReviewReasons (text[]), ProcessedAt?, Attempts | One raw submission. |
| `PriceObservation` | CaptureId (unique), ProductId, StoreId, ContributorId, ObservedAt, Price, CurrencyCode, PriceType, Quantity, Unit, UnitPriceLabel? | One data point. `Quantity` is kept per observation so shrinkflation shows. |

Enums (in `Domain.Types`, suffix `Constants`, `Unknown = 0`):

- `UnitConstants`: Unknown, Gram, Kilogram, Millilitre, Litre, Piece
- `PriceTypeConstants`: Unknown, Regular, Promotion, Loyalty
- `CaptureStatusConstants`: Unknown, Pending, Accepted, NeedsReview, Rejected, AwaitingVerification

Unit price is computed, per kg, per litre or per piece. It is not stored.

## Pipeline

1. The app sends one capture. A repeat with the same `clientCaptureId` returns the existing capture, so retries are safe.
2. The API strips photo metadata (keeping only the orientation tag), saves the photo, stores the capture as `Pending` and answers 201.
3. `CaptureProcessor` picks up pending captures. If there is a photo and the extractor is configured, it calls the extractor.
4. Merge. A scanned barcode beats a barcode read from the photo. A value the person typed beats an extracted one.
5. Validate. Any failure gives `NeedsReview` with plain-English reasons:
   - A GTIN is present and its check digit is valid.
   - Price is above 0 and the currency is a known ISO 4217 code.
   - The currency is the store country's. A missing one is filled from it; a different one, typed or read from the tag, goes to `NeedsReview`.
   - A typed price and an extracted price agree.
   - Price ÷ size matches the unit price on the label (within rounding to the label's 2 decimals).
   - A new product has a name, a size and a unit. An existing product supplies its own when the capture has none.
6. Accept. Find or create the `Product` by GTIN, then add the `PriceObservation` in the same `SaveChanges`.
7. The contributor can correct a `NeedsReview` capture, which sends it back to `Pending`.

Since 2026-12-16 a capture that passes every rule is not recorded at once: it becomes `AwaitingVerification`, and the contributor's Verify (`PUT capture/{captureId}`) sends it back to `Pending` to be `Accepted`. `Capture:AutoAccept: true` records clean captures at once again. `capture.matched_product_id` keeps the product the barcodes named, so a waiting capture can show it.

GTIN normalisation: keep digits only, require 8, 12, 13 or 14 of them, left-pad with zeros to 14. `50457403` and `0000050457403` become the same key.

`LabelReading:Provider` picks the model that reads a label: Claude, DeepSeek, or any image model on OpenRouter (`OpenRouter:Model`, default Qwen4 35B A3B). DeepSeek and OpenRouter share one chat-completions client (`ConfiguredLabelExtractor`, `ChatCompletionsLabelExtractor`). Without the chosen provider's API key the extractor reports "not configured". Barcode plus typed price still works, and a photo-only capture goes to `NeedsReview`.

## API contract

Base path `/api/v1`. JSON is camelCase, enums travel as names, `observedAt` is a `LocalDateTime` in UTC (`2026-12-14T11:05:00`). All routes need a bearer token except `auth/device`. Validation errors are 422.

| Method and path | Body | Returns |
|---|---|---|
| `POST auth/device` | `{ deviceId: guid, deviceSecret: string }` | 201 `{ token, contributorId, expiresAt }`. Registers a new device, or signs in a known one if the secret matches, else 401. Rate limited. |
| `POST store/nearby` | `{ latitude, longitude, radiusMetres?, search? }` | 201 `{ items: [{ storeId, name, chain, city, state, region, countryCode, distanceMetres }] }`, nearest first, at most 50. `radiusMetres` is 1 to 50,000 and defaults to 1,000 (2026-12-16; it was a fixed 100 m). `search` keeps stores whose name contains it, ignoring case. Pre-loaded stores are included (see `Store.Source` and `SourceId`, and the `store_source_match` table). A POST so the position stays out of request logs. |
| `POST store` | `{ name, chain?, latitude, longitude, countryCode, state?, region?, city }` | 201 store. A store with the same name within 75 m is returned instead of a duplicate. |
| `POST capture` | `multipart/form-data`: `clientCaptureId`, `storeId`, `observedAt`, `utcOffsetMinutes`, `scannedBarcode?` (the shelf code), `productBarcode?` (1.1), `price?`, `currencyCode?`, `priceType?`, `name?`, `brand?`, `quantity?`, `unit?`, `unitPriceLabel?`, `photo?` (JPEG, max 25 MB). Needs a photo, a scanned barcode or a product barcode. | 201 capture |
| `GET capture` | query: paging, `status?` | 200 paged list of the caller's captures |
| `GET capture/{captureId}` | | 200 capture |
| `PUT capture/{captureId}` | `{ scannedBarcode?, productBarcode?, price?, currencyCode?, priceType?, name?, nameEn?, brand?, quantity?, unit?, unitPriceLabel? }` | 200 capture, back to `Pending`. Only the owner, only when `NeedsReview` or `AwaitingVerification`. |
| `DELETE capture/{captureId}` | | 204. Discards a capture that recorded nothing: `NeedsReview`, `AwaitingVerification` or `Rejected`, with its photo and, if it was alone, its scan session. 409 when `Accepted` or `Pending` (the processor may be working on it), 404 for someone else's. |
| `GET product` | query: paging, `search?` | 200 paged list `{ productId, gtin, name, brand, quantity, unit }` |
| `GET product/lookup/{code}` | query: `storeId?` (1.1) | 200 `{ inError, errorMessage, item }`: `item` is the product; finding nothing (also an unknown `storeId`) is `inError: true` with no `item`, never a 404 (2026-12-16) |
| `GET product/{productId}/price-trend` | query: `countryCode?`, `region?`, `city?` | 200 `{ items: [{ month: "2026-12-01", countryCode, currencyCode, unit, medianUnitPrice, observationCount }] }`, regular prices only, never mixing currencies or countries. |

Store models (`store/nearby` items and `POST store`) also carry `shelfCodeScope` (1.1).

Capture model: `{ captureId, clientCaptureId, status, storeId, storeName, observedAt, scannedBarcode, productBarcode, price, currencyCode, priceType, name, nameEn, nameEnIsMachine, nameLanguage, brand, quantity, unit, unitPriceLabel, reviewReasons: [string], productId }`.

**Names in two languages (2026-12-16).** `Product.NameRaw` is the name as printed and stays the source of truth. `NameEn` is the English name and `NameLanguage` the ISO 639-1 code of `NameRaw`; the label reader returns both with the rest of the label. `NameEnIsMachine` marks an untouched translation. A contributor's `nameEn` counts as a correction only when it differs from both the translation and the product's own value, and a later translation never replaces an existing `NameEn`. Product items carry `nameEn` and `nameLanguage`; product search matches `NameRaw`, `NameEn`, brand and GTIN, ignoring case. A missing translation never fails a capture.

## Version 1.1: barcode catalog, two-step capture

Asked for by the maintainer on 2026-12-14. The aim is that most scans need no AI call and no network call. The product comes from a barcode catalog kept on the phone. (The original plan also read the price on the phone so that known products needed no AI call; that was dropped on 2026-12-16, see below.)

### Two barcodes

- The **shelf code** is the barcode printed on the shelf tag. It is often the manufacturer's GTIN, but some chains print their own internal code (sample 3, `0000050457403`).
- The **product barcode** is the manufacturer's barcode on the package. It is the true GTIN, and it is what `Product.Gtin` holds.
- The existing capture field `scannedBarcode` keeps its name and now means the shelf code. A new optional field `productBarcode` carries the package barcode.

### New entity `ShelfCode`

| Field | Notes |
|---|---|
| `Code` | Normalised like a GTIN when it has a valid GTIN form, otherwise the digits as scanned. Max 64. |
| `ScopeKey` | Where the code means this product. If the store has a chain: `chain:{CountryCode}:{CHAIN IN UPPER CASE, trimmed}`. If not: `store:{StoreId}`. Max 150. |
| `ProductId` | The product the code stands for. |
| `CountryCode`, `Chain?`, `StoreId?` | The parts of the scope, kept for reading and reporting. |
| `ConfirmationCount` | How many accepted captures linked this code to this product. |

Unique on (`ScopeKey`, `Code`). A shelf code that equals its product's GTIN is never stored: it needs no link.

The scope is computed in one place on the server. Store models expose it as `shelfCodeScope`, so the phone never computes it itself.

### Processing rules (added to the pipeline)

1. **Product barcode.** If present, it identifies the product. It must have a valid GTIN check digit, or the capture goes to `NeedsReview`.
2. **Shelf code alone.** Without a product barcode, the shelf code is resolved in order:
   1. as a product GTIN;
   2. as a `ShelfCode` in the store's scope;
   3. as before (a new product is created from it).
3. **Both present and different.**
   - If the shelf code is the GTIN of a different existing product, the capture goes to `NeedsReview`: "The shelf tag's barcode belongs to a different product."
   - If a `ShelfCode` in this scope already links the code to a different product, the capture also goes to `NeedsReview`.
   - Otherwise, on acceptance, the link is added (or its `ConfirmationCount` goes up) in the same `SaveChanges`.
4. **A known product with no photo.** A capture of a known product with a typed price needs no photo. This already works and stays so.

### Catalog sync

The phone keeps a SQLite copy of products and shelf codes, and updates it from these routes.

| Method and path | Query | Returns |
|---|---|---|
| `GET catalog/product` | `after?` (an opaque cursor), `limit?` (default 1000, max 5000) | 200 `{ items: [{ productId, gtin, name, nameEn, brand, quantity, unit, grade }], cursor, hasMore }` |
| `GET catalog/shelf-code` | `after?`, `limit?` | 200 `{ items: [{ code, scopeKey, gtin, productId }], cursor, hasMore }` |
| `GET catalog/code-bridge` | `after?`, `limit?` | 200 `{ items: [{ scopeKey, code, gtin?, source, fetchedAt }], cursor, hasMore }`. `POST capture/code-bridge` `{ clientCaptureId, storeId, code, gtin?, evidence }` reports what a phone read on a Walmart item page; see `code-lookup-plan.md`. |

- **Order and cursor.** Rows are ordered by (last-modified time, id). The cursor encodes the last row returned. With no `after`, the reply starts from the beginning.
- **Missed rows.** Only rows last modified more than 2 minutes ago are returned. A row that is still being saved when the phone syncs therefore cannot be skipped by a cursor that has already moved past its timestamp.
- **Paging.** The phone pages until `hasMore` is false, stores the final cursor, and sends it next time. The cursor stays the same when nothing has changed.
- **When the phone syncs.** At app start, on return to the app when the last sync was more than 6 hours ago, and from a "Refresh product list" action on the Products screen.
- **Deletions.** None. Products are never deleted in version 1.
- **Errors.** A `limit` outside 1–5000, or a cursor this server did not issue, is a 422. Query names are not case-sensitive; swagger shows them as `After` and `Limit`.
- **Empty replies.** With nothing new, the reply repeats the `after` it was sent. An empty catalog with no `after` gives `cursor: null`.

### Lookup

- `GET product/lookup/{code}` gains an optional query `storeId`. With it, a code that is not a GTIN is also looked up as a `ShelfCode` in that store's scope.
- The phone looks up its local catalog first. It calls the server only on a local miss, while online, and stores a hit in the local catalog.

### Capture on the phone

1. **Step 1: photograph the shelf tag.**
   - The phone decodes the shelf code from the photo (`mobile_scanner` `analyzeImage`).
   - It reads the text with ML Kit text recognition (Latin script, on the phone).
   - It looks the code up in the local catalog.
2. **The package barcode.** Read from the photo when it is in the shot. Nothing is scanned or asked for on Capture (maintainer, 2026-12-16; no barcode fields and no typing there). Verify offers the scan when no product code was read. A capture without a photo can be started with "Scan barcode".
3. **No price on the phone (maintainer, 2026-12-16; replaces the OCR price).** The phone's price was often wrong. Capture shows the photo, with Cancel and Send. Text recognition is used only to tell the tag's barcode from the package's.
4. **Upload.** The photo is always sent. The price and product details are read on the server and checked on Verify, which requires a price and currency. A barcode sent with no photo lands in `NeedsReview` for its price.


## Settings, scan sessions, one-photo capture and known devices (2026-12-15)

### Routes added to the mobile API

| Route | Request | Response |
| --- | --- | --- |
| `GET profile` | | The caller's `contributorId`, `signedUpAt`, capture counts by status, `productCount`, `storeCount`, `sessionCount`, `sessionScanCount`, `scanningMinutes`. |
| `GET scan-session` | `pageNumber`, `pageSize` (1 to 100) | The caller's sessions, newest first: `scanSessionId`, `storeId`, `storeName`, `startedAt`, `endedAt`, `scanCount`. |

### Entity `ScanSession`

`ContributorId`, `StoreId`, `StartedAt`, `EndedAt`; `Capture.ScanSessionId` points at it. The server assigns it when a capture arrives, so the phone sends nothing new and a capture uploaded late still lands where it belongs. A session is consecutive captures (by `ObservedAt`) of one contributor in one store with no pause over 60 minutes. The captures just before and just after the new one decide; when it bridges two sessions they are merged.

### Known devices

A device signs in with `POST auth/device` as before. Every authenticated request now also checks that the device is registered (else 401) and not blocked (else 403), and the request log line carries `DeviceId`. The id stands for one install of the app, not the hardware.

### Settings drawer

A cog on each tab opens a left drawer: Profile, Scan sessions, Appearance (Light, Dark, or follow the phone; kept in `theme.txt` on the phone).

### One photo for tag and package

The tag photo may also show the package's barcode. `pickTagCodes` separates them; the two-step scan remains for when the package barcode is not readable.

- With two numbers printed in the text, the one nearest the unit-price line is the tag's, because packaging prints digits under its bars too.
- Two different codes that cannot be told apart fill neither field.
- One decoded code that differs from the printed tag number is the package's.

## Privacy and photo retention (2026-12-15)

- The server deletes a capture's photo file once processing ends, accepted or needing review. It is kept only between attempts after a passing failure. `Capture.PhotoPath` stays as the record that a photo came.
- A correction is made from what was extracted and typed; the photo is never read again. So a photo that could not be read cannot be retried later.
- The app sends nothing while it is in the background.
- The profile opens "Privacy and terms" (`privacy_screen.dart`). Its statements describe the behaviour above, the location use and ML Kit; change them together.

## Deletion, price quality, price changes and streaks (2026-12-15)

| Route | Response |
| --- | --- |
| `DELETE profile` | 204. Removes the caller's observations, captures, sessions and contributor row. Stores, products and shelf codes stay. |
| `GET profile/price-change` | For each product the caller has a price for: first and latest month's median unit price and pack size, in places they shopped, and `medianChangePercent`. |

`GET profile` adds `scansThisWeek` and `weekStreak` (Monday weeks, the scanner's local time). Price-trend points add `packSize`. `/privacy.html` is served without a token.

- **Usual price check.** A regular price 3 times above or below the median of at least 3 recorded regular unit prices (same product, country, currency, last 180 days) goes to `NeedsReview`. Sending it again accepts it.
- **Repeat scans.** Trends count one price per contributor, store, product, currency and day: the latest. Nothing is deleted.
- **App.** A fourth tab, Inflation. "Delete my data" on the profile also drops queued captures, forgotten stores and the identity. Weekly goal: `weeklyScanGoal` in `award_level.dart`.

## Look up a product (2026-12-15)

Asked for by the maintainer: scan a product's barcode, without a photo, and see its prices over time, by country and region.

- `GET product/{id}/price-summary`: per country, currency and unit, the median, lowest and highest regular unit price, and the same three of the shelf price (`medianPrice`, `lowestPrice`, `highestPrice`) with the newest (`latestPrice`), over the 180 days up to that country's latest price, its prices and stores, and the median per area. An area is the store's state, or else its region; stores with neither are left out. Same one-price-per-shopper-store-day rule as the trend.
- `GET product/{id}/price-trend` takes `area` as well as `countryCode`, `region` and `city`.
- App: "Scan a product" on the Products tab opens the live scanner, finds the product (phone catalog, then server) and opens the price screen: country chips, typical price, regions (tap one to chart it), monthly chart. Little data is stated: one price, under five prices, prices older than 90 days, fewer than two months (no chart). An unknown barcode says no one has recorded it yet.

## Deliberate departures from the standards

- Contributors sign in with a random device secret, not email and password. It is hashed like a password. This keeps them pseudonymous.
- No `MockData` library and no convention-test project yet.

## Not in version 1

A website or dashboard, currency conversion, weighted baskets and a price index, agreement scoring across contributors, moderation tools, products with no barcode (loose produce), OpenStreetMap store matching, iOS builds (this machine is Windows).

## Product codes, batch and shelf capture, tag rules (2026-12-16)

### Which codes may identify a product

`Gtin.IsProductCode` (server) and `isProductCode` (phone) hold one rule, with the same test cases: a GTIN with a good check digit,
outside GS1's restricted circulation (02, 04, 20-29), coupon and receipt (05, 98, 99) ranges; an EAN-8 starting 0 or 2 is refused,
and a 12+ digit code that is zero but for its last eight is taken to be a shop's own (a judgement, not GS1 wording).

- `capture.scanned_barcode`: the shelf code as scanned, anything.
- `capture.product_barcode`: the barcode entered or scanned from the package, as typed.
- `capture.product_gtin` (new): 14 digits, set by the processor only from a code that passes the rule.
- `product.gtin`: only ever receives passing codes. Existing rows that fail are listed by `docs/sql/find-non-product-codes.sql`.

No barcode is read by the model: the prompt says so, and a `gtin` in an answer is dropped.

### API additions

- `CaptureModel`: `productGtin`, `fieldChecks` (field -> `confident`/`check`, absent when there is no signal), `tag` (candidate code,
  badge, savings, validity, deal, raw size, shelf codes), `suggestions` (at most two, only on `GET capture/{id}`).
- `POST capture/shelf` (multipart: `clientRequestId`, `storeId`, `observedAt`, `utcOffsetMinutes`, `photo`) ->
  `{items: [{capture, tagImage}], skippedUnreadable, skippedOverLimit}`. One extraction call; one `NeedsReview` capture per tag with
  a readable price. The photo and crops are never stored on the server; the crops go back to the phone. A repeat of
  `clientRequestId` returns the same captures without crops.
- Settings `Capture:ShelfMaxTags` (20, at most 50) and `Capture:ShelfMaxImageEdge` (3000).

`capture.extraction` (jsonb) gained the tag fields, so they need no migration.

## Deposits and differing barcodes (2026-12-16)

- A mandatory deposit is recorded beside the price, in the same currency, and is never part of it. Unit prices and trends use the price alone. `depositAmount` is an optional field of `POST capture`, `PUT capture/{id}` and the capture model; `0` in a request means none.
- When the shelf tag and the package carry two different product codes, neither is chosen automatically. The contributor picks one on Verify.

## Verified tag barcodes (2026-12-16)

- A chain in a country can be listed as printing the product's own barcode on its shelf tags (`TagBarcodes:VerifiedChains`). There, a tag code that passes the product-code rule is the product code, with no scan of the package. Store and capture models carry `tagBarcodeIsProductCode`. Differing tag and package codes still ask the contributor.

## Both barcodes from one photo (2026-12-16)

- `POST capture` takes an optional form field `detectedBarcodes`: a JSON array of `{value, format, left, top, width, height}` in photo pixels, at most 4000 characters. A list that cannot be read is ignored.
- The label reader also returns `printedBarcodes`: `{value, place}` with `place` `shelfTag`, `productPackage` or `unknown`.
- The capture model carries `tagBarcodeSource` and `productBarcodeSource` (`Decoded`, `PrintedDigits` or null), `barcodesMatch`, and, on a single waiting capture, `tagBarcodeEvidence`, a line for Verify.
- `tagBarcodeIsProductCode` is true for a configured chain or one whose verified captures meet `TagBarcodes:AutoTrust`.
