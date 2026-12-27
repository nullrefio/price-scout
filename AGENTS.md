# Price Scout: notes for developers and coding agents

A crowdsourced grocery price tracker. The product is described in [README.md](README.md), the spec is [docs/design.md](docs/design.md) (use its names), and the data model and edge cases are in [docs/concept.md](docs/concept.md).

## Where things are

| Path | What is in it |
|---|---|
| `src/Nullref.Inflation.Mobile` | Flutter app (Android first). |
| `src/Nullref.Inflation.RestApi` | The API the app talks to, development port 47318. |
| `src/Nullref.Inflation.DataStorage` | Entities, configurations and `DataContext`. |
| `src/Nullref.Inflation.DataStorage.Migrations` | Creates and migrates the database. |
| `src/Nullref.Inflation.DataStorage.Services.Core` | Services, capture pipeline, label reading, photo storage. |
| `src/Nullref.Inflation.Infrastructure`, `...Domain.Types` | Settings, helpers, constants. |
| `src/Nullref.Inflation.AdminApi`, `...AdminServices` | Administrator API (development port 47362) and its queries. |
| `src/Nullref.Inflation.Admin` | Angular dashboard over the admin API (dev server port 46213). |
| `src/Nullref.Inflation.StoreImport` | Loads a country's grocery stores from OpenStreetMap and Overture Maps. |
| `src/Nullref.Inflation.MockData*` | Repeatable fake data for a local database. |
| `samples/` | Shelf-label photos and the data that should be read from them: the test set for label reading. |
| `deploy/` | Starter files for your own server. |

## Commands

From `src/`:

- `dotnet build Nullref.Inflation.slnx`
- `dotnet test Nullref.Inflation.slnx`
- `dotnet run --project Nullref.Inflation.DataStorage.Migrations` creates the database if needed and applies pending migrations. Stop the API first.
- `dotnet run --project Nullref.Inflation.RestApi`
- `dotnet run --project Nullref.Inflation.AdminApi`, then `npm start` in `Nullref.Inflation.Admin`, for the dashboard.
- `dotnet run --project Nullref.Inflation.StoreImport -- --country EE` imports or refreshes a country's stores.

From `src/Nullref.Inflation.Mobile`: `flutter run`, `flutter test`, `flutter analyze`.

## Conventions

- CRLF line endings. No hard line wrapping in code or documents.
- Package versions are central, in `src/Directory.Packages.props`. `Nullref*` packages come from the public feed in `src/nuget.config`.
- A new assembly with DI-registered types needs an `Include<>` in the host's `InstallServicesAllAssemblies`.
- The phone API (per user) and the admin API (platform statistics, administrator only) stay separate hosts.
- Settings files with secrets (`appsettings.development.json`, `appsettings.release.json`) are gitignored. Copy the `.example.json` files and never commit keys.

## Things that catch people out

- `dotnet ef database update` cannot create the database, because the default collation is one the first migration creates. Use the migrations project.
- Strings use a non-deterministic collation, so `LIKE` fails on them. Search with `ILike` under the `und-x-icu` collation. In-memory tests do not catch this.
- The API refuses decimal commas, because the default model binder reads "2,30" as 230. Send a decimal point.
