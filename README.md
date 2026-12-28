# Price Scout

**A crowdsourced grocery price tracker.** People scan a barcode or photograph a shelf label in a store. Each scan becomes one price observation: product, price, currency, time and store. Over months and years the observations add up to price trends for a product, a town, a region and a country, so you can see inflation (and shrinkflation) in your own shop, not just in the national index.

<p align="center">
  <img src="docs/images/price-scout-overview.png" alt="Price Scout screens: finding the store, scanning price tags, price trends and shrinking pack sizes, with sample data" width="100%">
</p>

<p align="center">
  <img src="docs/images/app-products.png" alt="Products list with search" width="22%">
  <img src="docs/images/app-price-trend.png" alt="Typical price, price by region and trend for one product" width="22%">
</p>

> **Status:** version 1.1, built and tested on an emulator and by automated tests, **not yet tried on a physical phone**. Treat it as a working prototype.

## What it does

- **Scan or photograph.** Scan the product barcode (EAN-13, EAN-8 or UPC) and photograph the shelf label, in two steps, or work through a whole shelf in batch mode.
- **Reads the label for you.** Prices and pack sizes are read on the phone where possible, and by an AI model on the server when a photo needs it (Claude by default; DeepSeek and OpenRouter are supported too). Anything you type yourself beats what was read.
- **Knows the store.** The shop is matched to a real store location, and you must be within 100 m of it, so a price is never filed under the wrong shop.
- **Works offline.** Captures queue on the phone and send when there is a connection. The barcode catalog is on the phone, so most scans need no network and no AI call.
- **Unit prices and trends.** Every price is turned into a price per kg, litre or piece, so a smaller pack at the same price shows up. Prices roll up to a typical (median) price per month, per region and per country.
- **Private by design.** Contributors are anonymous devices: no name, no email. Photo metadata (including location) is removed before a photo is stored.
- **Looks after contributors.** A scan counter with award levels, from Window Shopper to Inflation Oracle.

<p align="center">
  <img src="docs/images/app-award-levels.png" alt="Award levels in light and dark theme" width="46%">
</p>
<p align="center">
  <img src="docs/images/app-settings.png" alt="Settings, anonymous profile and scan sessions" width="70%">
</p>

## How it fits together

```
Flutter app  --HTTPS/JSON-->  REST API (.NET 10)  -->  PostgreSQL 17
  scan, photo, price,           |  capture processor (background service)
  store, offline queue          |    -> label reader (Claude vision or another model)
                                |    -> validate -> product -> price observation
                                +--> photo storage (metadata stripped)
                       Admin dashboard (Angular) + admin API: statistics and failed captures
```

The product's barcode number (GTIN) is the key that joins observations across stores and over time. The full design, data model and edge cases are in [docs/design.md](docs/design.md) and [docs/concept.md](docs/concept.md). Real shelf-label photos and the data that should be read from them are in [samples/](samples/); they are the test set for label reading.

| Folder | What is in it |
|---|---|
| `src/Nullref.Inflation.Mobile` | The phone app (Flutter, Android first). |
| `src/Nullref.Inflation.RestApi` | The API the app talks to. |
| `src/Nullref.Inflation.DataStorage*` | Entities, migrations and the services behind the API. |
| `src/Nullref.Inflation.AdminApi`, `...Admin` | The admin API and dashboard. |
| `src/Nullref.Inflation.StoreImport` | Loads store locations from open data. |
| `src/Nullref.Inflation.MockData*` | Repeatable fake data for graphs and demos. |
| `site/` | The marketing page. |
| `deploy/` | Starter files for putting the API on your own server. See [deploy/README.md](deploy/README.md). |

## Run it on your PC

You need the [.NET 10 SDK](https://dotnet.microsoft.com/download), [PostgreSQL 17](https://www.postgresql.org/download/) and, for the phone app, [Flutter](https://docs.flutter.dev/get-started/install).

1. **Settings.** In `src/Nullref.Inflation.RestApi`, copy `appsettings.development.example.json` to `appsettings.development.json`. Set a `Jwt:SigningKey` of at least 32 random characters. To read labels, add an API key for the provider you choose under `LabelReading:Provider` (for example `Anthropic:ApiKey`); without one, barcode capture and typed prices still work. Do the same in `src/Nullref.Inflation.DataStorage.Migrations` so it can reach your database. These files are gitignored: never commit keys.
2. **Create the database** (from `src/`): `dotnet run --project Nullref.Inflation.DataStorage.Migrations`
3. **Start the API** (from `src/`): `dotnet run --project Nullref.Inflation.RestApi`. It listens on `http://localhost:47318`.
4. **Start the app** (from `src/Nullref.Inflation.Mobile`): `flutter run`. On an Android emulator it reaches the API at `http://10.0.2.2:47318`. A release build needs an `https` address: `--dart-define=API_BASE_URL=https://your-domain`.
5. **Optional: demo data.** The mock data project fills the database with believable prices so the graphs have something to show. Remove it before using the database for real.

Run the tests with `dotnet test src/Nullref.Inflation.slnx` and, in the app folder, `flutter test`.

### NuGet packages

Most dependencies come from nuget.org. The `Nullref.*` shared libraries come from the public feed `https://nuget.nullref.io/index.json`, which `src/nuget.config` already points at. No sign-in is needed.

## Put it on a server

[deploy/](deploy/) holds a small, safe starting point: PostgreSQL, the API and an HTTPS web server on one rented Linux box, driven by one PowerShell script. Read [deploy/README.md](deploy/README.md). It is a template, not the maintainer's production setup.

## Contributing and notes

[AGENTS.md](AGENTS.md) says how to build and run everything and where things are, for a new developer or an AI coding agent. Please open an issue before a large change.

Store locations come from [OpenStreetMap](https://www.openstreetmap.org/copyright) (© OpenStreetMap contributors) and [Overture Maps](https://overturemaps.org) data.

## License

[PolyForm Noncommercial License 1.0.0](LICENSE). You may use, study, change and share the software for any noncommercial purpose. Commercial use needs a separate license from the copyright holder.
