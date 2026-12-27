// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get commonCancel => 'Avbryt';

  @override
  String get commonDiscard => 'Forkast';

  @override
  String get commonKeep => 'Behold';

  @override
  String get commonDone => 'Ferdig';

  @override
  String get commonTryAgain => 'Prøv igjen';

  @override
  String get commonVerify => 'Bekreft';

  @override
  String get commonEdit => 'Rediger';

  @override
  String get commonChange => 'Endre';

  @override
  String get commonGotIt => 'Skjønner';

  @override
  String get commonTakePhoto => 'Skann pris';

  @override
  String get fixNoTagNumber => 'Ingen strekkodenummer ble lest fra prislappen.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Nummeret $code på lappen er ikke en fullstendig strekkode og brukes derfor ikke.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Nummeret $code på lappen er butikkens eget, ikke varens strekkode.';
  }

  @override
  String get fixCouldNotDiscard => 'Kunne ikke forkaste.';

  @override
  String get fixCouldNotRead => 'Kunne ikke laste denne prisen.';

  @override
  String get fixScanTitle => 'Skann produktets strekkode';

  @override
  String fixUseShelfCode(String code) {
    return 'Samme som på lappen: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Strekkodene på lappen og varen er forskjellige. Hvilken er riktig?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Prislapp: $tag\nProdukt: $product';
  }

  @override
  String get fixUseTagCode => 'Bruk lappens kode';

  @override
  String get fixUseProductCode => 'Bruk produktets kode';

  @override
  String get fixDecodedFromPhoto => 'Lest fra bildet';

  @override
  String get fixReadFromDigits => 'Lest fra de trykte sifrene';

  @override
  String get fixFromTag => 'Fra prislappen';

  @override
  String get fixCopiedFromShelf => 'Kopiert fra prislappen';

  @override
  String get fixScannedFromProduct => 'Skannet fra produktet';

  @override
  String get fixScanToVerify =>
      'Skann produktets strekkode for å bekrefte prisen.';

  @override
  String get fixAlreadySent => 'Denne prisen er allerede sendt.';

  @override
  String get fixCouldNotSave => 'Kunne ikke lagre.';

  @override
  String get fixTitleVerify => 'Bekreft pris';

  @override
  String get fixTitleEditBarcodes => 'Rediger strekkoder';

  @override
  String fixNextOf(int total, int position) {
    return 'Neste: $position av $total';
  }

  @override
  String get fixSaveChanges => 'Lagre';

  @override
  String get fixPhotoLabel => 'Bilde av prislappen';

  @override
  String get fixPhotoError => 'Bildet kan ikke vises.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count felt å sjekke',
      one: '1 felt å sjekke',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Denne prisen kan ikke lenger endres.';

  @override
  String fixPhotoTaken(String time) {
    return 'Bilde tatt $time';
  }

  @override
  String get fixShelfCodeLabel => 'Strekkode på lappen';

  @override
  String get fixProductBarcodeLabel => 'Strekkode på varen';

  @override
  String get fixBarcodesMatch => 'Strekkodene på lapp og pakke stemmer';

  @override
  String get fixNoProductCode =>
      'Ingen produktstrekkode ble lest. Skann den på produktet.';

  @override
  String get fixScanProductButton => 'Skann produktkode';

  @override
  String get fixCardLabelPhoto => 'Bilde av prislapp';

  @override
  String get chipWaiting => 'Venter på opplasting';

  @override
  String get chipUploading => 'Laster opp';

  @override
  String get chipUploadRefused => 'Opplasting avvist';

  @override
  String get modelStatusUnknown => 'Ukjent';

  @override
  String get modelStatusPending => 'Behandles';

  @override
  String get modelStatusAccepted => 'Godtatt';

  @override
  String get modelStatusNeedsReview => 'Mangler info';

  @override
  String get modelStatusRejected => 'Avvist';

  @override
  String get modelStatusAwaitingVerification => 'Klar til bekreftelse';

  @override
  String get modelPriceTypeUnknown => 'Ukjent';

  @override
  String get modelPriceTypeRegular => 'Ordinær';

  @override
  String get modelPriceTypePromotion => 'Tilbud';

  @override
  String get modelPriceTypeLoyalty => 'Medlemskort';

  @override
  String tagSale(String now, String regular) {
    return 'Tilbud: $now (ordinært $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Dato på lappen: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Tilbud: $count for $total ($each per stk). Én alene kan koste mer.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Prisen gjelder til og med $date.';
  }

  @override
  String tagSays(String badge) {
    return 'På lappen: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Kanskje denne strekkoden: $code';
  }

  @override
  String get tagUseThisCode => 'Bruk denne strekkoden';

  @override
  String get tagDiffers => 'Denne strekkoden er ulik nummeret på lappen.';

  @override
  String tagProbably(String name) {
    return 'Trolig: $name';
  }

  @override
  String get tagUseThis => 'Bruk';

  @override
  String get entryMarkConfident => 'Lest fra bildet';

  @override
  String get entryMarkCheck => 'Sjekk';

  @override
  String get entryMarkNotRead => 'Ikke lest';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Sjekk. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Ikke lest. $note';
  }

  @override
  String get entryAddDeposit => 'Legg til pant';

  @override
  String get entryDeposit => 'Pant';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'I kassen: $total $currency';
  }

  @override
  String get entryPrice => 'Pris';

  @override
  String get entryCurrency => 'Valuta';

  @override
  String get entryUnitPrice => 'Enhetspris på lappen (valgfritt)';

  @override
  String get entryProductName => 'Produktnavn';

  @override
  String get entryRequired => 'Må fylles ut';

  @override
  String get entryEnglishName => 'Engelsk navn';

  @override
  String get entryEnglishNameOptional => 'Engelsk navn (valgfritt)';

  @override
  String get entryBrand => 'Merke (valgfritt)';

  @override
  String get entrySize => 'Størrelse';

  @override
  String get entryUnit => 'Enhet';

  @override
  String get entryBadBarcode =>
      'Ikke en gyldig strekkode. Sjekk sifrene eller tøm feltet.';

  @override
  String get entryShopCode =>
      'Dette er butikkens egen kode, ikke en produktstrekkode. Skann den på produktet.';

  @override
  String get entryUnknownCurrency => 'Ukjent kode';

  @override
  String get entryEnterPrice => 'Skriv inn prisen';

  @override
  String entryNoDecimals(String currency) {
    return '$currency har ingen desimaler. Skriv bare sifre.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Skriv en pris med høyst $decimals desimaler',
      one: 'Skriv en pris med høyst 1 desimal',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Skriv panten slik den står';

  @override
  String get entryEnterSize => 'Skriv inn størrelsen';

  @override
  String get entryDigitsOnly => 'Skriv bare sifre, uten tusenskilletegn';

  @override
  String get entryPickUnit => 'Velg en enhet';

  @override
  String get entryUnitPriceAsPrinted => 'Skriv enhetsprisen slik den står';

  @override
  String get camStepStore => 'Velg butikken din';

  @override
  String get camStepPhotograph => 'Skann prislapper';

  @override
  String get camStepCheck => 'Sjekk prisene';

  @override
  String get camChooseFromGallery => 'Velg fra galleriet';

  @override
  String get camCheckLink => 'Sjekk →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunne ikke sendes',
      one: '$count kunne ikke sendes',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Kunne ikke åpne galleriet.';

  @override
  String get camNotAPicture => 'Filen kunne ikke leses som et bilde.';

  @override
  String get camCameraUnavailable =>
      'Kunne ikke bruke kameraet. Sjekk tillatelsen i innstillingene.';

  @override
  String get camPhotoFailed => 'Kunne ikke ta bildet.';

  @override
  String get camSaveFailed =>
      'Kunne ikke lagre på telefonen. Sjekk ledig plass.';

  @override
  String get camAlreadySent => 'Den er allerede sendt.';

  @override
  String get camHintPoint => 'Sikt på prislappene og trykk på Skann pris.';

  @override
  String get camHintShelf => 'Én lapp eller en hel hylle, begge deler går.';

  @override
  String get camHintDone =>
      'Trykk på Ferdig når du er ferdig, og sjekk så prisene.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilder',
      one: '1 bilde',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galleri';

  @override
  String get camUndoLast => 'Angre';

  @override
  String get checkTitle => 'Sjekk priser';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser å sjekke',
      one: '1 pris å sjekke',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sendes fortsatt.',
      one: '$count sendes fortsatt.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Kunne ikke bekrefte, dra ned og prøv igjen:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Kunne ikke bekrefte:\n$names';
  }

  @override
  String get checkNoPrice => 'Ingen pris';

  @override
  String get checkNeedsBarcode => 'Mangler produktstrekkode';

  @override
  String get checkBarcodesDiffer => 'Ulike strekkoder';

  @override
  String get checkNeedsLook => 'Bør ses på';

  @override
  String checkProcessingHeading(int count) {
    return 'Ikke klare ennå ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Bilde tatt kl. $time';
  }

  @override
  String get checkPhotoSending => 'Sendes. Du kan sjekke prisen senere.';

  @override
  String get checkPhotoProcessing => 'Behandles. Du kan sjekke prisen senere.';

  @override
  String get checkNothing =>
      'Ingenting å sjekke ennå. Bilder leses etter at de er sendt; dra ned for å se på nytt.';

  @override
  String checkNeedHeading(int count) {
    return 'Bør ses på ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Prisavvik ($count)';
  }

  @override
  String get checkNeedsDiscrepancy => 'Stemmer ikke med enhetsprisen på lappen';

  @override
  String get checkDismissAll => 'Forkast alle';

  @override
  String checkDismissTitle(int count) {
    return 'Forkaste alle ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Ingenting her er registrert. Når du forkaster, fjernes disse prisene og bildene deres for godt.';

  @override
  String checkDismissFailed(String names) {
    return 'Kunne ikke forkaste:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Klare ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Se på $count';
  }

  @override
  String get checkAcceptAll => 'Godta alle';

  @override
  String checkAcceptAllCount(int count) {
    return 'Godta alle ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Alle må ses på først: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return '$count godtatt';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bør ses på',
      one: '$count bør ses på',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mislyktes',
      one: '$count mislyktes',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Godta $count priser?',
      one: 'Godta 1 pris?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blir igjen i listen: $why.',
      one: '$count blir igjen i listen: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Godta $count';
  }

  @override
  String get checkDiscardTitle => 'Forkaste denne prisen?';

  @override
  String get checkDiscardMessage =>
      'Den er ikke registrert. Hvis du forkaster den, fjernes den og bildet for godt.';

  @override
  String get checkFlagNotReady => 'ikke klar';

  @override
  String get checkFlagProductBarcode => 'produktstrekkode trengs';

  @override
  String get checkFlagBarcodesDiffer => 'ulike strekkoder';

  @override
  String get checkFlagNoPrice => 'ingen pris';

  @override
  String get checkFlagNoCurrency => 'ingen valuta';

  @override
  String get checkFlagNoName => 'mangler navn';

  @override
  String get checkFlagNoSize => 'ingen størrelse';

  @override
  String get checkFlagPrice => 'sjekk prisen';

  @override
  String get checkFlagCurrency => 'sjekk valutaen';

  @override
  String get checkFlagDeposit => 'sjekk panten';

  @override
  String get checkFlagSize => 'sjekk størrelsen';

  @override
  String get checkFlagUnit => 'sjekk enheten';

  @override
  String get checkFlagName => 'sjekk navnet';

  @override
  String get checkFlagSaleDate => 'sjekk tilbudsdatoen';

  @override
  String get checkFlagReview => 'sjekk';

  @override
  String get historyTitle => 'Historikk';

  @override
  String get historyFilterToCheck => 'Å sjekke';

  @override
  String get historyFilterInProgress => 'Pågår';

  @override
  String get historyFilterProblems => 'Problemer';

  @override
  String get historyFilterAll => 'Alle';

  @override
  String get historyReadFailed => 'Kunne ikke lese prisene dine.';

  @override
  String get historyDiscardMessage =>
      'Den er ikke sendt ennå. Forkaster du den, slettes den og bildet fra telefonen for godt.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagrede priser på telefonen kunne ikke leses.',
      one: '$count lagret pris på telefonen kunne ikke leses.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Å sjekke ($count)';
  }

  @override
  String get historyYourPrices => 'Dine priser';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemer',
      one: '1 problem',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pågår',
      one: '$count pågår',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Ingenting her ennå.';

  @override
  String get historyLoadMore => 'Vis flere';

  @override
  String get historyFilterTooltip => 'Filtrer etter status';

  @override
  String get historyLabelPhoto => 'Bilde av prislapp';

  @override
  String get historyRetryNow => 'Prøv nå';

  @override
  String get netBadSignIn => 'Kunne ikke logge inn. Prøv igjen om et minutt.';

  @override
  String get netUnexpectedReply => 'Noe gikk galt. Prøv igjen om et minutt.';

  @override
  String get netTimeout => 'Dette tok for lang tid. Prøv igjen.';

  @override
  String get netUnreachable =>
      'Fikk ikke kontakt. Sjekk dekningen og prøv igjen.';

  @override
  String get netRequestFailed => 'Noe gikk galt. Prøv igjen om et minutt.';

  @override
  String get netServerProblem => 'Noe gikk galt. Prøv igjen om et minutt.';

  @override
  String get netPhotoMissing => 'Bildet til denne prisen mangler.';

  @override
  String get netUploadFailed => 'Opplastingen mislyktes.';

  @override
  String get netCatalogFailed => 'Kunne ikke oppdatere produktlisten.';

  @override
  String get netLocationOff => 'Posisjon er slått av.';

  @override
  String get netLocationNeeded =>
      'Posisjonstillatelse trengs for å finne butikken du er i.';

  @override
  String get netLocationBlocked =>
      'Posisjonstillatelsen er blokkert. Tillat den i appinnstillingene.';

  @override
  String get netLocationApproximate =>
      'Bare omtrentlig posisjon er tillatt. Slå på nøyaktig posisjon i appinnstillingene.';

  @override
  String get netLocationNoFix =>
      'Kunne ikke finne posisjonen din. Gå nærmere et vindu og prøv igjen.';

  @override
  String get listUnnamedItem => 'Vare uten navn';

  @override
  String get listLoading => 'Laster';

  @override
  String get listRetry => 'Prøv igjen';

  @override
  String get listNavAdd => 'Skann';

  @override
  String get listNavProducts => 'Produkter';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Slik fungerer det';

  @override
  String get infoStepsHeading => 'Skann priser steg for steg';

  @override
  String infoStep1(String scanTab) {
    return 'Åpne fanen «$scanTab» og velg butikken du er i. Velg alltid butikken, så prisene havner riktig.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Trykk på «$scanTags» og ta bilde av prisskiltene. Ta så mange bilder du vil, og trykk deretter «$done».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Kontroller prisene. Trykk «$verify» for å se på én pris, eller «$acceptAll» når alle prisene er tydelige.';
  }

  @override
  String get infoTagHeading => 'Ett prisskilt';

  @override
  String get infoTagBody =>
      'Fyll bildet med skiltet slik at pris og strekkode blir skarpe. Butikker som vises med strekkodesymbolet i butikklisten, trykker varens strekkode (UPC) på prisskiltet. For dem har skiltet alt som trengs, og du trenger ikke ta med varen. For andre butikker, ta med varen slik at strekkoden på den vises.';

  @override
  String get infoShelfHeading => 'Flere prisskilt';

  @override
  String get infoShelfBody =>
      'Ta bilde av en hel hylle på én gang. Hvert skilt blir en egen pris. Gå bakover til alle skiltene får plass, og hold telefonen stødig.';

  @override
  String get infoBarcodeHeading => 'Skanne en strekkode';

  @override
  String get infoBarcodeBody =>
      'Trengs bare i butikker uten strekkodesymbol, der prisskiltet ikke har varens strekkode. Skann strekkoden på emballasjen og hold den innenfor rammen.';

  @override
  String get infoTipsHeading => 'Greit å vite';

  @override
  String get infoTip1 =>
      'Bildene lagres på telefonen din og sendes når du har forbindelse.';

  @override
  String get infoTip2 => 'Uklare priser overlates til deg å se på.';

  @override
  String get utilUnderMinute => 'under 1 min';

  @override
  String utilMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String utilHours(int hours) {
    return '$hours t';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours t $minutes min';
  }

  @override
  String get privacyTitle => 'Personvern og vilkår';

  @override
  String get privacyWhoHeading => 'Hvem du er';

  @override
  String get privacyWhoBody =>
      'Vi ber ikke om navnet ditt, e-postadressen eller telefonnummeret, og det finnes ingen konto å logge på. Appen gir hver installasjon en tilfeldig ID, slik at serveren vet hvilke skanninger som kommer fra samme app. Ved ny installasjon lages en ny.';

  @override
  String get privacyKeepHeading => 'Hva vi lagrer';

  @override
  String get privacyKeepBody =>
      'For hver skanning: strekkodene, pris- og produktopplysningene, butikken, tidspunktet og din tilfeldige ID. Ut fra dette grupperer serveren også skanningene dine i økter, så den vet hvilke butikker den ID-en har skannet i, og når. Tekniske logger registrerer ID-en ved hver forespørsel. Når en telefon registrerer seg for første gang, lagrer serveren også internettadressen, for å oppdage massepåmeldinger. Adressen slettes etter 30 dager, eller med en gang du sletter dataene dine.';

  @override
  String get privacyNoAdsHeading => 'Ingen reklame, ingen sporing';

  @override
  String get privacyNoAdsBody =>
      'Det finnes ingen reklame, og vi legger ikke til egen analyse eller sporing. Appen leser aldri posisjonen din i bakgrunnen, og den slutter å sende skanninger mens den ikke er synlig.';

  @override
  String get privacyLocationHeading => 'Posisjon';

  @override
  String get privacyLocationBody =>
      'Posisjonen leses bare mens du bruker appen: når du åpner skjermen «Skann», starter en skanning eller velger eller legger til en butikk. Den brukes til å finne butikken du er i. Serveren får posisjonen din for å vise butikker i nærheten, og når du legger til en butikk, lagres den som butikkens posisjon. Skanninger lagres med butikken, ikke med posisjonen din. Telefonen husker butikker i nærheten, hvor du lette etter dem, og butikken du sist valgte, sammen med posisjonen din da.';

  @override
  String get privacyPhotosHeading => 'Bilder';

  @override
  String get privacyPhotosBody =>
      'Et bilde sendes bare når varen ikke allerede er kjent eller du ikke har bekreftet en pris. Serveren fjerner skjulte opplysninger, som hvor og når det ble tatt, og sletter det når etiketten er behandlet. En opprydding hver time sletter bilder som er eldre enn en time. Et bilde som venter på å bli sendt, blir liggende på telefonen til det er sendt eller du forkaster det. For at du skal kunne kontrollere en pris, beholder telefonen også en kopi til prisen er bekreftet, forkastet eller registrert, og ikke lenger enn 7 dager. For å lese etiketten kan serveren sende bildet til en ekstern KI-tjeneste, som har egne regler for hvor lenge den lagrer det. Fotografer hylleetiketter og varer, ikke mennesker.';

  @override
  String get privacyCompaniesHeading => 'Andre selskaper';

  @override
  String get privacyCompaniesBody =>
      'Strekkoder og tekst leses på telefonen din med Googles ML Kit. Google samler inn diagnostikk- og bruksdata fra det, som telefonmodellen din og hvor godt det virket, og kan sende dem når appen er lukket. Telefonens eget adresseoppslag, som drives av produsenten eller Google, brukes når du legger til en butikk. I en Walmart-butikk i USA kan telefonen åpne varens side på walmart.com for å finne strekkoden. Walmart ser da telefonens internettadresse, slik som når du blar på nettstedet deres.';

  @override
  String get privacyDeletingHeading => 'Slette dataene dine';

  @override
  String get privacyDeletingBody =>
      '«Slett mine data» på profilskjermen fjerner skanningene dine, øktene og den tilfeldige ID-en fra serveren og denne telefonen. Butikker og produktnavn du har lagt til, blir værende, uten noe som sier hvem som la dem til.';

  @override
  String get privacyContactHeading => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Spørsmål om denne teksten eller om data på serveren: cdavis@nullref.io. Vi kan ikke slå opp skanningene dine etter navn, fordi serveren ikke vet hva du heter. Bruk «Slett mine data» for å fjerne dem.';

  @override
  String get privacyTermsHeading => 'Bruksvilkår';

  @override
  String get privacyTermsBody =>
      'Priser du sender, kan vises til andre og brukes i prisstatistikk, uten ID-en din. Send bare det du selv har sett, og følg reglene i butikken du er i. Vi kan avvise oppføringer eller blokkere en app som sender falske eller misbrukende oppføringer. Prisene kommer fra kunder og kan være feil eller utdaterte, så ikke stol på dem.';

  @override
  String get privacyStoreDataHeading => 'Butikkdata';

  @override
  String get privacyStoreDataBody =>
      'Butikknavn og plasseringer inneholder data fra OpenStreetMap, © OpenStreetMap-bidragsytere, og fra Overture Maps.';

  @override
  String get meDeleteTitle => 'Slette dataene dine?';

  @override
  String get meDeleteMessage =>
      'Skanningene dine, øktene, nivåene og ID-en fjernes fra serveren, og skanninger som venter på denne telefonen, forkastes. Dette kan ikke angres.';

  @override
  String get meDeleteConfirm => 'Slett';

  @override
  String get meDeleted => 'Dataene dine er slettet.';

  @override
  String get meChangeIdTitle => 'Endre enhets-ID?';

  @override
  String get meChangeIdMessage =>
      'Dette er det samme som å opprette en ny konto. Du får en ny ID, og skanninger, økter og nivåer blir værende hos den gamle ID-en, som du ikke kan få tilbake. Du kan gjøre dette én gang per døgn.';

  @override
  String get meChangeIdConfirm => 'Endre ID';

  @override
  String get meIdChanged => 'Du har nå en ny enhets-ID.';

  @override
  String get meIdChangeLimited =>
      'Du kan endre ID-en én gang per døgn. Prøv igjen senere.';

  @override
  String meNothingDeleted(String reason) {
    return 'Ingenting ble slettet. $reason';
  }

  @override
  String get meAppBuild => 'Appversjon';

  @override
  String get meAppBuildCopied => 'Appversjonen er kopiert.';

  @override
  String get meServerBuild => 'Serverversjon';

  @override
  String get meServerBuildUnknown => 'ukjent';

  @override
  String get meServerBuildCopied => 'Serverversjonen er kopiert.';

  @override
  String get meScansSent => 'Sendte skanninger';

  @override
  String get meToCheck => 'Å sjekke';

  @override
  String get meAccepted => 'Godtatt';

  @override
  String get meBeingProcessed => 'Behandles';

  @override
  String get meDeleteData => 'Slett mine data';

  @override
  String get meHistory => 'Historikk';

  @override
  String get meAllowUploads => 'Tillat bildeopplasting';

  @override
  String get meAllowUploadsDetail =>
      'Av: bare bilder tatt med kameraet kan sendes. På: du kan også velge bilder fra galleriet.';

  @override
  String get meAdvanced => 'Avansert';

  @override
  String get meSentCaptures => 'Sendte registreringer';

  @override
  String get meDetails => 'Detaljer';

  @override
  String get meAnonymous => 'Anonym bidragsyter';

  @override
  String get meNoName => 'Verken navn eller e-postadresse lagres.';

  @override
  String get meSignedUp => 'Med siden';

  @override
  String get meDifferentProducts => 'Ulike produkter';

  @override
  String get meDifferentStores => 'Ulike butikker';

  @override
  String get meScansPerSession => 'Skanninger per økt';

  @override
  String get meTimeScanning => 'Tid brukt på skanning';

  @override
  String get meWaiting => 'Venter på denne telefonen';

  @override
  String get meDeviceId => 'Enhets-ID';

  @override
  String get sessionTitle => 'Skanneøkter';

  @override
  String get lookTitle => 'Utseende';

  @override
  String get lookTheme => 'Tema';

  @override
  String get lookLight => 'Lyst';

  @override
  String get lookDark => 'Mørkt';

  @override
  String get lookPhone => 'Telefon';

  @override
  String get lookPhoneNote =>
      '«Telefon» følger telefonens innstilling for lyst eller mørkt.';

  @override
  String get storeSentLater => 'Butikken sendes med den første prisen din.';

  @override
  String get storeRequired => 'Må fylles ut';

  @override
  String get storeAddTitle => 'Legg til butikk';

  @override
  String get storeReadingAddress => 'Leser adressen';

  @override
  String get storeName => 'Butikknavn';

  @override
  String get storeChain => 'Kjede (valgfritt)';

  @override
  String get storeCity => 'Sted';

  @override
  String get storeState => 'Fylke (valgfritt)';

  @override
  String get storeRegion => 'Region (valgfritt)';

  @override
  String get storeCountry => 'Landkode';

  @override
  String get storeCountryHelp => 'To bokstaver, for eksempel EE eller US';

  @override
  String get storeCountryError => 'To bokstaver';

  @override
  String get storeAddButton => 'Legg til';

  @override
  String get storePositionFailed => 'Kunne ikke finne posisjonen din.';

  @override
  String get storeLoadFailed => 'Kunne ikke laste butikker.';

  @override
  String storeSeenBefore(String city) {
    return '$city · sett her før';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · lagt til på denne telefonen';
  }

  @override
  String get storeWithin => 'Innen';

  @override
  String get storeOpenSettings => 'Innstillinger';

  @override
  String get storeFinding => 'Finner butikker i nærheten';

  @override
  String storeNoNameMatch(String distance) {
    return 'Ingen butikk med det navnet innen $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Ingen butikk er kjent innen $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'Ingen butikk fra tidligere besøk er i nærheten.';

  @override
  String get productReadFailed => 'Kunne ikke lese produktene.';

  @override
  String get productScan => 'Skann et produkt';

  @override
  String get productUnknown =>
      'Ingen har registrert dette produktet ennå. Skann prislappen under Skann for å legge inn den første prisen.';

  @override
  String get productLookupFailed =>
      'Kunne ikke slå opp produktet. Sjekk dekningen.';

  @override
  String get productLookingUp => 'Slår opp...';

  @override
  String get productTitle => 'Produkter';

  @override
  String get productTrends => 'Trender';

  @override
  String get productSearch => 'Produktnavn eller UPC';

  @override
  String get productNoneFound => 'Fant ingen produkter.';

  @override
  String get productLoadMore => 'Vis flere';

  @override
  String get productListUpdating => 'Oppdaterer produktlisten på telefonen...';

  @override
  String get productListMissing => 'Produktlisten er ikke på telefonen ennå.';

  @override
  String get productListProgress => 'Oppdaterer produktlisten';

  @override
  String productListFailed(String error) {
    return 'Kunne ikke oppdatere produktlisten. $error';
  }

  @override
  String get trendReadPricesFailed => 'Kunne ikke lese prisene.';

  @override
  String get trendReadFailed => 'Kunne ikke lese pristrenden.';

  @override
  String get trendTitle => 'Priser';

  @override
  String get trendNoPrices =>
      'Ingen priser er registrert for dette produktet ennå. Skann prislappen under Skann for å legge inn den første.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · typisk pris';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency per $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Fra $low til $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser',
      one: '1 pris',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores butikker',
      one: '1 butikk',
    );
    return '$_temp0 fra $_temp1, sist $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bare $count priser så langt, så ta dette med forsiktighet.',
      one: 'Bare én pris så langt, så den er kanskje ikke typisk.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Disse prisene er $days dager gamle.',
      one: 'Disse prisene er 1 dag gamle.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser',
      one: '1 pris',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Etter region, per $unit';
  }

  @override
  String get trendWholeCountry => 'Hele landet';

  @override
  String get trendNoPricesHere => 'Ingen priser her ennå.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'En trend krever priser fra to ulike måneder. Så langt finnes bare $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Medianpris per $unit etter måned, fra $first til $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser',
      one: '1 pris',
    );
    return '$_temp0 · pakning $size $unit';
  }

  @override
  String get trendPackSmaller => 'Pakningen har blitt mindre.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area over tid, per $unit';
  }

  @override
  String get trendMineFailed => 'Kunne ikke lese prisene dine.';

  @override
  String get trendNothingToCompare =>
      'Ingenting å sammenligne ennå. Et produkt vises her når det har priser fra to ulike måneder.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Medianendring i enhetspris for $count produkter du har skannet',
      one: 'Endring i enhetspris på det 1 produktet du har skannet',
    );
    return '$_temp0';
  }

  @override
  String trendItemPrices(
    String first,
    String latest,
    String currency,
    String unit,
  ) {
    return '$first til $latest $currency per $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first til $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skanninger',
      one: '1 skanning',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count skanninger som fortsatt er på telefonen, er ikke talt med ennå.',
      one:
          '$count skanning som fortsatt er på telefonen, er ikke talt med ennå.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Ingen skanneøkter ennå.';

  @override
  String get sessionLoadMore => 'Vis flere';

  @override
  String get sentFilterTooltip => 'Filtrer etter status';

  @override
  String get sentFilterAll => 'Alle';

  @override
  String get sentLegend => 'Tegnforklaring';

  @override
  String get sentNothing => 'Ingenting er sendt ennå.';

  @override
  String get sentLoadMore => 'Vis flere';

  @override
  String get scanTitle => 'Skann strekkoden';

  @override
  String get scanBadRead =>
      'Strekkoden ble ikke lest riktig. Fortsett å prøve.';

  @override
  String get scanShopCode =>
      'Det er butikkens egen kode, ikke produktets strekkode.';

  @override
  String get scanHold => 'Hold strekkoden inne i rammen.';

  @override
  String get scanSkip => 'Hopp over';

  @override
  String get scanNoCamera =>
      'Kameraet er ikke tilgjengelig. Gi tilgang til kameraet i appinnstillingene.';

  @override
  String get scanTorch => 'Lommelykt';

  @override
  String get awardNoLevel => 'Ingen nivå ennå';

  @override
  String get awardProgressLabel => 'Fremgang mot neste nivå';

  @override
  String get awardTop => 'Du har nådd det høyeste nivået.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skanninger',
      one: '1 skanning',
    );
    return '$scans av $_temp0. $remaining igjen til $level.';
  }

  @override
  String get awardEarned => 'Oppnådd';

  @override
  String get awardNotEarned => 'Ikke oppnådd ennå';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skanninger',
      one: '1 skanning',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Vinduskikker';

  @override
  String get awardBargainHunter => 'Tilbudsjeger';

  @override
  String get awardPriceSleuth => 'Prisdetektiv';

  @override
  String get awardMarketWatcher => 'Markedsvokter';

  @override
  String get awardInflationOracle => 'Inflasjonsorakel';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uker på rad',
      one: '1 uke på rad',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Fremgang mot ukesmålet';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ukesmålet nådd: $count skanninger.',
      one: 'Ukesmålet nådd: 1 skanning.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skanninger',
      one: '1 skanning',
    );
    return '$done av $_temp0 denne uken.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Feilsøkingsversjon: server $server';
  }

  @override
  String get meServerLocal => 'Lokal';

  @override
  String get meServerProduction => 'Produksjon';

  @override
  String get meServerAddressInvalid =>
      'Serveradressen i denne versjonen er ikke gyldig.';

  @override
  String get meServerAddressInsecure =>
      'Denne versjonen krever en sikker (https) serveradresse.';

  @override
  String get serverPhotoPurged =>
      'Bildet ble fjernet før det kunne leses. Fyll inn opplysningene og send det på nytt.';

  @override
  String get serverGaveUp =>
      'Prisen kunne ikke leses. Rett den og send på nytt.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Strekkoden på lappen hører til en annen vare.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'I denne kjeden brukes lappens strekkode allerede for en annen vare.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'I denne butikken brukes lappens strekkode allerede for en annen vare.';

  @override
  String get serverNoBarcode =>
      'Ingen strekkode ble skannet eller lest fra bildet.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Strekkoden på lappen ($tag) og på varen ($product) er forskjellige. Hvilken er riktig?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code er ikke en gyldig strekkode.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code er ikke en varestrekkode. Skann den på varen.';
  }

  @override
  String get serverNoPrice =>
      'Ingen pris ble skrevet inn eller lest fra lappen.';

  @override
  String get serverPriceNotPositive => 'Prisen må være høyere enn 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Prisen du skrev inn, $typed, er ulik prisen på lappen, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Ingen valuta ble skrevet inn eller lest fra lappen.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency er ikke en kjent valutakode.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Valutaen er $currency, men prisene i denne butikken er i $local.';
  }

  @override
  String get serverNeedsName => 'Et nytt produkt trenger et navn.';

  @override
  String get serverNeedsSize => 'Et nytt produkt trenger en størrelse.';

  @override
  String get serverSizeNotPositive => 'Størrelsen må være større enn 0.';

  @override
  String get serverNeedsUnit => 'Et nytt produkt trenger en enhet.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilo',
      'litre': 'per liter',
      'piece': 'per stk',
      'other': 'per enhet',
    });
    return 'Dette er langt fra den vanlige prisen på omtrent $median $currency $_temp0. Sjekk det, og send på nytt hvis det stemmer.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'per kilo',
      'litre': 'per liter',
      'piece': 'per stk',
      'other': 'per enhet',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'i kilo',
      'litre': 'i liter',
      'piece': 'i stykk',
      'other': 'i en annen enhet',
    });
    return 'Enhetsprisen på lappen er $_temp0, men størrelsen er oppgitt $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilo',
      'litre': 'per liter',
      'piece': 'per stk',
      'other': 'per enhet',
    });
    return 'Pris delt på størrelse blir $actual $_temp0, men på lappen står det $printed.';
  }

  @override
  String get meLanguage => 'Språk';

  @override
  String get camWhere => 'Hvor er du?';

  @override
  String get camStripStore => 'Butikk';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Sjekk';

  @override
  String get meAutoVerify => 'Bekreft automatisk';

  @override
  String get meAutoVerifyDetail =>
      'Av: du sjekker hver pris før den lagres. På: tydelig leste priser lagres uten å spørre; alt uklart venter fortsatt på deg.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser lagret',
      one: '$count pris lagret',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Oppdatering kreves';

  @override
  String get updateBody =>
      'Denne versjonen av appen er for gammel for de nyeste prisene. Oppdater den.';

  @override
  String get updateButton => 'Oppdater';

  @override
  String get updateCheckAgain => 'Sjekk igjen';

  @override
  String get updateOffer => 'En nyere versjon av appen er tilgjengelig.';

  @override
  String get updateLater => 'Senere';

  @override
  String get meSimulateOldApp => 'Vis oppdateringsskjermen';

  @override
  String get trendsFailed => 'Kunne ikke laste trendene.';

  @override
  String get trendsIndexTitle => 'Hvor mye har prisene steget?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Måneder sammenlignet: $months';
  }

  @override
  String get trendsYear => '12 måneder';

  @override
  String get trendsEverything => 'Alt';

  @override
  String get trendsAllProducts => 'Alle varer';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Første måned er 100. Trykk på linjen for å se en måned.';

  @override
  String get trendsMoversTitle => 'Største endringer på ett år';

  @override
  String get trendsRose => 'Stiger mest';

  @override
  String get trendsFell => 'Faller mest';

  @override
  String get trendsNoFallers => 'Ingen priser har falt.';

  @override
  String get trendsShrinkTitle => 'Mindre pakninger';

  @override
  String trendsShrinkCount(int count) {
    return 'Varer som har blitt mindre i år: $count';
  }

  @override
  String get trendsShrinkNone => 'Ingen mindre pakninger funnet.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Hyllepris $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change per $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Butikker: $count';
  }

  @override
  String get trendsShowAll => 'Vis alle';

  @override
  String get trendsChainsTitle => 'Hvilke kjeder er billigst?';

  @override
  String get trendsChainsHint =>
      'Sammenlignet med vanlig pris på de samme varene, siste 6 måneder.';

  @override
  String trendsCheaper(String size) {
    return '$size billigere';
  }

  @override
  String trendsDearer(String size) {
    return '$size dyrere';
  }

  @override
  String get trendsTypical => 'Vanlig';

  @override
  String get trendsSalesTitle => 'Hvor ofte er det tilbud?';

  @override
  String get trendsNotEnough =>
      'Ikke nok priser ennå. Legg til flere for å hjelpe.';

  @override
  String get trendsMine => 'Mine skanninger';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Priser: $prices · Varer: $products · Butikker: $stores';
  }

  @override
  String get catDairy => 'Meieri';

  @override
  String get catBakery => 'Bakervarer';

  @override
  String get catMeat => 'Kjøtt og fisk';

  @override
  String get catPantry => 'Tørrvarer';

  @override
  String get catFrozen => 'Frysevarer';

  @override
  String get catDrinks => 'Drikke';

  @override
  String get catSnacks => 'Snacks';

  @override
  String get catHousehold => 'Husholdning';

  @override
  String get catPersonal => 'Personlig pleie';

  @override
  String get catBaby => 'Baby og kjæledyr';

  @override
  String get catOther => 'Annet';

  @override
  String get meDistanceUnits => 'Avstandsenhet';

  @override
  String get meKilometres => 'Kilometer';

  @override
  String get meMiles => 'Miles (engelske)';

  @override
  String distanceM(String value) {
    return '$value m';
  }

  @override
  String distanceKm(String value) {
    return '$value km';
  }

  @override
  String distanceMi(String value) {
    return '$value mi';
  }

  @override
  String distanceFt(String value) {
    return '$value ft';
  }

  @override
  String checkAllDone(String saved) {
    return 'Alt ferdig. $saved.';
  }

  @override
  String get checkBackToScan => 'Tilbake til skanning';

  @override
  String get goalTitle => 'Målet vårt';

  @override
  String get goalOpenHeading => 'En åpen oversikt over hva ting faktisk koster';

  @override
  String get goalOpenBody =>
      'Price Scout skal i fellesskap bygge en samling av ekte hyllepriser, samlet inn av folk som deg, én prislapp om gangen. Den er uavhengig av alle myndigheter og selskaper.';

  @override
  String get goalIndependentBody =>
      'Offisielle inflasjonstall kommer fra myndigheter og store organisasjoner, og de kan være trege, utjevnet eller vanskelige å kontrollere. Vi mener alle bør kunne se hva prisene faktisk gjør.';

  @override
  String get goalHowHeading => 'Slik virker det';

  @override
  String get goalHowBody =>
      'Hver pris du skanner legger en liten brikke til et felles bilde. Over tid viser brikkene hvordan prisen på samme vare endrer seg, butikk for butikk og måned for måned.';

  @override
  String get goalAheadHeading => 'Hvor vi skal';

  @override
  String get goalAheadWorld => 'Samle inn priser fra hele verden.';

  @override
  String get goalAheadCompare =>
      'Sammenligne samme selskaps varer mellom regioner og land.';

  @override
  String get goalAheadMonitor =>
      'Følge inflasjon og krympflasjon over tid, med verktøy alle kan bruke.';

  @override
  String get goalClosing =>
      'Vi vil samle inn så lite data om deg som mulig. Under Personvern står nøyaktig hva vi beholder.';

  @override
  String get storeTagBarcode => 'Prislappene viser produktstrekkoden';

  @override
  String get detailTitle => 'Produktdetaljer';

  @override
  String get detailBrand => 'Merke';

  @override
  String get detailBarcode => 'Strekkode';

  @override
  String get detailShopCode => 'Butikkode';

  @override
  String get detailGrade => 'Klasse';

  @override
  String get detailLowest => 'Laveste';

  @override
  String get detailHighest => 'Høyeste';

  @override
  String get detailLatest => 'Siste pris';

  @override
  String get detailStores => 'Butikker';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Omtrent $price $currency for $size';
  }

  @override
  String get detailRegularOnly =>
      'Vanlige priser fra de siste 180 dagene. Tilbuds- og kortpriser telles ikke.';

  @override
  String detailSince(String change, String month) {
    return '$change siden $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Søkte gjennom de siste $count lagrede prisene dine.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Enhetspris på etiketten: $price';
  }

  @override
  String get storeWhichOne => 'Hvilken butikk er du i?';

  @override
  String get storeNoneOfThese => 'Ingen av disse';

  @override
  String get offlineBanner =>
      'Får ikke kontakt. Skanninger lagres og sendes senere.';

  @override
  String offlineWaiting(int count) {
    return 'Venter på sending: $count';
  }

  @override
  String get meDebugging => 'Feilsøking';

  @override
  String get meDebuggingDetail =>
      'Ekstra verktøy for å undersøke problemer med appen.';

  @override
  String get fixSavePhoto => 'Lagre bildet på telefonen';

  @override
  String get fixPhotoSaved => 'Bildet er lagret i Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Bildet kunne ikke lagres.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency for $size';
  }

  @override
  String get messagesTitle => 'Meldinger';

  @override
  String get messagesIntro =>
      'Skriv til oss om et problem eller en idé. Svarene våre vises her. Appen ser etter svar når den starter og én gang i timen mens den er åpen.';

  @override
  String get messagesEmpty => 'Ingen meldinger ennå.';

  @override
  String get messagesHint => 'Meldingen din';

  @override
  String get messagesSend => 'Send';

  @override
  String get messagesYou => 'Du';

  @override
  String get messagesNew => 'Ny';

  @override
  String get messagesLimited =>
      'Du har sendt mange meldinger i dag. Vent på svar.';

  @override
  String get messagesSendFailed =>
      'Meldingen ble ikke sendt. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get privacyMessagesHeading => 'Meldinger til oss';

  @override
  String get privacyMessagesBody =>
      'Hvis du skriver til oss fra profilskjermen, lagrer vi meldingen din og svaret vårt sammen med den tilfeldige ID-en din, slik at vi kan svare deg. Ikke skriv navnet ditt, kontaktopplysninger eller noe privat i en melding. Bare vi kan lese dem; de vises aldri for andre. Vi lagrer dem til du sletter dataene dine.';
}
