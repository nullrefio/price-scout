// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get commonCancel => 'Avbryt';

  @override
  String get commonDiscard => 'Släng';

  @override
  String get commonKeep => 'Behåll';

  @override
  String get commonDone => 'Klar';

  @override
  String get commonTryAgain => 'Försök igen';

  @override
  String get commonVerify => 'Bekräfta';

  @override
  String get commonEdit => 'Redigera';

  @override
  String get commonChange => 'Ändra';

  @override
  String get commonGotIt => 'Jag förstår';

  @override
  String get commonTakePhoto => 'Skanna pris';

  @override
  String get fixNoTagNumber =>
      'Inget streckkodsnummer kunde läsas från prislappen.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Numret $code på lappen är ingen fullständig streckkod och används därför inte.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Numret $code på lappen är butikens eget, inte varans streckkod.';
  }

  @override
  String get fixCouldNotDiscard => 'Det gick inte att slänga.';

  @override
  String get fixCouldNotRead => 'Det gick inte att hämta det här priset.';

  @override
  String get fixScanTitle => 'Skanna produktens streckkod';

  @override
  String fixUseShelfCode(String code) {
    return 'Samma som på lappen: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Streckkoderna på lappen och varan är olika. Vilken är rätt?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Prislapp: $tag\nProdukt: $product';
  }

  @override
  String get fixUseTagCode => 'Använd lappens kod';

  @override
  String get fixUseProductCode => 'Använd produktens kod';

  @override
  String get fixDecodedFromPhoto => 'Läst från fotot';

  @override
  String get fixReadFromDigits => 'Läst från de tryckta siffrorna';

  @override
  String get fixFromTag => 'Från prislappen';

  @override
  String get fixCopiedFromShelf => 'Kopierat från prislappen';

  @override
  String get fixScannedFromProduct => 'Skannad från produkten';

  @override
  String get fixScanToVerify =>
      'Skanna produktens streckkod för att bekräfta priset.';

  @override
  String get fixAlreadySent => 'Det här priset har redan skickats.';

  @override
  String get fixCouldNotSave => 'Det gick inte att spara.';

  @override
  String get fixTitleVerify => 'Bekräfta pris';

  @override
  String get fixTitleEditBarcodes => 'Redigera streckkoder';

  @override
  String fixNextOf(int total, int position) {
    return 'Nästa: $position av $total';
  }

  @override
  String get fixSaveChanges => 'Spara';

  @override
  String get fixPhotoLabel => 'Foto av prislappen';

  @override
  String get fixPhotoError => 'Fotot kan inte visas.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fält att kontrollera',
      one: '1 fält att kontrollera',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Det här priset kan inte längre ändras.';

  @override
  String fixPhotoTaken(String time) {
    return 'Foto taget $time';
  }

  @override
  String get fixShelfCodeLabel => 'Streckkod på lappen';

  @override
  String get fixProductBarcodeLabel => 'Streckkod på varan';

  @override
  String get fixBarcodesMatch =>
      'Lappens och förpackningens streckkoder stämmer överens';

  @override
  String get fixNoProductCode =>
      'Ingen produktstreckkod lästes. Skanna den på produkten.';

  @override
  String get fixScanProductButton => 'Skanna produktkod';

  @override
  String get fixCardLabelPhoto => 'Foto av prislapp';

  @override
  String get chipWaiting => 'Väntar på uppladdning';

  @override
  String get chipUploading => 'Laddar upp';

  @override
  String get chipUploadRefused => 'Uppladdning nekad';

  @override
  String get modelStatusUnknown => 'Okänd';

  @override
  String get modelStatusPending => 'Behandlas';

  @override
  String get modelStatusAccepted => 'Godkänd';

  @override
  String get modelStatusNeedsReview => 'Uppgifter saknas';

  @override
  String get modelStatusRejected => 'Avvisad';

  @override
  String get modelStatusAwaitingVerification => 'Redo att bekräfta';

  @override
  String get modelPriceTypeUnknown => 'Okänd';

  @override
  String get modelPriceTypeRegular => 'Ordinarie';

  @override
  String get modelPriceTypePromotion => 'Kampanj';

  @override
  String get modelPriceTypeLoyalty => 'Medlemskort';

  @override
  String tagSale(String now, String regular) {
    return 'Rea: $now (ordinarie $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Datum på lappen: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Erbjudande: $count för $total ($each styck). En ensam kan kosta mer.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Priset gäller till och med $date.';
  }

  @override
  String tagSays(String badge) {
    return 'På lappen: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Kanske den här streckkoden: $code';
  }

  @override
  String get tagUseThisCode => 'Använd den här streckkoden';

  @override
  String get tagDiffers =>
      'Den här streckkoden skiljer sig från numret på lappen.';

  @override
  String tagProbably(String name) {
    return 'Troligen: $name';
  }

  @override
  String get tagUseThis => 'Använd';

  @override
  String get entryMarkConfident => 'Läst från fotot';

  @override
  String get entryMarkCheck => 'Kontrollera';

  @override
  String get entryMarkNotRead => 'Inte avläst';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Kontrollera. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Inte avläst. $note';
  }

  @override
  String get entryAddDeposit => 'Lägg till pant';

  @override
  String get entryDeposit => 'Pant';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'I kassan: $total $currency';
  }

  @override
  String get entryPrice => 'Pris';

  @override
  String get entryCurrency => 'Valuta';

  @override
  String get entryUnitPrice => 'Jämförpris på lappen (valfritt)';

  @override
  String get entryProductName => 'Produktnamn';

  @override
  String get entryRequired => 'Obligatoriskt';

  @override
  String get entryEnglishName => 'Engelskt namn';

  @override
  String get entryEnglishNameOptional => 'Engelskt namn (valfritt)';

  @override
  String get entryBrand => 'Märke (valfritt)';

  @override
  String get entrySize => 'Storlek';

  @override
  String get entryUnit => 'Enhet';

  @override
  String get entryBadBarcode =>
      'Ingen giltig streckkod. Kontrollera siffrorna eller töm fältet.';

  @override
  String get entryShopCode =>
      'Det här är butikens egen kod, inte en produktstreckkod. Skanna den på produkten.';

  @override
  String get entryUnknownCurrency => 'Okänd kod';

  @override
  String get entryEnterPrice => 'Ange priset';

  @override
  String entryNoDecimals(String currency) {
    return '$currency har inga decimaler. Skriv bara siffror.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Skriv ett pris med högst $decimals decimaler',
      one: 'Skriv ett pris med högst 1 decimal',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Skriv panten som den står';

  @override
  String get entryEnterSize => 'Ange storleken';

  @override
  String get entryDigitsOnly => 'Skriv bara siffror, utan tusentalsavgränsare';

  @override
  String get entryPickUnit => 'Välj en enhet';

  @override
  String get entryUnitPriceAsPrinted => 'Skriv jämförpriset som det står';

  @override
  String get camStepStore => 'Välj din butik';

  @override
  String get camStepPhotograph => 'Skanna prislappar';

  @override
  String get camStepCheck => 'Kontrollera priserna';

  @override
  String get camChooseFromGallery => 'Välj från galleriet';

  @override
  String get camCheckLink => 'Kontrollera →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunde inte skickas',
      one: '$count kunde inte skickas',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Det gick inte att öppna galleriet.';

  @override
  String get camNotAPicture => 'Filen kunde inte läsas som en bild.';

  @override
  String get camCameraUnavailable =>
      'Det gick inte att använda kameran. Kontrollera behörigheten i inställningarna.';

  @override
  String get camPhotoFailed => 'Det gick inte att ta fotot.';

  @override
  String get camSaveFailed =>
      'Det gick inte att spara på telefonen. Kontrollera ledigt utrymme.';

  @override
  String get camAlreadySent => 'Den har redan skickats.';

  @override
  String get camHintPoint => 'Rikta mot prislapparna och tryck på Skanna pris.';

  @override
  String get camHintShelf => 'En lapp eller en hel hylla, båda går bra.';

  @override
  String get camHintDone =>
      'Tryck på Klar när du är färdig och kontrollera sedan priserna.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foton',
      one: '1 foto',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galleri';

  @override
  String get camUndoLast => 'Ångra';

  @override
  String get checkTitle => 'Kontrollera priser';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser att kontrollera',
      one: '1 pris att kontrollera',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skickas fortfarande.',
      one: '$count skickas fortfarande.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Kunde inte bekräfta, dra nedåt och försök igen:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Kunde inte bekräfta:\n$names';
  }

  @override
  String get checkNoPrice => 'Inget pris';

  @override
  String get checkNeedsBarcode => 'Produktstreckkod saknas';

  @override
  String get checkBarcodesDiffer => 'Streckkoderna skiljer sig';

  @override
  String get checkNeedsLook => 'Behöver ses över';

  @override
  String checkProcessingHeading(int count) {
    return 'Inte klara än ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Foto taget kl. $time';
  }

  @override
  String get checkPhotoSending => 'Skickas. Du kan kontrollera priset senare.';

  @override
  String get checkPhotoProcessing =>
      'Bearbetas. Du kan kontrollera priset senare.';

  @override
  String get checkNothing =>
      'Inget att kontrollera än. Foton läses efter att de skickats; dra nedåt för att titta igen.';

  @override
  String checkNeedHeading(int count) {
    return 'Behöver ses över ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Prisavvikelse ($count)';
  }

  @override
  String get checkNeedsDiscrepancy => 'Stämmer inte med jämförpriset på lappen';

  @override
  String get checkDismissAll => 'Avfärda alla';

  @override
  String checkDismissTitle(int count) {
    return 'Avfärda alla ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Inget av detta har sparats. Att avfärda tar bort priserna och deras foton för alltid.';

  @override
  String checkDismissFailed(String names) {
    return 'Det gick inte att avfärda:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Klara ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Visa $count';
  }

  @override
  String get checkAcceptAll => 'Godkänn alla';

  @override
  String checkAcceptAllCount(int count) {
    return 'Godkänn alla ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Alla behöver ses över först: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return '$count godkända';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count behöver ses över',
      one: '$count behöver ses över',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count misslyckades',
      one: '$count misslyckades',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Godkänna $count priser?',
      one: 'Godkänna 1 pris?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blir kvar i listan: $why.',
      one: '$count blir kvar i listan: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Godkänn $count';
  }

  @override
  String get checkDiscardTitle => 'Slänga priset?';

  @override
  String get checkDiscardMessage =>
      'Det har inte registrerats. Om du slänger det tas det och fotot bort för gott.';

  @override
  String get checkFlagNotReady => 'inte klart';

  @override
  String get checkFlagProductBarcode => 'produktstreckkod krävs';

  @override
  String get checkFlagBarcodesDiffer => 'streckkoderna skiljer sig';

  @override
  String get checkFlagNoPrice => 'inget pris';

  @override
  String get checkFlagNoCurrency => 'ingen valuta';

  @override
  String get checkFlagNoName => 'inget namn';

  @override
  String get checkFlagNoSize => 'ingen storlek';

  @override
  String get checkFlagPrice => 'kontrollera priset';

  @override
  String get checkFlagCurrency => 'kontrollera valutan';

  @override
  String get checkFlagDeposit => 'kontrollera panten';

  @override
  String get checkFlagSize => 'kontrollera storleken';

  @override
  String get checkFlagUnit => 'kontrollera enheten';

  @override
  String get checkFlagName => 'kontrollera namnet';

  @override
  String get checkFlagSaleDate => 'kontrollera readatumet';

  @override
  String get checkFlagReview => 'kontrollera';

  @override
  String get historyTitle => 'Historik';

  @override
  String get historyFilterToCheck => 'Att kontrollera';

  @override
  String get historyFilterInProgress => 'Pågår';

  @override
  String get historyFilterProblems => 'Problem';

  @override
  String get historyFilterAll => 'Alla';

  @override
  String get historyReadFailed => 'Det gick inte att läsa dina priser.';

  @override
  String get historyDiscardMessage =>
      'Det har inte skickats än. Om du kastar det tas det och fotot bort från telefonen för gott.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sparade priser på telefonen kunde inte läsas.',
      one: '$count sparat pris på telefonen kunde inte läsas.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Att kontrollera ($count)';
  }

  @override
  String get historyYourPrices => 'Dina priser';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problem',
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
  String get historyEmpty => 'Inget här än.';

  @override
  String get historyLoadMore => 'Visa fler';

  @override
  String get historyFilterTooltip => 'Filtrera på status';

  @override
  String get historyLabelPhoto => 'Foto av prislapp';

  @override
  String get historyRetryNow => 'Försök nu';

  @override
  String get netBadSignIn =>
      'Det gick inte att logga in. Försök igen om en minut.';

  @override
  String get netUnexpectedReply => 'Något gick fel. Försök igen om en minut.';

  @override
  String get netTimeout => 'Det tog för lång tid. Försök igen.';

  @override
  String get netUnreachable =>
      'Kunde inte ansluta. Kontrollera täckningen och försök igen.';

  @override
  String get netRequestFailed => 'Något gick fel. Försök igen om en minut.';

  @override
  String get netServerProblem => 'Något gick fel. Försök igen om en minut.';

  @override
  String get netPhotoMissing => 'Fotot till det här priset saknas.';

  @override
  String get netUploadFailed => 'Uppladdningen misslyckades.';

  @override
  String get netCatalogFailed => 'Det gick inte att uppdatera produktlistan.';

  @override
  String get netLocationOff => 'Platstjänsten är avstängd.';

  @override
  String get netLocationNeeded =>
      'Platsbehörighet krävs för att hitta butiken du är i.';

  @override
  String get netLocationBlocked =>
      'Platsbehörigheten är blockerad. Tillåt den i appens inställningar.';

  @override
  String get netLocationApproximate =>
      'Bara ungefärlig plats är tillåten. Slå på exakt plats i appens inställningar.';

  @override
  String get netLocationNoFix =>
      'Det gick inte att hitta din position. Gå närmare ett fönster och försök igen.';

  @override
  String get listUnnamedItem => 'Namnlös vara';

  @override
  String get listLoading => 'Laddar';

  @override
  String get listRetry => 'Försök igen';

  @override
  String get listNavAdd => 'Skanna';

  @override
  String get listNavProducts => 'Produkter';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Så fungerar det';

  @override
  String get infoStepsHeading => 'Skanna priser steg för steg';

  @override
  String infoStep1(String scanTab) {
    return 'Öppna fliken ”$scanTab” och välj butiken du är i. Välj alltid butiken så att priserna hamnar rätt.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Tryck på ”$scanTags” och fotografera prislapparna. Ta så många bilder du vill och tryck sedan på ”$done”.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Kontrollera priserna. Tryck på ”$verify” för att titta på ett pris, eller ”$acceptAll” när alla priser syns tydligt.';
  }

  @override
  String get infoTagHeading => 'En prislapp';

  @override
  String get infoTagBody =>
      'Fyll bilden med lappen så att priset och streckkoden blir skarpa. Butiker som visas med streckkodssymbolen i butikslistan trycker varans streckkod (UPC) på prislappen. För dem har lappen allt som behövs, och du behöver inte ta med varan. För andra butiker, ta med varan så att dess streckkod syns.';

  @override
  String get infoShelfHeading => 'Flera prislappar';

  @override
  String get infoShelfBody =>
      'Fotografera en hel hylla på en gång. Varje lapp blir ett eget pris. Gå bakåt tills alla lappar ryms och håll telefonen stilla.';

  @override
  String get infoBarcodeHeading => 'Skanna en streckkod';

  @override
  String get infoBarcodeBody =>
      'Behövs bara i butiker utan streckkodssymbol, där prislappen saknar varans streckkod. Skanna streckkoden på förpackningen och håll den inom ramen.';

  @override
  String get infoTipsHeading => 'Bra att veta';

  @override
  String get infoTip1 =>
      'Bilderna sparas på din telefon och skickas när du har uppkoppling.';

  @override
  String get infoTip2 => 'Oklara priser lämnas åt dig att titta på.';

  @override
  String get utilUnderMinute => 'under 1 min';

  @override
  String utilMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String utilHours(int hours) {
    return '$hours h';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get privacyTitle => 'Integritet och villkor';

  @override
  String get privacyWhoHeading => 'Vem du är';

  @override
  String get privacyWhoBody =>
      'Vi frågar inte efter ditt namn, din e-postadress eller ditt telefonnummer, och det finns inget konto att logga in på. Appen ger varje installation ett slumpmässigt ID så att servern vet vilka skanningar som kommer från samma app. Vid ominstallation skapas ett nytt.';

  @override
  String get privacyKeepHeading => 'Vad vi sparar';

  @override
  String get privacyKeepBody =>
      'För varje skanning: streckkoderna, pris- och produktuppgifterna, butiken, tiden och ditt slumpmässiga ID. Utifrån dem grupperar servern också dina skanningar i besök, så den vet i vilka butiker det ID:t har skannat, och när. Tekniska loggar registrerar ID:t vid varje förfrågan. När en telefon registrerar sig för första gången sparar servern också dess internetadress, för att upptäcka massregistreringar. Adressen raderas efter 30 dagar, eller direkt när du raderar dina data.';

  @override
  String get privacyNoAdsHeading => 'Ingen reklam, ingen spårning';

  @override
  String get privacyNoAdsBody =>
      'Det finns ingen reklam, och vi lägger inte till någon egen analys eller spårning. Appen läser aldrig din plats i bakgrunden, och den slutar skicka skanningar när den inte syns.';

  @override
  String get privacyLocationHeading => 'Plats';

  @override
  String get privacyLocationBody =>
      'Platsen läses bara medan du använder appen: när du öppnar skärmen ”Skanna”, startar en skanning eller väljer eller lägger till en butik. Den används för att hitta butiken du är i. Servern får din position för att lista butiker i närheten, och när du lägger till en butik sparas positionen som butikens plats. Skanningar sparas med butiken, inte med din position. Telefonen kommer ihåg butiker i närheten, var du sökte efter dem och den butik du senast valde tillsammans med din position då.';

  @override
  String get privacyPhotosHeading => 'Foton';

  @override
  String get privacyPhotosBody =>
      'Ett foto skickas bara när varan inte redan är känd eller du inte har bekräftat ett pris. Servern tar bort dolda uppgifter, som var och när det togs, och raderar det när etiketten har hanterats. En städning varje timme raderar alla foton äldre än en timme. Ett foto som väntar på att skickas finns kvar i telefonen tills det har skickats eller du slänger det. Så att du kan kontrollera ett pris behåller telefonen också en kopia tills priset har verifierats, förkastats eller registrerats, och högst 7 dagar. För att läsa etikettens uppgifter kan servern skicka fotot till en extern AI-tjänst som har egna regler för hur länge den sparar det. Fotografera hyllkanter och varor, inte människor.';

  @override
  String get privacyCompaniesHeading => 'Andra företag';

  @override
  String get privacyCompaniesBody =>
      'Streckkoder och text läses på din telefon med Googles ML Kit. Google samlar in diagnostik- och användningsdata från det, till exempel din telefonmodell och hur väl det fungerade, och kan skicka dem när appen är stängd. Telefonens egen adressökning, som drivs av tillverkaren eller Google, används när du lägger till en butik. I en Walmart-butik i USA kan telefonen öppna varans sida på walmart.com för att hitta streckkoden. Walmart ser då telefonens internetadress, som när du surfar på deras webbplats.';

  @override
  String get privacyDeletingHeading => 'Radera dina uppgifter';

  @override
  String get privacyDeletingBody =>
      '”Radera mina uppgifter” på profilskärmen tar bort dina skanningar, besök och ditt slumpmässiga ID från servern och den här telefonen. Butiker och produktnamn som du har lagt till finns kvar, utan något som säger vem som lade till dem.';

  @override
  String get privacyContactHeading => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Frågor om den här texten eller om uppgifter på servern: cdavis@nullref.io. Vi kan inte söka upp dina skanningar efter namn, eftersom servern inte vet vad du heter. Använd ”Radera mina uppgifter” för att ta bort dem.';

  @override
  String get privacyTermsHeading => 'Användarvillkor';

  @override
  String get privacyTermsBody =>
      'Priser du skickar kan visas för andra och användas i prisstatistik, utan ditt ID. Skicka bara det du själv har sett, och följ reglerna i butiken du är i. Vi kan neka uppgifter eller blockera en app som skickar falska eller otillbörliga uppgifter. Priserna kommer från kunder och kan vara fel eller inaktuella, så lita inte på dem.';

  @override
  String get privacyStoreDataHeading => 'Butiksdata';

  @override
  String get privacyStoreDataBody =>
      'Butikernas namn och platser innehåller data från OpenStreetMap, © OpenStreetMaps bidragsgivare, och från Overture Maps.';

  @override
  String get meDeleteTitle => 'Radera dina uppgifter?';

  @override
  String get meDeleteMessage =>
      'Dina skanningar, besök, nivåer och ID tas bort från servern, och skanningar som väntar på telefonen kastas. Det går inte att ångra.';

  @override
  String get meDeleteConfirm => 'Radera';

  @override
  String get meDeleted => 'Dina uppgifter har raderats.';

  @override
  String get meChangeIdTitle => 'Ändra enhets-ID?';

  @override
  String get meChangeIdMessage =>
      'Det är samma sak som att skapa ett nytt konto. Du får ett nytt ID, och dina skanningar, sessioner och nivåer stannar kvar hos det gamla ID:t, som du inte kan få tillbaka. Du kan göra detta en gång per dygn.';

  @override
  String get meChangeIdConfirm => 'Ändra ID';

  @override
  String get meIdChanged => 'Du har nu ett nytt enhets-ID.';

  @override
  String get meIdChangeLimited =>
      'Du kan ändra ditt ID en gång per dygn. Försök igen senare.';

  @override
  String meNothingDeleted(String reason) {
    return 'Inget raderades. $reason';
  }

  @override
  String get meAppBuild => 'Appversion';

  @override
  String get meAppBuildCopied => 'Appversionen kopierades.';

  @override
  String get meServerBuild => 'Serverversion';

  @override
  String get meServerBuildUnknown => 'okänd';

  @override
  String get meServerBuildCopied => 'Serverversionen kopierades.';

  @override
  String get meScansSent => 'Skickade skanningar';

  @override
  String get meToCheck => 'Att kontrollera';

  @override
  String get meAccepted => 'Godkända';

  @override
  String get meBeingProcessed => 'Behandlas';

  @override
  String get meDeleteData => 'Radera mina uppgifter';

  @override
  String get meHistory => 'Historik';

  @override
  String get meAllowUploads => 'Tillåt fotouppladdning';

  @override
  String get meAllowUploadsDetail =>
      'Av: bara foton tagna med kameran kan skickas. På: du kan även välja foton från galleriet.';

  @override
  String get meAdvanced => 'Avancerat';

  @override
  String get meSentCaptures => 'Skickade registreringar';

  @override
  String get meDetails => 'Detaljer';

  @override
  String get meAnonymous => 'Anonym bidragsgivare';

  @override
  String get meNoName => 'Varken namn eller e-postadress sparas.';

  @override
  String get meSignedUp => 'Med sedan';

  @override
  String get meDifferentProducts => 'Olika produkter';

  @override
  String get meDifferentStores => 'Olika butiker';

  @override
  String get meScansPerSession => 'Skanningar per besök';

  @override
  String get meTimeScanning => 'Skanningstid';

  @override
  String get meWaiting => 'Väntar på telefonen';

  @override
  String get meDeviceId => 'Enhets-ID';

  @override
  String get sessionTitle => 'Skanningsbesök';

  @override
  String get lookTitle => 'Utseende';

  @override
  String get lookTheme => 'Tema';

  @override
  String get lookLight => 'Ljust';

  @override
  String get lookDark => 'Mörkt';

  @override
  String get lookPhone => 'Telefon';

  @override
  String get lookPhoneNote =>
      '”Telefon” följer telefonens inställning för ljust eller mörkt.';

  @override
  String get storeSentLater => 'Butiken skickas med ditt första pris.';

  @override
  String get storeRequired => 'Obligatoriskt';

  @override
  String get storeAddTitle => 'Lägg till butik';

  @override
  String get storeReadingAddress => 'Läser adressen';

  @override
  String get storeName => 'Butikens namn';

  @override
  String get storeChain => 'Kedja (valfritt)';

  @override
  String get storeCity => 'Ort';

  @override
  String get storeState => 'Län (valfritt)';

  @override
  String get storeRegion => 'Region (valfritt)';

  @override
  String get storeCountry => 'Landskod';

  @override
  String get storeCountryHelp => 'Två bokstäver, till exempel EE eller US';

  @override
  String get storeCountryError => 'Två bokstäver';

  @override
  String get storeAddButton => 'Lägg till';

  @override
  String get storePositionFailed => 'Det gick inte att hitta din position.';

  @override
  String get storeLoadFailed => 'Det gick inte att läsa in butiker.';

  @override
  String storeSeenBefore(String city) {
    return '$city · sedd här förut';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · tillagd på den här telefonen';
  }

  @override
  String get storeWithin => 'Inom';

  @override
  String get storeOpenSettings => 'Inställningar';

  @override
  String get storeFinding => 'Söker butiker nära dig';

  @override
  String storeNoNameMatch(String distance) {
    return 'Ingen butik med det namnet inom $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Ingen butik är känd inom $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'Ingen butik från tidigare besök finns i närheten.';

  @override
  String get productReadFailed => 'Det gick inte att läsa produkterna.';

  @override
  String get productScan => 'Skanna en produkt';

  @override
  String get productUnknown =>
      'Ingen har registrerat den här produkten än. Skanna dess prislapp under Skanna för att lägga in det första priset.';

  @override
  String get productLookupFailed =>
      'Det gick inte att slå upp produkten. Kontrollera täckningen.';

  @override
  String get productLookingUp => 'Söker...';

  @override
  String get productTitle => 'Produkter';

  @override
  String get productTrends => 'Trender';

  @override
  String get productSearch => 'Produktnamn eller UPC';

  @override
  String get productNoneFound => 'Inga produkter hittades.';

  @override
  String get productLoadMore => 'Visa fler';

  @override
  String get productListUpdating => 'Uppdaterar produktlistan på telefonen...';

  @override
  String get productListMissing => 'Produktlistan finns inte på telefonen än.';

  @override
  String get productListProgress => 'Uppdaterar produktlistan';

  @override
  String productListFailed(String error) {
    return 'Det gick inte att uppdatera produktlistan. $error';
  }

  @override
  String get trendReadPricesFailed => 'Det gick inte att läsa priserna.';

  @override
  String get trendReadFailed => 'Det gick inte att läsa pristrenden.';

  @override
  String get trendTitle => 'Priser';

  @override
  String get trendNoPrices =>
      'Inga priser har registrerats för den här produkten än. Skanna dess prislapp under Skanna för att lägga in det första.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · typiskt pris';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency per $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Från $low till $high';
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
      other: '$stores butiker',
      one: '1 butik',
    );
    return '$_temp0 från $_temp1, senast $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bara $count priser hittills, så ta det med försiktighet.',
      one: 'Bara ett pris hittills, så det är kanske inte typiskt.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Priserna är $days dagar gamla.',
      one: 'Priserna är 1 dag gamla.',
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
    return 'Per region, per $unit';
  }

  @override
  String get trendWholeCountry => 'Hela landet';

  @override
  String get trendNoPricesHere => 'Inga priser här än.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'En trend kräver priser från två olika månader. Hittills finns bara $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Medianpris per $unit och månad, från $first till $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser',
      one: '1 pris',
    );
    return '$_temp0 · förpackning $size $unit';
  }

  @override
  String get trendPackSmaller => 'Förpackningen har blivit mindre.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area över tid, per $unit';
  }

  @override
  String get trendMineFailed => 'Det gick inte att läsa dina priser.';

  @override
  String get trendNothingToCompare =>
      'Inget att jämföra än. En produkt visas här när den har priser från två olika månader.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Medianförändring i jämförpris för $count produkter du skannat',
      one: 'Förändring i jämförpris för den 1 produkt du skannat',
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
    return '$first till $latest $currency per $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first till $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skanningar',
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
          '$count skanningar som finns kvar på telefonen är inte medräknade än.',
      one: '$count skanning som finns kvar på telefonen är inte medräknad än.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Inga skanningsbesök än.';

  @override
  String get sessionLoadMore => 'Visa fler';

  @override
  String get sentFilterTooltip => 'Filtrera på status';

  @override
  String get sentFilterAll => 'Alla';

  @override
  String get sentLegend => 'Teckenförklaring';

  @override
  String get sentNothing => 'Inget har skickats än.';

  @override
  String get sentLoadMore => 'Visa fler';

  @override
  String get scanTitle => 'Skanna streckkoden';

  @override
  String get scanBadRead => 'Streckkoden lästes inte rätt. Fortsätt försöka.';

  @override
  String get scanShopCode =>
      'Det är butikens egen kod, inte produktens streckkod.';

  @override
  String get scanHold => 'Håll streckkoden inom ramen.';

  @override
  String get scanSkip => 'Hoppa över';

  @override
  String get scanNoCamera =>
      'Kameran är inte tillgänglig. Tillåt kameraåtkomst i appens inställningar.';

  @override
  String get scanTorch => 'Ficklampa';

  @override
  String get awardNoLevel => 'Ingen nivå än';

  @override
  String get awardProgressLabel => 'Framsteg mot nästa nivå';

  @override
  String get awardTop => 'Du har nått högsta nivån.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skanningar',
      one: '1 skanning',
    );
    return '$scans av $_temp0. $remaining kvar till $level.';
  }

  @override
  String get awardEarned => 'Uppnådd';

  @override
  String get awardNotEarned => 'Inte uppnådd än';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skanningar',
      one: '1 skanning',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Fönstershoppare';

  @override
  String get awardBargainHunter => 'Fyndjägare';

  @override
  String get awardPriceSleuth => 'Prisdetektiv';

  @override
  String get awardMarketWatcher => 'Marknadsbevakare';

  @override
  String get awardInflationOracle => 'Inflationsorakel';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veckor i rad',
      one: '1 vecka i rad',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Framsteg mot veckomålet';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veckomålet nått: $count skanningar.',
      one: 'Veckomålet nått: 1 skanning.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skanningar',
      one: '1 skanning',
    );
    return '$done av $_temp0 den här veckan.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Felsökningsversion: server $server';
  }

  @override
  String get meServerLocal => 'Lokal';

  @override
  String get meServerProduction => 'Produktion';

  @override
  String get meServerAddressInvalid =>
      'Serveradressen i den här versionen är ogiltig.';

  @override
  String get meServerAddressInsecure =>
      'Den här versionen kräver en säker (https) serveradress.';

  @override
  String get serverPhotoPurged =>
      'Fotot togs bort innan det hann läsas. Fyll i uppgifterna och skicka igen.';

  @override
  String get serverGaveUp =>
      'Priset kunde inte läsas. Rätta det och skicka igen.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Streckkoden på lappen hör till en annan vara.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'I den här kedjan används lappens streckkod redan för en annan vara.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'I den här butiken används lappens streckkod redan för en annan vara.';

  @override
  String get serverNoBarcode =>
      'Ingen streckkod skannades eller lästes från fotot.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Streckkoden på lappen ($tag) och på varan ($product) är olika. Vilken är rätt?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code är ingen giltig streckkod.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code är ingen streckkod för en vara. Skanna den på varan.';
  }

  @override
  String get serverNoPrice => 'Inget pris angavs eller lästes från lappen.';

  @override
  String get serverPriceNotPositive => 'Priset måste vara högre än 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Det inskrivna priset $typed skiljer sig från priset på lappen, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Ingen valuta angavs eller lästes från lappen.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency är ingen känd valutakod.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Valutan är $currency, men priserna i den här butiken är i $local.';
  }

  @override
  String get serverNeedsName => 'En ny produkt behöver ett namn.';

  @override
  String get serverNeedsSize => 'En ny produkt behöver en storlek.';

  @override
  String get serverSizeNotPositive => 'Storleken måste vara större än 0.';

  @override
  String get serverNeedsUnit => 'En ny produkt behöver en enhet.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilo',
      'litre': 'per liter',
      'piece': 'per styck',
      'other': 'per enhet',
    });
    return 'Det här ligger långt från det vanliga priset på cirka $median $currency $_temp0. Kontrollera och skicka igen om det stämmer.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'per kilo',
      'litre': 'per liter',
      'piece': 'per styck',
      'other': 'per enhet',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'i kilo',
      'litre': 'i liter',
      'piece': 'i styck',
      'other': 'i en annan enhet',
    });
    return 'Lappens jämförpris är $_temp0, men storleken är angiven $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilo',
      'litre': 'per liter',
      'piece': 'per styck',
      'other': 'per enhet',
    });
    return 'Priset delat med storleken blir $actual $_temp0, men på lappen står det $printed.';
  }

  @override
  String get meLanguage => 'Språk';

  @override
  String get camWhere => 'Var är du?';

  @override
  String get camStripStore => 'Butik';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Kontroll';

  @override
  String get meAutoVerify => 'Verifiera automatiskt';

  @override
  String get meAutoVerifyDetail =>
      'Av: du kontrollerar varje pris innan det sparas. På: tydligt lästa priser sparas utan att fråga; allt oklart väntar fortfarande på dig.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priser sparade',
      one: '$count pris sparat',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Uppdatering krävs';

  @override
  String get updateBody =>
      'Den här versionen av appen är för gammal för de senaste priserna. Uppdatera den.';

  @override
  String get updateButton => 'Uppdatera';

  @override
  String get updateCheckAgain => 'Kontrollera igen';

  @override
  String get updateOffer => 'En nyare version av appen finns.';

  @override
  String get updateLater => 'Senare';

  @override
  String get meSimulateOldApp => 'Visa uppdateringsskärmen';

  @override
  String get trendsFailed => 'Det gick inte att hämta trenderna.';

  @override
  String get trendsIndexTitle => 'Hur mycket har priserna stigit?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Jämförda månader: $months';
  }

  @override
  String get trendsYear => '12 månader';

  @override
  String get trendsEverything => 'Allt';

  @override
  String get trendsAllProducts => 'Alla varor';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Första månaden är 100. Tryck på linjen för att se en månad.';

  @override
  String get trendsMoversTitle => 'Största förändringarna på ett år';

  @override
  String get trendsRose => 'Stiger mest';

  @override
  String get trendsFell => 'Sjunker mest';

  @override
  String get trendsNoFallers => 'Inget pris har sjunkit.';

  @override
  String get trendsShrinkTitle => 'Mindre förpackningar';

  @override
  String trendsShrinkCount(int count) {
    return 'Varor som blivit mindre i år: $count';
  }

  @override
  String get trendsShrinkNone => 'Inga mindre förpackningar hittades.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Hyllpris $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change per $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Butiker: $count';
  }

  @override
  String get trendsShowAll => 'Visa alla';

  @override
  String get trendsChainsTitle => 'Vilka kedjor är billigast?';

  @override
  String get trendsChainsHint =>
      'Jämfört med det vanliga priset för samma varor, senaste 6 månaderna.';

  @override
  String trendsCheaper(String size) {
    return '$size billigare';
  }

  @override
  String trendsDearer(String size) {
    return '$size dyrare';
  }

  @override
  String get trendsTypical => 'Som vanligt';

  @override
  String get trendsSalesTitle => 'Hur ofta är det rea?';

  @override
  String get trendsNotEnough =>
      'Inte tillräckligt många priser än. Lägg till fler för att hjälpa.';

  @override
  String get trendsMine => 'Mina skanningar';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Priser: $prices · Varor: $products · Butiker: $stores';
  }

  @override
  String get catDairy => 'Mejeri';

  @override
  String get catBakery => 'Bröd';

  @override
  String get catMeat => 'Kött och fisk';

  @override
  String get catPantry => 'Skafferi';

  @override
  String get catFrozen => 'Fryst';

  @override
  String get catDrinks => 'Drycker';

  @override
  String get catSnacks => 'Snacks';

  @override
  String get catHousehold => 'Hushåll';

  @override
  String get catPersonal => 'Hygien';

  @override
  String get catBaby => 'Baby och husdjur';

  @override
  String get catOther => 'Övrigt';

  @override
  String get meDistanceUnits => 'Avståndsenhet';

  @override
  String get meKilometres => 'Kilometer';

  @override
  String get meMiles => 'Miles (engelska)';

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
    return 'Allt klart. $saved.';
  }

  @override
  String get checkBackToScan => 'Tillbaka till skanning';

  @override
  String get goalTitle => 'Vårt mål';

  @override
  String get goalOpenHeading =>
      'En öppen samling över vad saker verkligen kostar';

  @override
  String get goalOpenBody =>
      'Price Scout finns för att tillsammans bygga upp en samling riktiga hyllpriser, insamlade av människor som du, en prisetikett i taget. Den är oberoende av alla regeringar och företag.';

  @override
  String get goalIndependentBody =>
      'Officiella inflationssiffror kommer från regeringar och stora organisationer och kan vara sena, utjämnade eller svåra att kontrollera. Vi tycker att alla ska kunna se vad priserna verkligen gör.';

  @override
  String get goalHowHeading => 'Så fungerar det';

  @override
  String get goalHowBody =>
      'Varje pris du skannar lägger en liten bit till en gemensam bild. Med tiden visar bitarna hur priset på samma vara förändras, butik för butik och månad för månad.';

  @override
  String get goalAheadHeading => 'Dit vi är på väg';

  @override
  String get goalAheadWorld => 'Samla in priser från hela världen.';

  @override
  String get goalAheadCompare =>
      'Jämföra samma företags varor mellan regioner och länder.';

  @override
  String get goalAheadMonitor =>
      'Följa inflation och krympflation över tid, med verktyg som alla kan använda.';

  @override
  String get goalClosing =>
      'Vi vill samla in så lite uppgifter om dig som möjligt. Under Integritet står exakt vad vi sparar.';

  @override
  String get storeTagBarcode => 'Prislapparna visar produktstreckkoden';

  @override
  String get detailTitle => 'Produktinformation';

  @override
  String get detailBrand => 'Märke';

  @override
  String get detailBarcode => 'Streckkod';

  @override
  String get detailShopCode => 'Butikskod';

  @override
  String get detailGrade => 'Klass';

  @override
  String get detailLowest => 'Lägsta';

  @override
  String get detailHighest => 'Högsta';

  @override
  String get detailLatest => 'Senaste pris';

  @override
  String get detailStores => 'Butiker';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Ungefär $price $currency för $size';
  }

  @override
  String get detailRegularOnly =>
      'Ordinarie priser från de senaste 180 dagarna. Kampanj- och kortpriser räknas inte.';

  @override
  String detailSince(String change, String month) {
    return '$change sedan $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Sökte igenom dina senaste $count sparade priser.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Jämförpris på etiketten: $price';
  }

  @override
  String get storeWhichOne => 'Vilken butik är du i?';

  @override
  String get storeNoneOfThese => 'Ingen av dessa';

  @override
  String get offlineBanner =>
      'Kan inte ansluta. Skanningar sparas och skickas senare.';

  @override
  String offlineWaiting(int count) {
    return 'Väntar på att skickas: $count';
  }

  @override
  String get meDebugging => 'Felsökning';

  @override
  String get meDebuggingDetail =>
      'Extra verktyg för att undersöka problem med appen.';

  @override
  String get fixSavePhoto => 'Spara fotot på telefonen';

  @override
  String get fixPhotoSaved => 'Fotot sparades i Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Fotot kunde inte sparas.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency för $size';
  }

  @override
  String get messagesTitle => 'Meddelanden';

  @override
  String get messagesIntro =>
      'Skriv till oss om ett problem eller en idé. Våra svar visas här. Appen letar efter svar när den startar och en gång i timmen medan den är öppen.';

  @override
  String get messagesEmpty => 'Inga meddelanden än.';

  @override
  String get messagesHint => 'Ditt meddelande';

  @override
  String get messagesSend => 'Skicka';

  @override
  String get messagesYou => 'Du';

  @override
  String get messagesNew => 'Nytt';

  @override
  String get messagesLimited =>
      'Du har skickat många meddelanden idag. Vänta på ett svar.';

  @override
  String get messagesSendFailed =>
      'Meddelandet skickades inte. Kontrollera anslutningen och försök igen.';

  @override
  String get privacyMessagesHeading => 'Meddelanden till oss';

  @override
  String get privacyMessagesBody =>
      'Om du skriver till oss från profilskärmen sparar vi ditt meddelande och vårt svar tillsammans med ditt slumpmässiga ID, så att vi kan svara dig. Skriv inte ditt namn, dina kontaktuppgifter eller något privat i ett meddelande. Bara vi kan läsa dem; de visas aldrig för andra. Vi sparar dem tills du raderar dina data.';
}
