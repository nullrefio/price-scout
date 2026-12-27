/// The level of the server API this build was written against, sent with every
/// request. The server refuses a build whose level is below its minimum.
///
/// Raise it, together with the server's `ApiCompatibility.Level`, only for a
/// change an installed app cannot cope with: see `docs/api-compatibility.md`.
/// A new build number is not a reason.
const int appApiLevel = 1;

const String apiLevelHeader = 'X-App-Api-Level';

const String updateRequiredCode = 'app_update_required';
