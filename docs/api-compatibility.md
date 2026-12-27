# Keeping old apps off a changed API

One whole number, the **API level**, says whether an installed app can still talk to the server. It is not the build
number: ordinary releases never force an update.

| Where | What |
|---|---|
| `src/Nullref.Inflation.Mobile/lib/api_compat.dart` `appApiLevel` | what the app was built against; sent as `X-App-Api-Level` |
| `.../Features/Compatibility/ApiCompatibility.cs` `Level` | what the server speaks |
| table `system_setting`, key `MinAppApiLevel` | the lowest level still served (seeded `1`) |

Optional keys: `RecommendedAppApiLevel` (a dismissible "newer version" offer), `UpdateMessage` (extra text, shown as
written), `DownloadUrl` (an `https://` address other than the server's `/app/`).

## When to raise the level
Raise it **only** for a change an installed app cannot cope with: a removed or renamed route or field, a new required
input, a changed meaning or type, a new enum value the app cannot read. Not for added optional fields, new routes or
server-only changes. Raise both constants together; a server test fails if they differ.

## Release order for a breaking change
1. Raise both constants to N.
2. `migrate-db.ps1` if the database changes, then `update-api.ps1`, then `release-app.ps1`.
3. Check the new app installs from the download page.
4. Only then run `docs/sql/set-min-app-level.sql` with N.

**The trap:** raising `MinAppApiLevel` before the new app is downloadable locks everyone out with nothing to update to.
Between steps 2 and 4 old apps still call the new API, so where that would break them, keep the old behaviour until
step 4 or keep that window short.

## How it is enforced
- `GET /api/v1/app/compatibility`, no sign-in. The app asks at start, hourly while open, and on return after an hour.
- Any request naming a lower level gets **426** `app_update_required`. `/app/compatibility`, `/version`, `/health/*`
  and the download page are not checked.
- With no signal or no server the app is not blocked. Unsent photos stay on the phone and go after the update.

## Limit
Apps built before this feature send no level and check nothing, so they can never be made to update. A request with
no level is let through.
