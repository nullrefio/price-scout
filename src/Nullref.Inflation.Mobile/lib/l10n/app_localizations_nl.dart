// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonDiscard => 'Weggooien';

  @override
  String get commonKeep => 'Bewaren';

  @override
  String get commonDone => 'Klaar';

  @override
  String get commonTryAgain => 'Opnieuw';

  @override
  String get commonVerify => 'Bevestigen';

  @override
  String get commonEdit => 'Bewerken';

  @override
  String get commonChange => 'Wijzigen';

  @override
  String get commonGotIt => 'Begrepen';

  @override
  String get commonTakePhoto => 'Scan prijs';

  @override
  String get fixNoTagNumber =>
      'Er is geen barcodenummer van het prijskaartje gelezen.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Het nummer $code op het kaartje is geen volledige streepjescode en wordt niet gebruikt.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Het nummer $code op het kaartje is van de winkel zelf, geen productstreepjescode.';
  }

  @override
  String get fixCouldNotDiscard => 'Weggooien is niet gelukt.';

  @override
  String get fixCouldNotRead => 'Deze prijs kon niet worden geladen.';

  @override
  String get fixScanTitle => 'Scan de productbarcode';

  @override
  String fixUseShelfCode(String code) {
    return 'Zelfde als op het kaartje: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'De streepjescodes op kaartje en product verschillen. Welke klopt?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Kaartje: $tag\nProduct: $product';
  }

  @override
  String get fixUseTagCode => 'Code van kaartje';

  @override
  String get fixUseProductCode => 'Code van product';

  @override
  String get fixDecodedFromPhoto => 'Van de foto gelezen';

  @override
  String get fixReadFromDigits => 'Gelezen van de gedrukte cijfers';

  @override
  String get fixFromTag => 'Van het prijskaartje';

  @override
  String get fixCopiedFromShelf => 'Overgenomen van het prijskaartje';

  @override
  String get fixScannedFromProduct => 'Van het product gescand';

  @override
  String get fixScanToVerify =>
      'Scan de barcode van het product om deze prijs te bevestigen.';

  @override
  String get fixAlreadySent => 'Deze prijs is al verzonden.';

  @override
  String get fixCouldNotSave => 'Opslaan is niet gelukt.';

  @override
  String get fixTitleVerify => 'Prijs bevestigen';

  @override
  String get fixTitleEditBarcodes => 'Barcodes bewerken';

  @override
  String fixNextOf(int total, int position) {
    return 'Volgende: $position van $total';
  }

  @override
  String get fixSaveChanges => 'Opslaan';

  @override
  String get fixPhotoLabel => 'Foto van het prijskaartje';

  @override
  String get fixPhotoError => 'De foto kan niet worden getoond.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count velden controleren',
      one: '1 veld controleren',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Deze prijs kan niet meer worden gewijzigd.';

  @override
  String fixPhotoTaken(String time) {
    return 'Foto gemaakt: $time';
  }

  @override
  String get fixShelfCodeLabel => 'Streepjescode op kaartje';

  @override
  String get fixProductBarcodeLabel => 'Streepjescode op product';

  @override
  String get fixBarcodesMatch =>
      'Barcodes van kaartje en verpakking komen overeen';

  @override
  String get fixNoProductCode =>
      'Geen productbarcode gelezen. Scan die op het product.';

  @override
  String get fixScanProductButton => 'Productbarcode scannen';

  @override
  String get fixCardLabelPhoto => 'Foto van kaartje';

  @override
  String get chipWaiting => 'Wacht op upload';

  @override
  String get chipUploading => 'Uploaden...';

  @override
  String get chipUploadRefused => 'Upload geweigerd';

  @override
  String get modelStatusUnknown => 'Onbekend';

  @override
  String get modelStatusPending => 'In verwerking';

  @override
  String get modelStatusAccepted => 'Geaccepteerd';

  @override
  String get modelStatusNeedsReview => 'Gegevens nodig';

  @override
  String get modelStatusRejected => 'Afgewezen';

  @override
  String get modelStatusAwaitingVerification => 'Te bevestigen';

  @override
  String get modelPriceTypeUnknown => 'Onbekend';

  @override
  String get modelPriceTypeRegular => 'Normaal';

  @override
  String get modelPriceTypePromotion => 'Aanbieding';

  @override
  String get modelPriceTypeLoyalty => 'Klantenkaart';

  @override
  String tagSale(String now, String regular) {
    return 'Aanbieding: $now (normaal $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Datum op kaartje: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Actie: $count voor $total ($each per stuk). Los kan de prijs hoger zijn.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Prijs geldig tot en met $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Op het kaartje: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Mogelijk deze streepjescode: $code';
  }

  @override
  String get tagUseThisCode => 'Deze streepjescode gebruiken';

  @override
  String get tagDiffers =>
      'Deze barcode wijkt af van het nummer op het kaartje.';

  @override
  String tagProbably(String name) {
    return 'Waarschijnlijk: $name';
  }

  @override
  String get tagUseThis => 'Gebruiken';

  @override
  String get entryMarkConfident => 'Van de foto gelezen';

  @override
  String get entryMarkCheck => 'Controleren';

  @override
  String get entryMarkNotRead => 'Niet gelezen';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Controleren. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Niet gelezen. $note';
  }

  @override
  String get entryAddDeposit => 'Statiegeld erbij';

  @override
  String get entryDeposit => 'Statiegeld';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Aan de kassa: $total $currency';
  }

  @override
  String get entryPrice => 'Prijs';

  @override
  String get entryCurrency => 'Valuta';

  @override
  String get entryUnitPrice => 'Eenheidsprijs op het kaartje (optioneel)';

  @override
  String get entryProductName => 'Productnaam';

  @override
  String get entryRequired => 'Verplicht';

  @override
  String get entryEnglishName => 'Engelse naam';

  @override
  String get entryEnglishNameOptional => 'Engelse naam (optioneel)';

  @override
  String get entryBrand => 'Merk (optioneel)';

  @override
  String get entrySize => 'Inhoud';

  @override
  String get entryUnit => 'Eenheid';

  @override
  String get entryBadBarcode =>
      'Geen geldige barcode. Controleer de cijfers of maak het veld leeg.';

  @override
  String get entryShopCode =>
      'Dit is een eigen code van de winkel, geen productbarcode. Scan die op het product.';

  @override
  String get entryUnknownCurrency => 'Onbekende code';

  @override
  String get entryEnterPrice => 'Vul de prijs in';

  @override
  String entryNoDecimals(String currency) {
    return '$currency heeft geen decimalen. Typ alleen cijfers.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Typ een prijs met maximaal $decimals decimalen',
      one: 'Typ een prijs met maximaal 1 decimaal',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Typ het statiegeld zoals gedrukt';

  @override
  String get entryEnterSize => 'Vul de inhoud in';

  @override
  String get entryDigitsOnly =>
      'Typ alleen cijfers, zonder scheidingstekens voor duizendtallen';

  @override
  String get entryPickUnit => 'Kies een eenheid';

  @override
  String get entryUnitPriceAsPrinted => 'Typ de eenheidsprijs zoals gedrukt';

  @override
  String get camStepStore => 'Kies je winkel';

  @override
  String get camStepPhotograph => 'Scan prijskaartjes';

  @override
  String get camStepCheck => 'Controleer de prijzen';

  @override
  String get camChooseFromGallery => 'Kies uit galerij';

  @override
  String get camCheckLink => 'Controleren →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count niet verzonden',
      one: '$count niet verzonden',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'De galerij kon niet worden geopend.';

  @override
  String get camNotAPicture =>
      'Dat bestand kon niet als afbeelding worden gelezen.';

  @override
  String get camCameraUnavailable =>
      'De camera kan niet worden gebruikt. Controleer de toestemming in de instellingen.';

  @override
  String get camPhotoFailed => 'De foto kon niet worden gemaakt.';

  @override
  String get camSaveFailed =>
      'Opslaan op deze telefoon is niet gelukt. Controleer de vrije ruimte.';

  @override
  String get camAlreadySent => 'Die is al verzonden.';

  @override
  String get camHintPoint => 'Richt op de prijskaartjes en tik op Scan prijs.';

  @override
  String get camHintShelf => 'Eén kaartje of een heel schap, allebei kan.';

  @override
  String get camHintDone =>
      'Tik op Klaar als je klaar bent en controleer dan de prijzen.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s',
      one: '1 foto',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerij';

  @override
  String get camUndoLast => 'Ongedaan';

  @override
  String get checkTitle => 'Prijzen controleren';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijzen te controleren',
      one: '1 prijs te controleren',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count worden nog verzonden.',
      one: '$count wordt nog verzonden.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Bevestigen mislukt, trek omlaag en probeer opnieuw:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Bevestigen mislukt:\n$names';
  }

  @override
  String get checkNoPrice => 'Geen prijs';

  @override
  String get checkNeedsBarcode => 'Productbarcode nodig';

  @override
  String get checkBarcodesDiffer => 'Barcodes verschillen';

  @override
  String get checkNeedsLook => 'Even bekijken';

  @override
  String checkProcessingHeading(int count) {
    return 'Nog niet klaar ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Foto gemaakt om $time';
  }

  @override
  String get checkPhotoSending =>
      'Wordt verzonden. Je kunt de prijs later controleren.';

  @override
  String get checkPhotoProcessing =>
      'Wordt verwerkt. Je kunt de prijs later controleren.';

  @override
  String get checkNothing =>
      'Nog niets te controleren. Foto\'s worden na het verzenden gelezen; trek omlaag om opnieuw te kijken.';

  @override
  String checkNeedHeading(int count) {
    return 'Even bekijken ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Prijsafwijking ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Komt niet overeen met de eenheidsprijs op het label';

  @override
  String get checkDismissAll => 'Alles negeren';

  @override
  String checkDismissTitle(int count) {
    return 'Alles negeren ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Niets hiervan is vastgelegd. Negeren verwijdert deze prijzen en hun foto\'s definitief.';

  @override
  String checkDismissFailed(String names) {
    return 'Negeren is mislukt:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Klaar ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Bekijk $count';
  }

  @override
  String get checkAcceptAll => 'Alles accepteren';

  @override
  String checkAcceptAllCount(int count) {
    return 'Alles accepteren ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Bekijk ze eerst stuk voor stuk: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return '$count geaccepteerd';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moet je bekijken',
      one: '$count moet je bekijken',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mislukt',
      one: '$count mislukt',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijzen accepteren?',
      one: '1 prijs accepteren?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blijven in de lijst: $why.',
      one: '$count blijft in de lijst: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Accepteer $count';
  }

  @override
  String get checkDiscardTitle => 'Deze prijs weggooien?';

  @override
  String get checkDiscardMessage =>
      'Hij is niet geregistreerd. Weggooien verwijdert hem en de foto voorgoed.';

  @override
  String get checkFlagNotReady => 'niet klaar';

  @override
  String get checkFlagProductBarcode => 'productbarcode nodig';

  @override
  String get checkFlagBarcodesDiffer => 'barcodes verschillen';

  @override
  String get checkFlagNoPrice => 'geen prijs';

  @override
  String get checkFlagNoCurrency => 'geen valuta';

  @override
  String get checkFlagNoName => 'geen naam';

  @override
  String get checkFlagNoSize => 'geen inhoud';

  @override
  String get checkFlagPrice => 'prijs controleren';

  @override
  String get checkFlagCurrency => 'valuta controleren';

  @override
  String get checkFlagDeposit => 'statiegeld controleren';

  @override
  String get checkFlagSize => 'inhoud controleren';

  @override
  String get checkFlagUnit => 'eenheid controleren';

  @override
  String get checkFlagName => 'naam controleren';

  @override
  String get checkFlagSaleDate => 'actiedatum controleren';

  @override
  String get checkFlagReview => 'even controleren';

  @override
  String get historyTitle => 'Geschiedenis';

  @override
  String get historyFilterToCheck => 'Te controleren';

  @override
  String get historyFilterInProgress => 'Bezig';

  @override
  String get historyFilterProblems => 'Problemen';

  @override
  String get historyFilterAll => 'Alle';

  @override
  String get historyReadFailed => 'Je prijzen konden niet worden gelezen.';

  @override
  String get historyDiscardMessage =>
      'Het is nog niet verstuurd. Weggooien verwijdert het en de foto voorgoed van deze telefoon.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count opgeslagen prijzen op deze telefoon konden niet worden gelezen.',
      one: '$count opgeslagen prijs op deze telefoon kon niet worden gelezen.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Te controleren ($count)';
  }

  @override
  String get historyYourPrices => 'Jouw prijzen';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemen',
      one: '1 probleem',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bezig',
      one: '$count bezig',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Nog niets hier.';

  @override
  String get historyLoadMore => 'Meer laden';

  @override
  String get historyFilterTooltip => 'Filteren op status';

  @override
  String get historyLabelPhoto => 'Foto van kaartje';

  @override
  String get historyRetryNow => 'Nu opnieuw';

  @override
  String get netBadSignIn =>
      'Aanmelden is niet gelukt. Probeer het over een minuut opnieuw.';

  @override
  String get netUnexpectedReply =>
      'Er ging iets mis. Probeer het over een minuut opnieuw.';

  @override
  String get netTimeout => 'Dit duurde te lang. Probeer opnieuw.';

  @override
  String get netUnreachable =>
      'Geen verbinding. Controleer je bereik en probeer opnieuw.';

  @override
  String get netRequestFailed =>
      'Er ging iets mis. Probeer het over een minuut opnieuw.';

  @override
  String get netServerProblem =>
      'Er ging iets mis. Probeer het over een minuut opnieuw.';

  @override
  String get netPhotoMissing => 'De foto bij deze prijs ontbreekt.';

  @override
  String get netUploadFailed => 'De upload is mislukt.';

  @override
  String get netCatalogFailed => 'De productlijst kon niet worden bijgewerkt.';

  @override
  String get netLocationOff => 'Locatie staat uit.';

  @override
  String get netLocationNeeded =>
      'Toestemming voor locatie is nodig om de winkel te vinden waar je bent.';

  @override
  String get netLocationBlocked =>
      'Toestemming voor locatie is geblokkeerd. Sta die toe in de app-instellingen.';

  @override
  String get netLocationApproximate =>
      'Alleen de locatie bij benadering is toegestaan. Zet precieze locatie aan in de app-instellingen.';

  @override
  String get netLocationNoFix =>
      'Je positie kon niet worden bepaald. Ga bij een raam staan en probeer het opnieuw.';

  @override
  String get listUnnamedItem => 'Naamloos item';

  @override
  String get listLoading => 'Laden';

  @override
  String get listRetry => 'Opnieuw';

  @override
  String get listNavAdd => 'Scannen';

  @override
  String get listNavProducts => 'Producten';

  @override
  String get listNavMe => 'Profiel';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Zo werkt het';

  @override
  String get infoStepsHeading => 'Prijzen scannen, stap voor stap';

  @override
  String infoStep1(String scanTab) {
    return 'Open het tabblad ‘$scanTab’ en kies de winkel waar je bent. Kies altijd de winkel, zodat prijzen bij de juiste winkel terechtkomen.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Tik op ‘$scanTags’ en fotografeer de prijskaartjes. Maak zoveel foto’s als je wilt en tik dan op ‘$done’.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Controleer de prijzen. Tik op ‘$verify’ om één prijs te bekijken, of op ‘$acceptAll’ als alle prijzen duidelijk leesbaar zijn.';
  }

  @override
  String get infoTagHeading => 'Eén prijskaartje';

  @override
  String get infoTagBody =>
      'Vul het beeld met het kaartje zodat prijs en streepjescode scherp zijn. Winkels die in de winkellijst met het streepjescodesymbool staan, printen de streepjescode (UPC) van het product op het prijskaartje. Daar staat alles wat nodig is op het kaartje en hoef je het product niet mee te nemen. Neem bij andere winkels het product wel mee zodat de code daarop zichtbaar is.';

  @override
  String get infoShelfHeading => 'Meerdere prijskaartjes';

  @override
  String get infoShelfBody =>
      'Fotografeer in één keer een heel schap. Elk kaartje wordt een eigen prijs. Ga zover achteruit dat alle kaartjes passen en houd je telefoon stil.';

  @override
  String get infoBarcodeHeading => 'Een streepjescode scannen';

  @override
  String get infoBarcodeBody =>
      'Alleen nodig in winkels zonder streepjescodesymbool, waar het prijskaartje de streepjescode van het product mist. Scan de streepjescode op de verpakking en houd hem binnen het kader.';

  @override
  String get infoTipsHeading => 'Goed om te weten';

  @override
  String get infoTip1 =>
      'Foto’s blijven op je telefoon en worden verstuurd zodra er verbinding is.';

  @override
  String get infoTip2 =>
      'Onduidelijke prijzen blijven voor jou liggen om te bekijken.';

  @override
  String get utilUnderMinute => 'minder dan 1 min';

  @override
  String utilMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String utilHours(int hours) {
    return '$hours u';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String get privacyTitle => 'Privacy en voorwaarden';

  @override
  String get privacyWhoHeading => 'Wie je bent';

  @override
  String get privacyWhoBody =>
      'We vragen niet om je naam, e-mailadres of telefoonnummer, en er is geen account om op in te loggen. De app geeft elke installatie een willekeurig ID, zodat de server weet welke scans van dezelfde app komen. Bij opnieuw installeren wordt een nieuw ID gemaakt.';

  @override
  String get privacyKeepHeading => 'Wat we bewaren';

  @override
  String get privacyKeepBody =>
      'Bij elke scan: de barcodes, prijs- en productgegevens, de winkel, de tijd en je willekeurige ID. Hiermee groepeert de server je scans ook in sessies, dus hij weet in welke winkels dat ID heeft gescand, en wanneer. Technische logboeken leggen het ID vast bij elk verzoek. Wanneer een telefoon zich voor het eerst registreert, slaat de server ook het internetadres op, om massale aanmeldingen op te merken. Het adres wordt na 30 dagen verwijderd, of meteen als je je gegevens verwijdert.';

  @override
  String get privacyNoAdsHeading => 'Geen reclame, geen tracking';

  @override
  String get privacyNoAdsBody =>
      'Er is geen reclame, en we voegen zelf geen analyse of tracking toe. De app leest je locatie nooit op de achtergrond en stopt met het verzenden van scans zolang hij niet in beeld is.';

  @override
  String get privacyLocationHeading => 'Locatie';

  @override
  String get privacyLocationBody =>
      'Je locatie wordt alleen gelezen terwijl je de app gebruikt: wanneer je het scherm ‘Scannen’ opent, een scan start of een winkel kiest of toevoegt. Ze wordt gebruikt om de winkel te vinden waar je bent. De server krijgt je positie om winkels in de buurt te tonen, en als je een winkel toevoegt, wordt ze opgeslagen als de locatie van die winkel. Scans worden opgeslagen met de winkel, niet met je positie. De telefoon onthoudt winkels in de buurt, waar je ernaar hebt gezocht, en de laatst gekozen winkel met je positie op dat moment.';

  @override
  String get privacyPhotosHeading => 'Foto\'s';

  @override
  String get privacyPhotosBody =>
      'Een foto wordt alleen verzonden als het product nog niet bekend is of als je geen prijs hebt bevestigd. De server verwijdert verborgen gegevens, zoals waar en wanneer hij is genomen, en wist de foto zodra het etiket is verwerkt. Een opschoning elk uur wist elke foto die ouder is dan een uur. Een foto die nog verzonden moet worden, blijft op je telefoon tot hij is verzonden of je hem weggooit. Zodat je een prijs kunt controleren, bewaart je telefoon ook een kopie tot de prijs is gecontroleerd, verworpen of vastgelegd, en niet langer dan 7 dagen. Om het etiket te lezen kan de server de foto naar een externe AI-dienst sturen, die eigen bewaarregels heeft. Fotografeer schapkaartjes en producten, geen mensen.';

  @override
  String get privacyCompaniesHeading => 'Andere bedrijven';

  @override
  String get privacyCompaniesBody =>
      'Barcodes en tekst worden op je telefoon gelezen met ML Kit van Google. Google verzamelt er diagnostische en gebruiksgegevens mee, zoals je telefoonmodel en hoe goed het werkte, en kan die verzenden wanneer de app gesloten is. Als je een winkel toevoegt, wordt de eigen adresopzoeking van je telefoon gebruikt, die door de fabrikant of Google wordt verzorgd. In een Walmart in de VS kan je telefoon de pagina van een artikel op walmart.com openen om de barcode te vinden. Walmart ziet dan het internetadres van je telefoon, net als wanneer je op de site surft.';

  @override
  String get privacyDeletingHeading => 'Je gegevens verwijderen';

  @override
  String get privacyDeletingBody =>
      '‘Mijn gegevens wissen’ op het profielscherm verwijdert je scans, sessies en willekeurige ID van de server en deze telefoon. Winkels en productnamen die je hebt toegevoegd blijven bestaan, zonder iets dat zegt wie ze heeft toegevoegd.';

  @override
  String get privacyContactHeading => 'Contact';

  @override
  String get privacyContactBody =>
      'Vragen over deze tekst of over gegevens op de server: cdavis@nullref.io. We kunnen je scans niet op naam opzoeken, omdat de server je naam niet kent. Gebruik ‘Mijn gegevens wissen’ om ze te verwijderen.';

  @override
  String get privacyTermsHeading => 'Gebruiksvoorwaarden';

  @override
  String get privacyTermsBody =>
      'Prijzen die je verzendt kunnen aan anderen worden getoond en in prijsstatistieken worden gebruikt, zonder je ID. Verzend alleen wat je zelf hebt gezien en volg de regels van de winkel waar je bent. We kunnen invoer weigeren of een app blokkeren die onjuiste of kwaadwillige invoer verzendt. Prijzen komen van klanten en kunnen fout of verouderd zijn, dus vertrouw er niet op.';

  @override
  String get privacyStoreDataHeading => 'Winkelgegevens';

  @override
  String get privacyStoreDataBody =>
      'Namen en locaties van winkels bevatten gegevens van OpenStreetMap, © OpenStreetMap-bijdragers, en van Overture Maps.';

  @override
  String get meDeleteTitle => 'Je gegevens wissen?';

  @override
  String get meDeleteMessage =>
      'Je scans, sessies, niveaus en ID worden van de server verwijderd, en scans die op deze telefoon wachten worden weggegooid. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get meDeleteConfirm => 'Wissen';

  @override
  String get meDeleted => 'Je gegevens zijn gewist.';

  @override
  String get meChangeIdTitle => 'Apparaat-ID wijzigen?';

  @override
  String get meChangeIdMessage =>
      'Dit is hetzelfde als een nieuw account maken. Je krijgt een nieuw ID, en je scans, sessies en niveaus blijven bij het oude ID, dat je niet terug kunt krijgen. Je kunt dit één keer per dag doen.';

  @override
  String get meChangeIdConfirm => 'ID wijzigen';

  @override
  String get meIdChanged => 'Je hebt nu een nieuw apparaat-ID.';

  @override
  String get meIdChangeLimited =>
      'Je kunt je ID één keer per dag wijzigen. Probeer het later opnieuw.';

  @override
  String meNothingDeleted(String reason) {
    return 'Er is niets gewist. $reason';
  }

  @override
  String get meAppBuild => 'Appbuild';

  @override
  String get meAppBuildCopied => 'Appbuild gekopieerd.';

  @override
  String get meServerBuild => 'Serverbuild';

  @override
  String get meServerBuildUnknown => 'onbekend';

  @override
  String get meServerBuildCopied => 'Serverbuild gekopieerd.';

  @override
  String get meScansSent => 'Verzonden scans';

  @override
  String get meToCheck => 'Te controleren';

  @override
  String get meAccepted => 'Geaccepteerd';

  @override
  String get meBeingProcessed => 'In verwerking';

  @override
  String get meDeleteData => 'Mijn gegevens wissen';

  @override
  String get meHistory => 'Geschiedenis';

  @override
  String get meAllowUploads => 'Foto-uploads toestaan';

  @override
  String get meAllowUploadsDetail =>
      'Uit: alleen foto\'s die met de camera zijn gemaakt kunnen worden verzonden. Aan: je kunt ook foto\'s uit je galerij kiezen.';

  @override
  String get meAdvanced => 'Geavanceerd';

  @override
  String get meSentCaptures => 'Verzonden opnames';

  @override
  String get meDetails => 'Details';

  @override
  String get meAnonymous => 'Anonieme deelnemer';

  @override
  String get meNoName => 'Er wordt geen naam of e-mailadres opgeslagen.';

  @override
  String get meSignedUp => 'Lid sinds';

  @override
  String get meDifferentProducts => 'Verschillende producten';

  @override
  String get meDifferentStores => 'Verschillende winkels';

  @override
  String get meScansPerSession => 'Scans per sessie';

  @override
  String get meTimeScanning => 'Tijd aan scannen';

  @override
  String get meWaiting => 'Wacht op deze telefoon';

  @override
  String get meDeviceId => 'Apparaat-ID';

  @override
  String get sessionTitle => 'Scansessies';

  @override
  String get lookTitle => 'Weergave';

  @override
  String get lookTheme => 'Thema';

  @override
  String get lookLight => 'Licht';

  @override
  String get lookDark => 'Donker';

  @override
  String get lookPhone => 'Telefoon';

  @override
  String get lookPhoneNote =>
      '‘Telefoon’ volgt de lichte of donkere instelling van de telefoon.';

  @override
  String get storeSentLater => 'De winkel wordt met je eerste prijs verzonden.';

  @override
  String get storeRequired => 'Verplicht';

  @override
  String get storeAddTitle => 'Winkel toevoegen';

  @override
  String get storeReadingAddress => 'Adres wordt gelezen';

  @override
  String get storeName => 'Winkelnaam';

  @override
  String get storeChain => 'Keten (optioneel)';

  @override
  String get storeCity => 'Plaats';

  @override
  String get storeState => 'Provincie (optioneel)';

  @override
  String get storeRegion => 'Regio (optioneel)';

  @override
  String get storeCountry => 'Landcode';

  @override
  String get storeCountryHelp => 'Twee letters, zoals EE of US';

  @override
  String get storeCountryError => 'Twee letters';

  @override
  String get storeAddButton => 'Toevoegen';

  @override
  String get storePositionFailed => 'Je positie kon niet worden bepaald.';

  @override
  String get storeLoadFailed => 'Winkels konden niet worden geladen.';

  @override
  String storeSeenBefore(String city) {
    return '$city · hier eerder gezien';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · op deze telefoon toegevoegd';
  }

  @override
  String get storeWithin => 'Binnen';

  @override
  String get storeOpenSettings => 'Instellingen';

  @override
  String get storeFinding => 'Winkels in de buurt zoeken';

  @override
  String storeNoNameMatch(String distance) {
    return 'Geen winkel met die naam binnen $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Er is geen winkel bekend binnen $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'Geen winkel van eerdere bezoeken is hier in de buurt.';

  @override
  String get productReadFailed => 'De producten konden niet worden gelezen.';

  @override
  String get productScan => 'Scan een product';

  @override
  String get productUnknown =>
      'Niemand heeft dit product nog geregistreerd. Scan het prijskaartje via Scannen om de eerste prijs toe te voegen.';

  @override
  String get productLookupFailed =>
      'Het product kon niet worden opgezocht. Controleer je bereik.';

  @override
  String get productLookingUp => 'Zoeken...';

  @override
  String get productTitle => 'Producten';

  @override
  String get productTrends => 'Trends';

  @override
  String get productSearch => 'Productnaam of UPC';

  @override
  String get productNoneFound => 'Geen producten gevonden.';

  @override
  String get productLoadMore => 'Meer laden';

  @override
  String get productListUpdating =>
      'De productlijst op deze telefoon wordt bijgewerkt...';

  @override
  String get productListMissing =>
      'De productlijst staat nog niet op deze telefoon.';

  @override
  String get productListProgress => 'Productlijst bijwerken';

  @override
  String productListFailed(String error) {
    return 'De productlijst kon niet worden bijgewerkt. $error';
  }

  @override
  String get trendReadPricesFailed => 'De prijzen konden niet worden gelezen.';

  @override
  String get trendReadFailed => 'De prijstrend kon niet worden gelezen.';

  @override
  String get trendTitle => 'Prijzen';

  @override
  String get trendNoPrices =>
      'Er zijn nog geen prijzen voor dit product. Scan het prijskaartje via Scannen om de eerste toe te voegen.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · gangbare prijs';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency per $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Van $low tot $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijzen',
      one: '1 prijs',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores winkels',
      one: '1 winkel',
    );
    return '$_temp0 uit $_temp1, laatste $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pas $count prijzen, dus wees hier voorzichtig mee.',
      one: 'Pas één prijs, dus die is misschien niet gangbaar.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Deze prijzen zijn $days dagen oud.',
      one: 'Deze prijzen zijn 1 dag oud.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijzen',
      one: '1 prijs',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Per regio, per $unit';
  }

  @override
  String get trendWholeCountry => 'Hele land';

  @override
  String get trendNoPricesHere => 'Hier nog geen prijzen.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Een trend heeft prijzen uit twee verschillende maanden nodig. Tot nu toe is er alleen $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Mediane prijs per $unit per maand, van $first tot $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijzen',
      one: '1 prijs',
    );
    return '$_temp0 · verpakking $size $unit';
  }

  @override
  String get trendPackSmaller => 'De verpakking is kleiner geworden.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area door de tijd, per $unit';
  }

  @override
  String get trendMineFailed => 'Je prijzen konden niet worden gelezen.';

  @override
  String get trendNothingToCompare =>
      'Nog niets te vergelijken. Een product verschijnt hier zodra er prijzen uit twee verschillende maanden zijn.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Middelste verandering in eenheidsprijs van $count producten die je scande',
      one: 'Verandering in eenheidsprijs van het 1 product dat je scande',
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
    return '$first tot $latest $currency per $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first tot $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans',
      one: '1 scan',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans op deze telefoon zijn nog niet meegeteld.',
      one: '$count scan op deze telefoon is nog niet meegeteld.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Nog geen scansessies.';

  @override
  String get sessionLoadMore => 'Meer laden';

  @override
  String get sentFilterTooltip => 'Filteren op status';

  @override
  String get sentFilterAll => 'Alle';

  @override
  String get sentLegend => 'Legenda';

  @override
  String get sentNothing => 'Nog niets verstuurd.';

  @override
  String get sentLoadMore => 'Meer laden';

  @override
  String get scanTitle => 'Scan de barcode';

  @override
  String get scanBadRead =>
      'Die barcode is niet goed gelezen. Probeer het nog eens.';

  @override
  String get scanShopCode =>
      'Dat is een eigen code van de winkel, niet de productbarcode.';

  @override
  String get scanHold => 'Houd de barcode binnen het kader.';

  @override
  String get scanSkip => 'Overslaan';

  @override
  String get scanNoCamera =>
      'De camera is niet beschikbaar. Geef toegang tot de camera in de app-instellingen.';

  @override
  String get scanTorch => 'Zaklamp';

  @override
  String get awardNoLevel => 'Nog geen niveau';

  @override
  String get awardProgressLabel => 'Voortgang naar het volgende niveau';

  @override
  String get awardTop => 'Je hebt het hoogste niveau bereikt.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target scans',
      one: '1 scan',
    );
    return '$scans van $_temp0. Nog $remaining tot $level.';
  }

  @override
  String get awardEarned => 'Behaald';

  @override
  String get awardNotEarned => 'Nog niet behaald';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans',
      one: '1 scan',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Etalagekijker';

  @override
  String get awardBargainHunter => 'Koopjesjager';

  @override
  String get awardPriceSleuth => 'Prijsspeurder';

  @override
  String get awardMarketWatcher => 'Marktvolger';

  @override
  String get awardInflationOracle => 'Inflatie-orakel';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken op rij',
      one: '1 week op rij',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Voortgang naar het weekdoel';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Weekdoel gehaald: $count scans.',
      one: 'Weekdoel gehaald: 1 scan.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal scans',
      one: '1 scan',
    );
    return '$done van $_temp0 deze week.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Debugbuild: server $server';
  }

  @override
  String get meServerLocal => 'Lokaal';

  @override
  String get meServerProduction => 'Productie';

  @override
  String get meServerAddressInvalid =>
      'Het serveradres in deze build is niet geldig.';

  @override
  String get meServerAddressInsecure =>
      'Deze build heeft een beveiligd (https) serveradres nodig.';

  @override
  String get serverPhotoPurged =>
      'De foto is verwijderd voordat hij kon worden gelezen. Vul de gegevens in en verzend opnieuw.';

  @override
  String get serverGaveUp =>
      'Deze prijs kon niet worden gelezen. Verbeter hem en verstuur opnieuw.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'De streepjescode op het kaartje hoort bij een ander product.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Bij deze keten hoort de code van het kaartje al bij een ander product.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'In deze winkel hoort de code van het kaartje al bij een ander product.';

  @override
  String get serverNoBarcode =>
      'Er is geen barcode gescand of uit de foto gelezen.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'De code op het kaartje ($tag) en op het product ($product) verschillen. Welke klopt?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code is geen geldige streepjescode.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code is geen productstreepjescode. Scan die op het product.';
  }

  @override
  String get serverNoPrice =>
      'Er is geen prijs ingevoerd of van het kaartje gelezen.';

  @override
  String get serverPriceNotPositive => 'De prijs moet hoger zijn dan 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'De getypte prijs $typed wijkt af van de prijs op het kaartje, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Er is geen valuta ingevoerd of van het kaartje gelezen.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency is geen bekende valutacode.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'De valuta is $currency, maar de prijzen in deze winkel zijn in $local.';
  }

  @override
  String get serverNeedsName => 'Een nieuw product heeft een naam nodig.';

  @override
  String get serverNeedsSize => 'Een nieuw product heeft een inhoud nodig.';

  @override
  String get serverSizeNotPositive => 'De inhoud moet groter zijn dan 0.';

  @override
  String get serverNeedsUnit => 'Een nieuw product heeft een eenheid nodig.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilogram',
      'litre': 'per liter',
      'piece': 'per stuk',
      'other': 'per eenheid',
    });
    return 'Dit ligt ver van de gebruikelijke prijs van ongeveer $median $currency $_temp0. Controleer het en verzend opnieuw als het klopt.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'per kilogram',
      'litre': 'per liter',
      'piece': 'per stuk',
      'other': 'per eenheid',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilogram',
      'litre': 'per liter',
      'piece': 'per stuk',
      'other': 'per eenheid',
    });
    return 'De eenheidsprijs op het kaartje is $_temp0, maar de inhoud is gemeten $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilogram',
      'litre': 'per liter',
      'piece': 'per stuk',
      'other': 'per eenheid',
    });
    return 'Prijs gedeeld door inhoud is $actual $_temp0, maar op het kaartje staat $printed.';
  }

  @override
  String get meLanguage => 'Taal';

  @override
  String get camWhere => 'Waar ben je?';

  @override
  String get camStripStore => 'Winkel';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Controle';

  @override
  String get meAutoVerify => 'Automatisch bevestigen';

  @override
  String get meAutoVerifyDetail =>
      'Uit: je controleert elke prijs voordat die wordt opgeslagen. Aan: duidelijk gelezen prijzen worden zonder vragen opgeslagen; wat onduidelijk is wacht op je.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijzen opgeslagen',
      one: '$count prijs opgeslagen',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Update vereist';

  @override
  String get updateBody =>
      'Deze versie van de app is te oud voor de nieuwste prijzen. Werk de app bij.';

  @override
  String get updateButton => 'Bijwerken';

  @override
  String get updateCheckAgain => 'Opnieuw controleren';

  @override
  String get updateOffer => 'Er is een nieuwere versie van de app.';

  @override
  String get updateLater => 'Later';

  @override
  String get meSimulateOldApp => 'Updatescherm tonen';

  @override
  String get trendsFailed => 'De trends konden niet worden geladen.';

  @override
  String get trendsIndexTitle => 'Hoeveel zijn de prijzen gestegen?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Vergeleken maanden: $months';
  }

  @override
  String get trendsYear => '12 maanden';

  @override
  String get trendsEverything => 'Alles';

  @override
  String get trendsAllProducts => 'Alle producten';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'De eerste maand is 100. Tik op de lijn om een maand te zien.';

  @override
  String get trendsMoversTitle => 'Grootste veranderingen in een jaar';

  @override
  String get trendsRose => 'Sterkst gestegen';

  @override
  String get trendsFell => 'Sterkst gedaald';

  @override
  String get trendsNoFallers => 'Geen enkele prijs is gedaald.';

  @override
  String get trendsShrinkTitle => 'Kleinere verpakkingen';

  @override
  String trendsShrinkCount(int count) {
    return 'Producten die dit jaar kleiner werden: $count';
  }

  @override
  String get trendsShrinkNone => 'Geen kleinere verpakkingen gevonden.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Schapprijs $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change per $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Winkels: $count';
  }

  @override
  String get trendsShowAll => 'Alles tonen';

  @override
  String get trendsChainsTitle => 'Welke ketens zijn goedkoper?';

  @override
  String get trendsChainsHint =>
      'Vergeleken met de gebruikelijke prijs van dezelfde producten, laatste 6 maanden.';

  @override
  String trendsCheaper(String size) {
    return '$size goedkoper';
  }

  @override
  String trendsDearer(String size) {
    return '$size duurder';
  }

  @override
  String get trendsTypical => 'Gemiddeld';

  @override
  String get trendsSalesTitle => 'Hoe vaak is het in de aanbieding?';

  @override
  String get trendsNotEnough =>
      'Nog niet genoeg prijzen voor deze grafiek. Voeg prijzen toe om te helpen.';

  @override
  String get trendsMine => 'Mijn scans';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Prijzen: $prices · Producten: $products · Winkels: $stores';
  }

  @override
  String get catDairy => 'Zuivel';

  @override
  String get catBakery => 'Bakkerij';

  @override
  String get catMeat => 'Vlees en vis';

  @override
  String get catPantry => 'Voorraadkast';

  @override
  String get catFrozen => 'Diepvries';

  @override
  String get catDrinks => 'Dranken';

  @override
  String get catSnacks => 'Snacks';

  @override
  String get catHousehold => 'Huishouden';

  @override
  String get catPersonal => 'Verzorging';

  @override
  String get catBaby => 'Baby en huisdier';

  @override
  String get catOther => 'Overig';

  @override
  String get meDistanceUnits => 'Afstandseenheid';

  @override
  String get meKilometres => 'Kilometer';

  @override
  String get meMiles => 'Mijl';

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
    return 'Klaar. $saved.';
  }

  @override
  String get checkBackToScan => 'Terug naar scannen';

  @override
  String get goalTitle => 'Ons doel';

  @override
  String get goalOpenHeading => 'Een open overzicht van wat dingen echt kosten';

  @override
  String get goalOpenBody =>
      'Price Scout is er om samen een overzicht van echte schapprijzen op te bouwen, verzameld door mensen zoals jij, één prijskaartje tegelijk. Het is onafhankelijk van elke overheid of elk bedrijf.';

  @override
  String get goalIndependentBody =>
      'Officiële inflatiecijfers komen van overheden en grote organisaties en kunnen traag, uitgemiddeld of moeilijk te controleren zijn. Wij vinden dat iedereen moet kunnen zien wat prijzen werkelijk doen.';

  @override
  String get goalHowHeading => 'Zo werkt het';

  @override
  String get goalHowBody =>
      'Elke prijs die je scant voegt een klein stukje toe aan een gezamenlijk beeld. Na verloop van tijd laten die stukjes zien hoe de prijs van hetzelfde product verandert, winkel na winkel en maand na maand.';

  @override
  String get goalAheadHeading => 'Waar we naartoe gaan';

  @override
  String get goalAheadWorld => 'Prijzen verzamelen van over de hele wereld.';

  @override
  String get goalAheadCompare =>
      'Producten van hetzelfde bedrijf vergelijken tussen regio’s en landen.';

  @override
  String get goalAheadMonitor =>
      'Inflatie en krimpflatie in de tijd volgen, met hulpmiddelen die iedereen kan gebruiken.';

  @override
  String get goalClosing =>
      'We willen zo min mogelijk gegevens over je verzamelen. Onder Privacy staat precies wat we bewaren.';

  @override
  String get storeTagBarcode => 'Op de prijskaartjes staat de productbarcode';

  @override
  String get detailTitle => 'Productgegevens';

  @override
  String get detailBrand => 'Merk';

  @override
  String get detailBarcode => 'Streepjescode';

  @override
  String get detailShopCode => 'Winkelcode';

  @override
  String get detailGrade => 'Klasse';

  @override
  String get detailLowest => 'Laagste';

  @override
  String get detailHighest => 'Hoogste';

  @override
  String get detailLatest => 'Laatste prijs';

  @override
  String get detailStores => 'Winkels';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Ongeveer $price $currency voor $size';
  }

  @override
  String get detailRegularOnly =>
      'Gewone prijzen van de laatste 180 dagen. Actie- en kaartprijzen tellen niet mee.';

  @override
  String detailSince(String change, String month) {
    return '$change sinds $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Je laatste $count opgeslagen prijzen zijn doorzocht.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Prijs per eenheid op het etiket: $price';
  }

  @override
  String get storeWhichOne => 'In welke winkel bent u?';

  @override
  String get storeNoneOfThese => 'Geen van deze';

  @override
  String get offlineBanner =>
      'Geen verbinding. Scans worden bewaard en later verzonden.';

  @override
  String offlineWaiting(int count) {
    return 'Wacht op verzending: $count';
  }

  @override
  String get meDebugging => 'Foutopsporing';

  @override
  String get meDebuggingDetail =>
      'Extra hulpmiddelen om problemen met de app te onderzoeken.';

  @override
  String get fixSavePhoto => 'Foto op de telefoon opslaan';

  @override
  String get fixPhotoSaved => 'Foto opgeslagen in Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'De foto kon niet worden opgeslagen.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency voor $size';
  }

  @override
  String get messagesTitle => 'Berichten';

  @override
  String get messagesIntro =>
      'Schrijf ons over een probleem of een idee. Onze antwoorden verschijnen hier. De app zoekt naar antwoorden bij het opstarten en één keer per uur zolang ze open is.';

  @override
  String get messagesEmpty => 'Nog geen berichten.';

  @override
  String get messagesHint => 'Je bericht';

  @override
  String get messagesSend => 'Verstuur';

  @override
  String get messagesYou => 'Jij';

  @override
  String get messagesNew => 'Nieuw';

  @override
  String get messagesLimited =>
      'Je hebt vandaag veel berichten verstuurd. Wacht op een antwoord.';

  @override
  String get messagesSendFailed =>
      'Het bericht is niet verstuurd. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get privacyMessagesHeading => 'Berichten aan ons';

  @override
  String get privacyMessagesBody =>
      'Als je ons schrijft vanaf het profielscherm, bewaren we je bericht en ons antwoord samen met je willekeurige ID, zodat we je kunnen antwoorden. Zet in een bericht geen naam, contactgegevens of iets privés. Alleen wij kunnen ze lezen; ze worden nooit aan anderen getoond. We bewaren ze tot je je gegevens verwijdert.';
}
