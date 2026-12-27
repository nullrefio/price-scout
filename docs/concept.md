# Concept and design

## Goal

Build a database of grocery prices from photos and barcode scans that shoppers submit. Each price is tagged with a store location and a
time. From it, chart how prices change for a product, a basket of products, a town, a region and a country.

## Why shelf labels

A shelf label is a standardized form. Each label in the samples has the same fields in the same places:

- the product name (in the local language)
- the brand
- the pack size (weight, volume or count)
- the price, plus a unit price (per kg, per litre or per piece)
- the barcode digits

So most of the data model can be read straight off the label. The extraction step does not need to understand the product.

## What the samples contain

See `samples/expected.json` for the full records. In summary:

| Photo | Product (English) | Brand | Size | Price | Unit price | Barcode |
|---|---|---|---|---|---|---|
| ee-voimix-margarine-400g | Reduced-fat margarine | Voimix | 400 g | 2.30 EUR | 5.75 EUR/kg | 6438207011873 |
| ee-linnu-talu-eggs-6 | Free-range chicken eggs, size M | Linnu Talu | 6 pcs | 2.60 EUR | 0.43 EUR/piece | 4740489001544 |
| ee-heinz-mustard-240g | Mild mustard | Heinz | 240 g | 3.50 EUR | 14.58 EUR/kg | 0000050457403 |

The country is Estonia, going by the label language and the currency.

## Data model (first draft)

- **Product**: GTIN, brand, the name as printed, a cleaned or translated name, size and unit.
- **Store**: store ID (an OpenStreetMap node ID or a places-API ID), name, chain, coordinates, and the town, region and country.
- **Observation**: GTIN, store ID, price, currency, the unit price on the label, price type (regular, promotion or loyalty card),
  observation time, the submitting user (pseudonymous), confidence, and a reference to the source photo.

Example observation:

```json
{
  "gtin": "4740489001544",
  "name_raw": "VABAPIDAMISE KANAMUNAD",
  "name_en": "Free-range chicken eggs",
  "brand": "Linnu Talu",
  "quantity": 6, "unit": "piece", "grade": "M",
  "price": 2.60, "currency": "EUR",
  "unit_price_label": 0.43, "unit_price_basis": "piece",
  "price_type": "regular",
  "observed_at": "2026-12-14T10:42:00+02:00",
  "store_id": "osm:node/123456789",
  "geo": { "lat": 59.43, "lon": 24.75, "country": "EE", "region": "Harju", "city": "Tallinn" },
  "confidence": 0.97
}
```

The store ID and coordinates are placeholders. The sample photos carry no location.

## Pipeline

1. **Capture.** The phone app decodes the barcode on the device (Google ML Kit, for example) and takes the photo. It records the time
   from the device clock and the GPS position.
2. **Extract.** A vision model reads the label photo and returns JSON matching the schema. It needs no prior knowledge of the language.
3. **Validate.**
   - Price ÷ size must match the unit price printed on the label.
   - The barcode check digit must be valid.
   - The size must be plausible for the product.
4. **Geocode.** Match the GPS position to a known store. The store, not the raw coordinates, is the location of record.
5. **Agree across users.** Matching prices from different users raise confidence. Different prices may mean the price changed, so keep
   both with their times.
6. **Aggregate.** Track the same GTIN at the same store over time. Roll observations up into a weighted basket per town, region and
   country, much like a consumer price index.

## Geocoding

- Snap to a store, not to the phone's position. Phone GPS indoors can be off by 20–50 m, enough to put a scan in the shop next door.
  Match to the nearest supermarket in OpenStreetMap, or ask the user to confirm the store.
- Reverse-geocode each store once, to get its town, region and country. Store those on the store record, not on every observation,
  so observations stay consistent and lookups stay cheap.

## Measuring inflation

- **Use unit price, not shelf price.** A pack that shrinks from 400 g to 360 g at the same price shows a flat shelf price but a rising
  price per kg ("shrinkflation").
- **Compare like with like.** Compare the same GTIN at the same store over time before rolling up.
- **Keep promotions apart.** Keep promotion and loyalty-card prices separate from regular prices, or sales will look like deflation.
- **Cross-country comparisons** need currency conversion and awareness of different VAT rules.

## Edge cases found so far

- **Unit price validates the read.** All three samples pass:
  - 2.30 / 0.4 kg = 5.75
  - 2.60 / 6 = 0.433
  - 3.50 / 0.24 kg = 14.58
- **Label typos.** Sample 3 prints "MAHEDAMIATSELINE", which looks like a typo for *mahedamaitseline* ("mild-tasting"). Keep the raw text
  exactly as printed, and store a cleaned version separately.
- **The barcode prefix is not the country of origin.** It is the country where the GS1 code was registered: 643 is Finland, 474 is
  Estonia. Never derive the country from the barcode.
- **Shelf barcodes can be padded or internal.** Sample 3's `0000050457403` looks like an 8-digit EAN padded with zeros. Normalize
  GTINs, and prefer the barcode on the product itself when the user can scan it.
- **Decimal separators vary.** On the same shelf system, sample 1 prints "5.75" and sample 2 prints "0,43". The parser must accept both.

## Privacy and abuse

- Strip GPS and other metadata from photos before storing them. Keep the store ID, not the user's exact position, so the database is not
  a record of where people go.
- Fake submissions need rate limits and outlier detection.

## Suggested build order

1. An extraction script: label photo → validated JSON, tested against `samples/expected.json`. This is the riskiest part.
2. The database schema.
3. The mobile app.
