// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get commonCancel => 'Mégse';

  @override
  String get commonDiscard => 'Elvetés';

  @override
  String get commonKeep => 'Megtartás';

  @override
  String get commonDone => 'Kész';

  @override
  String get commonTryAgain => 'Újra';

  @override
  String get commonVerify => 'Jóváhagyás';

  @override
  String get commonEdit => 'Szerkesztés';

  @override
  String get commonChange => 'Módosítás';

  @override
  String get commonGotIt => 'Értem';

  @override
  String get commonTakePhoto => 'Ár beolvasása';

  @override
  String get fixNoTagNumber =>
      'Az árcímkéről nem sikerült vonalkódszámot olvasni.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'A címkén lévő $code szám nem teljes vonalkód, ezért nem használjuk.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'A címkén lévő $code szám a bolt saját száma, nem termékvonalkód.';
  }

  @override
  String get fixCouldNotDiscard => 'Nem sikerült elvetni.';

  @override
  String get fixCouldNotRead => 'Ezt az árat nem sikerült betölteni.';

  @override
  String get fixScanTitle => 'Olvassa be a termék vonalkódját';

  @override
  String fixUseShelfCode(String code) {
    return 'Ugyanaz, mint a címkén: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'A címkén és a terméken lévő vonalkód eltér. Melyik a helyes?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Címke: $tag\nTermék: $product';
  }

  @override
  String get fixUseTagCode => 'A címke kódját használom';

  @override
  String get fixUseProductCode => 'A termék kódját használom';

  @override
  String get fixDecodedFromPhoto => 'A fotóról olvasva';

  @override
  String get fixReadFromDigits => 'A nyomtatott számjegyekből olvasva';

  @override
  String get fixFromTag => 'Az árcímkéről';

  @override
  String get fixCopiedFromShelf => 'Az árcímkéről másolva';

  @override
  String get fixScannedFromProduct => 'A termékről beolvasva';

  @override
  String get fixScanToVerify =>
      'Az ár jóváhagyásához olvassa be a termék vonalkódját.';

  @override
  String get fixAlreadySent => 'Ezt az árat már elküldte.';

  @override
  String get fixCouldNotSave => 'Nem sikerült menteni.';

  @override
  String get fixTitleVerify => 'Ár jóváhagyása';

  @override
  String get fixTitleEditBarcodes => 'Vonalkódok szerkesztése';

  @override
  String fixNextOf(int total, int position) {
    return 'Következő ($total közül): $position';
  }

  @override
  String get fixSaveChanges => 'Módosítások mentése';

  @override
  String get fixPhotoLabel => 'Árcímke fotója';

  @override
  String get fixPhotoError => 'A fotó nem jeleníthető meg.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ellenőrizendő mező',
      one: '1 ellenőrizendő mező',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Ez az ár már nem módosítható.';

  @override
  String fixPhotoTaken(String time) {
    return 'A fotó ideje: $time';
  }

  @override
  String get fixShelfCodeLabel => 'Vonalkód a címkén';

  @override
  String get fixProductBarcodeLabel => 'Vonalkód a terméken';

  @override
  String get fixBarcodesMatch => 'A címke és a csomagolás vonalkódja egyezik';

  @override
  String get fixNoProductCode =>
      'Nem sikerült termékvonalkódot olvasni. Olvassa be a terméken lévőt.';

  @override
  String get fixScanProductButton => 'Termékkód beolvasása';

  @override
  String get fixCardLabelPhoto => 'Címke fotója';

  @override
  String get chipWaiting => 'Feltöltésre vár';

  @override
  String get chipUploading => 'Feltöltés';

  @override
  String get chipUploadRefused => 'Feltöltés elutasítva';

  @override
  String get modelStatusUnknown => 'Ismeretlen';

  @override
  String get modelStatusPending => 'Feldolgozás';

  @override
  String get modelStatusAccepted => 'Elfogadva';

  @override
  String get modelStatusNeedsReview => 'Adat hiányzik';

  @override
  String get modelStatusRejected => 'Elutasítva';

  @override
  String get modelStatusAwaitingVerification => 'Jóváhagyható';

  @override
  String get modelPriceTypeUnknown => 'Ismeretlen';

  @override
  String get modelPriceTypeRegular => 'Normál';

  @override
  String get modelPriceTypePromotion => 'Akció';

  @override
  String get modelPriceTypeLoyalty => 'Hűségkártya';

  @override
  String tagSale(String now, String regular) {
    return 'Akció: $now (eredetileg $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Dátum a címkén: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Ajánlat: $count darab $total ($each darabonként). Egy darab önmagában drágább lehet.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Az ár eddig érvényes: $date.';
  }

  @override
  String tagSays(String badge) {
    return 'A címkén: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Talán ez a vonalkód: $code';
  }

  @override
  String get tagUseThisCode => 'Ezt a kódot használom';

  @override
  String get tagDiffers => 'Ez a vonalkód eltér a címkén lévő számtól.';

  @override
  String tagProbably(String name) {
    return 'Valószínűleg: $name';
  }

  @override
  String get tagUseThis => 'Ezt választom';

  @override
  String get entryMarkConfident => 'A fotóról olvasva';

  @override
  String get entryMarkCheck => 'Ellenőrizze';

  @override
  String get entryMarkNotRead => 'Nem olvasható';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Ellenőrizze. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Nem olvasható. $note';
  }

  @override
  String get entryAddDeposit => 'Betétdíj hozzáadása';

  @override
  String get entryDeposit => 'Betétdíj';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'A pénztárnál: $total $currency';
  }

  @override
  String get entryPrice => 'Ár';

  @override
  String get entryCurrency => 'Pénznem';

  @override
  String get entryUnitPrice => 'Egységár a címkén (nem kötelező)';

  @override
  String get entryProductName => 'Termék neve';

  @override
  String get entryRequired => 'Kötelező';

  @override
  String get entryEnglishName => 'Angol név';

  @override
  String get entryEnglishNameOptional => 'Angol név (nem kötelező)';

  @override
  String get entryBrand => 'Márka (nem kötelező)';

  @override
  String get entrySize => 'Kiszerelés';

  @override
  String get entryUnit => 'Egység';

  @override
  String get entryBadBarcode =>
      'Érvénytelen vonalkód. Ellenőrizze a számjegyeket, vagy törölje a mezőt.';

  @override
  String get entryShopCode =>
      'Ez a bolt saját kódja, nem termékvonalkód. Olvassa be a terméken lévőt.';

  @override
  String get entryUnknownCurrency => 'Ismeretlen kód';

  @override
  String get entryEnterPrice => 'Adja meg az árat';

  @override
  String entryNoDecimals(String currency) {
    return 'A(z) $currency pénznemnek nincs tizedese. Csak számjegyeket írjon.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Legfeljebb $decimals tizedesjeggyel írja be az árat',
      one: 'Legfeljebb 1 tizedesjeggyel írja be az árat',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted =>
      'Írja be a betétdíjat a nyomtatott formában';

  @override
  String get entryEnterSize => 'Adja meg a kiszerelést';

  @override
  String get entryDigitsOnly =>
      'Csak számjegyeket írjon, ezres elválasztó nélkül';

  @override
  String get entryPickUnit => 'Válasszon egységet';

  @override
  String get entryUnitPriceAsPrinted =>
      'Írja be az egységárat a nyomtatott formában';

  @override
  String get camStepStore => 'Válassza ki a boltot';

  @override
  String get camStepPhotograph => 'Olvassa be az árcímkéket';

  @override
  String get camStepCheck => 'Ellenőrizze az árakat';

  @override
  String get camChooseFromGallery => 'Választás a galériából';

  @override
  String get camCheckLink => 'Ellenőrzés →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elemet nem sikerült elküldeni',
      one: '$count elemet nem sikerült elküldeni',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Nem sikerült megnyitni a galériát.';

  @override
  String get camNotAPicture => 'Ez a fájl nem olvasható képként.';

  @override
  String get camCameraUnavailable =>
      'A kamera nem használható. Ellenőrizze az engedélyt a beállításokban.';

  @override
  String get camPhotoFailed => 'Nem sikerült fotót készíteni.';

  @override
  String get camSaveFailed =>
      'Nem sikerült menteni a telefonra. Ellenőrizze a szabad helyet.';

  @override
  String get camAlreadySent => 'Ezt már elküldte.';

  @override
  String get camHintPoint =>
      'Irányítsa a kamerát az árcímkékre, és koppintson az Ár beolvasása gombra.';

  @override
  String get camHintShelf =>
      'Egy címke vagy egy egész polc, mindkettő működik.';

  @override
  String get camHintDone =>
      'Ha végzett, koppintson a Kész gombra, majd ellenőrizze az árakat.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotó',
      one: '1 fotó',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galéria';

  @override
  String get camUndoLast => 'Utolsó törlése';

  @override
  String get checkTitle => 'Árak ellenőrzése';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ellenőrizendő ár',
      one: '1 ellenőrizendő ár',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count küldése még folyamatban.',
      one: '$count küldése még folyamatban.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'A jóváhagyás nem sikerült, húzza le, és próbálja újra:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'A jóváhagyás nem sikerült:\n$names';
  }

  @override
  String get checkNoPrice => 'Nincs ár';

  @override
  String get checkNeedsBarcode => 'Termékkód szükséges';

  @override
  String get checkBarcodesDiffer => 'Eltérő kódok';

  @override
  String get checkNeedsLook => 'Nézze meg';

  @override
  String checkProcessingHeading(int count) {
    return 'Még nincs kész ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Fotó készült: $time';
  }

  @override
  String get checkPhotoSending =>
      'Küldés folyamatban. Az árat később ellenőrizheti.';

  @override
  String get checkPhotoProcessing =>
      'Feldolgozás folyamatban. Az árat később ellenőrizheti.';

  @override
  String get checkNothing =>
      'Még nincs mit ellenőrizni. A fotókat elküldés után olvassuk be; a frissítéshez húzza le.';

  @override
  String checkNeedHeading(int count) {
    return 'Megnézendő ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Áreltérés ($count)';
  }

  @override
  String get checkNeedsDiscrepancy => 'Nem egyezik a címke egységárával';

  @override
  String get checkDismissAll => 'Összes elvetése';

  @override
  String checkDismissTitle(int count) {
    return 'Összes elvetése ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Ezek közül semmi sincs rögzítve. Az elvetés véglegesen törli ezeket az árakat és a fotóikat.';

  @override
  String checkDismissFailed(String names) {
    return 'Nem sikerült elvetni:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Kész ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Megnézem: $count';
  }

  @override
  String get checkAcceptAll => 'Mind elfogadása';

  @override
  String checkAcceptAllCount(int count) {
    return 'Mind elfogadása ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Előbb mindegyiket meg kell nézni: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Elfogadva: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count megnézendő',
      one: '$count megnézendő',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sikertelen',
      one: '$count sikertelen',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elfogad $count árat?',
      one: 'Elfogad 1 árat?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count a listán marad: $why.',
      one: '$count a listán marad: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return '$count elfogadása';
  }

  @override
  String get checkDiscardTitle => 'Elveti ezt az árat?';

  @override
  String get checkDiscardMessage =>
      'Még nincs rögzítve. Az elvetéssel a fotójával együtt végleg törlődik.';

  @override
  String get checkFlagNotReady => 'nincs kész';

  @override
  String get checkFlagProductBarcode => 'termékkód szükséges';

  @override
  String get checkFlagBarcodesDiffer => 'eltérő kódok';

  @override
  String get checkFlagNoPrice => 'nincs ár';

  @override
  String get checkFlagNoCurrency => 'nincs pénznem';

  @override
  String get checkFlagNoName => 'nincs név';

  @override
  String get checkFlagNoSize => 'nincs kiszerelés';

  @override
  String get checkFlagPrice => 'ár ellenőrzése';

  @override
  String get checkFlagCurrency => 'pénznem ellenőrzése';

  @override
  String get checkFlagDeposit => 'betétdíj ellenőrzése';

  @override
  String get checkFlagSize => 'kiszerelés ellenőrzése';

  @override
  String get checkFlagUnit => 'egység ellenőrzése';

  @override
  String get checkFlagName => 'név ellenőrzése';

  @override
  String get checkFlagSaleDate => 'akció dátumának ellenőrzése';

  @override
  String get checkFlagReview => 'ellenőrizze';

  @override
  String get historyTitle => 'Előzmények';

  @override
  String get historyFilterToCheck => 'Ellenőrizendő';

  @override
  String get historyFilterInProgress => 'Folyamatban';

  @override
  String get historyFilterProblems => 'Problémák';

  @override
  String get historyFilterAll => 'Mind';

  @override
  String get historyReadFailed => 'Nem sikerült betölteni az árait.';

  @override
  String get historyDiscardMessage =>
      'Még nem lett elküldve. Az elvetéssel a fotójával együtt végleg törlődik a telefonról.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentett ár nem olvasható ezen a telefonon.',
      one: '$count mentett ár nem olvasható ezen a telefonon.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Ellenőrizendő ($count)';
  }

  @override
  String get historyYourPrices => 'Az Ön árai';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count probléma',
      one: '1 probléma',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folyamatban',
      one: '$count folyamatban',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Még nincs itt semmi.';

  @override
  String get historyLoadMore => 'Továbbiak betöltése';

  @override
  String get historyFilterTooltip => 'Szűrés állapot szerint';

  @override
  String get historyLabelPhoto => 'Címke fotója';

  @override
  String get historyRetryNow => 'Újrapróbálás most';

  @override
  String get netBadSignIn =>
      'Nem sikerült bejelentkezni. Próbálja újra egy perc múlva.';

  @override
  String get netUnexpectedReply =>
      'Valami hiba történt. Próbálja újra egy perc múlva.';

  @override
  String get netTimeout => 'Ez túl sokáig tartott. Próbálja újra.';

  @override
  String get netUnreachable =>
      'Nem sikerült csatlakozni. Ellenőrizze a jelet, és próbálja újra.';

  @override
  String get netRequestFailed =>
      'Valami hiba történt. Próbálja újra egy perc múlva.';

  @override
  String get netServerProblem =>
      'Valami hiba történt. Próbálja újra egy perc múlva.';

  @override
  String get netPhotoMissing => 'Az árhoz tartozó fotó hiányzik.';

  @override
  String get netUploadFailed => 'A feltöltés nem sikerült.';

  @override
  String get netCatalogFailed => 'Nem sikerült frissíteni a terméklistát.';

  @override
  String get netLocationOff => 'A helymeghatározás ki van kapcsolva.';

  @override
  String get netLocationNeeded =>
      'Helyhozzáférés szükséges a bolt megtalálásához, ahol éppen jár.';

  @override
  String get netLocationBlocked =>
      'A helyhozzáférés le van tiltva. Engedélyezze az alkalmazás beállításaiban.';

  @override
  String get netLocationApproximate =>
      'Csak a hozzávetőleges hely engedélyezett. Kapcsolja be a pontos helyet az alkalmazás beállításaiban.';

  @override
  String get netLocationNoFix =>
      'Nem sikerült meghatározni a helyzetét. Menjen közelebb egy ablakhoz, és próbálja újra.';

  @override
  String get listUnnamedItem => 'Névtelen tétel';

  @override
  String get listLoading => 'Betöltés';

  @override
  String get listRetry => 'Újra';

  @override
  String get listNavAdd => 'Beolvasás';

  @override
  String get listNavProducts => 'Termékek';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Hogyan működik';

  @override
  String get infoStepsHeading => 'Árak beolvasása lépésről lépésre';

  @override
  String infoStep1(String scanTab) {
    return 'Nyissa meg a „$scanTab” lapot, és válassza ki az üzletet, ahol van. Mindig válassza ki az üzletet, hogy az árak a megfelelő helyre kerüljenek.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Koppintson a „$scanTags” gombra, és fényképezze le az árcédulákat. Készítsen annyi fotót, amennyit szeretne, majd koppintson a „$done” gombra.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Ellenőrizze az árakat. Koppintson a „$verify” gombra egy ár megtekintéséhez, vagy az „$acceptAll” gombra, ha minden ár jól olvasható.';
  }

  @override
  String get infoTagHeading => 'Egy árcédula';

  @override
  String get infoTagBody =>
      'Töltse ki a képkockát az árcédulával, hogy az ár és a vonalkód éles legyen. Azok az üzletek, amelyek a listában vonalkód-szimbólummal szerepelnek, a termék vonalkódját (UPC) az árcédulára nyomtatják. Náluk az árcédula önmagában mindent tartalmaz, és a terméket nem kell a képbe venni. Más üzleteknél vegye a képbe a terméket is, hogy annak vonalkódja látszódjon.';

  @override
  String get infoShelfHeading => 'Több árcédula';

  @override
  String get infoShelfBody =>
      'Fényképezzen le egy egész polcot egyszerre. Minden cédula külön ár lesz. Lépjen hátrébb, amíg az összes cédula elfér, és tartsa nyugodtan a telefont.';

  @override
  String get infoBarcodeHeading => 'Vonalkód beolvasása';

  @override
  String get infoBarcodeBody =>
      'Csak a vonalkód-szimbólum nélküli üzletekben kell, ahol az árcédulán nincs termékvonalkód. Olvassa be a csomagoláson lévőt, és tartsa a keretben.';

  @override
  String get infoTipsHeading => 'Jó tudni';

  @override
  String get infoTip1 =>
      'A fotók a telefonján maradnak, és kapcsolat esetén kerülnek elküldésre.';

  @override
  String get infoTip2 => 'A nem egyértelmű árakat Önre hagyjuk ellenőrzésre.';

  @override
  String get utilUnderMinute => '1 percnél kevesebb';

  @override
  String utilMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String utilHours(int hours) {
    return '$hours óra';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours óra $minutes perc';
  }

  @override
  String get privacyTitle => 'Adatvédelem és feltételek';

  @override
  String get privacyWhoHeading => 'Ki Ön';

  @override
  String get privacyWhoBody =>
      'Nem kérjük a nevét, e-mail-címét vagy telefonszámát, és nincs fiók, amelybe be kellene jelentkezni. Az alkalmazás minden telepítéshez véletlenszerű azonosítót ad, hogy a kiszolgáló tudja, mely beolvasások származnak ugyanabból az alkalmazásból. Újratelepítéskor új készül.';

  @override
  String get privacyKeepHeading => 'Mit tárolunk';

  @override
  String get privacyKeepBody =>
      'Minden beolvasásnál: a vonalkódokat, az árat és a termék adatait, a boltot, az időpontot és az Ön véletlenszerű azonosítóját. Ezekből a kiszolgáló munkamenetekbe is csoportosítja a beolvasásokat, így tudja, hogy az azonosító mely boltokban és mikor olvasott be. A technikai naplók minden kérésnél rögzítik az azonosítót. Amikor egy telefon először regisztrál, a szerver az internetcímét is rögzíti, hogy kiszűrje a tömeges regisztrációkat. A címet 30 nap után töröljük, vagy azonnal, amikor törlöd az adataidat.';

  @override
  String get privacyNoAdsHeading => 'Nincs reklám, nincs követés';

  @override
  String get privacyNoAdsBody =>
      'Nincs reklám, és nem adunk hozzá saját elemző vagy követő eszközt. Az alkalmazás soha nem olvassa a helyzetét a háttérben, és nem küld beolvasásokat, amíg nem látható.';

  @override
  String get privacyLocationHeading => 'Helyzet';

  @override
  String get privacyLocationBody =>
      'A helyzetet csak az alkalmazás használata közben olvassuk: amikor megnyitja az „Árak beolvasása” képernyőt, beolvasást indít, vagy boltot választ vagy ad hozzá. Arra szolgál, hogy megtaláljuk a boltot, ahol jár. A kiszolgáló megkapja a helyzetét a közeli boltok listázásához, és amikor boltot ad hozzá, az a bolt helyeként mentődik. A beolvasások a bolttal mentődnek, nem az Ön helyzetével. A telefon megjegyzi a közeli boltokat, hogy hol kereste őket, és az utoljára választott boltot az akkori helyzetével.';

  @override
  String get privacyPhotosHeading => 'Fotók';

  @override
  String get privacyPhotosBody =>
      'Fotót csak akkor küldünk, ha a termék még nem ismert, vagy nem erősített meg árat. A szerver eltávolítja a rejtett adatokat, például hogy hol és mikor készült, és a címke feldolgozása után törli. Az óránkénti takarítás töröl minden egy óránál régebbi fotót. A küldésre váró fotó a telefonon marad, amíg el nem küldi vagy el nem veti. Hogy ellenőrizhesse az árat, a telefon egy másolatot is megőriz, amíg az árat nem ellenőrzik, vetik el vagy rögzítik, de legfeljebb 7 napig. A címke adatainak kiolvasásához a szerver elküldheti a fotót egy külső MI-szolgáltatásnak, amelynek saját megőrzési szabályai vannak. Árcédulákat és termékeket fotózzon, ne embereket.';

  @override
  String get privacyCompaniesHeading => 'Más cégek';

  @override
  String get privacyCompaniesBody =>
      'A vonalkódokat és a szöveget a telefonján a Google ML Kit olvassa. A Google diagnosztikai és használati adatokat gyűjt belőle, például a telefon típusát és a működés teljesítményét, és akkor is elküldheti, amikor az alkalmazás zárva van. Bolt hozzáadásakor a telefon saját címkeresője működik, amelyet a gyártója vagy a Google üzemeltet. Egyesült államokbeli Walmart áruházban a telefonja megnyithatja a termék oldalát a walmart.com webhelyen, hogy megtalálja a vonalkódját. A Walmart ilyenkor látja a telefon internetcímét, ugyanúgy, mint amikor a webhelyét böngészi.';

  @override
  String get privacyDeletingHeading => 'Adatai törlése';

  @override
  String get privacyDeletingBody =>
      'A profil képernyőn az „Adataim törlése” eltávolítja beolvasásait, munkameneteit és véletlenszerű azonosítóját a kiszolgálóról és erről a telefonról. Az Ön által hozzáadott boltok és terméknevek megmaradnak, anélkül hogy jelezné, ki adta hozzá őket.';

  @override
  String get privacyContactHeading => 'Kapcsolat';

  @override
  String get privacyContactBody =>
      'Kérdések erről a szövegről vagy a kiszolgálón tárolt adatokról: cdavis@nullref.io. A beolvasásait név alapján nem tudjuk megkeresni, mert a kiszolgáló nem ismeri a nevét. Eltávolításukhoz használja az „Adataim törlése” lehetőséget.';

  @override
  String get privacyTermsHeading => 'Felhasználási feltételek';

  @override
  String get privacyTermsBody =>
      'Az elküldött árakat mások is láthatják, és árstatisztikákban felhasználhatjuk, az azonosítója nélkül. Csak azt küldje, amit saját maga látott, és tartsa be a bolt szabályait, ahol éppen jár. Elutasíthatunk bejegyzéseket, vagy letilthatjuk a hamis vagy visszaélő adatokat küldő alkalmazást. Az árak vásárlóktól származnak, lehetnek hibásak vagy elavultak, ezért ne hagyatkozzon rájuk.';

  @override
  String get privacyStoreDataHeading => 'Boltok adatai';

  @override
  String get privacyStoreDataBody =>
      'A boltok neve és helye az OpenStreetMap (© OpenStreetMap közreműködők) és az Overture Maps adatait is tartalmazza.';

  @override
  String get meDeleteTitle => 'Törli az adatait?';

  @override
  String get meDeleteMessage =>
      'Beolvasásai, munkamenetei, szintjei és azonosítója törlődnek a kiszolgálóról, a telefonon várakozó beolvasások pedig elvesznek. Ez nem vonható vissza.';

  @override
  String get meDeleteConfirm => 'Törlés';

  @override
  String get meDeleted => 'Adatait töröltük.';

  @override
  String get meChangeIdTitle => 'Megváltoztatod az eszközazonosítót?';

  @override
  String get meChangeIdMessage =>
      'Ez ugyanaz, mintha új fiókot hoznál létre. Új azonosítót kapsz, a beolvasásaid, munkameneteid és szintjeid a régi azonosítónál maradnak, amelyet nem kaphatsz vissza. Naponta egyszer teheted meg.';

  @override
  String get meChangeIdConfirm => 'Azonosító módosítása';

  @override
  String get meIdChanged => 'Mostantól új eszközazonosítód van.';

  @override
  String get meIdChangeLimited =>
      'Az azonosítót naponta egyszer módosíthatod. Próbáld újra később.';

  @override
  String meNothingDeleted(String reason) {
    return 'Semmi nem törlődött. $reason';
  }

  @override
  String get meAppBuild => 'Alkalmazás verziója';

  @override
  String get meAppBuildCopied => 'Az alkalmazás verziója másolva.';

  @override
  String get meServerBuild => 'Kiszolgáló verziója';

  @override
  String get meServerBuildUnknown => 'ismeretlen';

  @override
  String get meServerBuildCopied => 'A kiszolgáló verziója másolva.';

  @override
  String get meScansSent => 'Elküldött beolvasások';

  @override
  String get meToCheck => 'Ellenőrizendő';

  @override
  String get meAccepted => 'Elfogadva';

  @override
  String get meBeingProcessed => 'Feldolgozás alatt';

  @override
  String get meDeleteData => 'Adataim törlése';

  @override
  String get meHistory => 'Előzmények';

  @override
  String get meAllowUploads => 'Fotófeltöltés engedélyezése';

  @override
  String get meAllowUploadsDetail =>
      'Ki: csak a kamerával készített fotók küldhetők. Be: a galériából is választhat fotót.';

  @override
  String get meAdvanced => 'Speciális';

  @override
  String get meSentCaptures => 'Elküldött felvételek';

  @override
  String get meDetails => 'Részletek';

  @override
  String get meAnonymous => 'Névtelen közreműködő';

  @override
  String get meNoName => 'Nem tárolunk nevet vagy e-mail-címet.';

  @override
  String get meSignedUp => 'Regisztrálva';

  @override
  String get meDifferentProducts => 'Különböző termékek';

  @override
  String get meDifferentStores => 'Különböző boltok';

  @override
  String get meScansPerSession => 'Beolvasás munkamenetenként';

  @override
  String get meTimeScanning => 'Beolvasással töltött idő';

  @override
  String get meWaiting => 'Várakozik ezen a telefonon';

  @override
  String get meDeviceId => 'Eszközazonosító';

  @override
  String get sessionTitle => 'Beolvasási munkamenetek';

  @override
  String get lookTitle => 'Megjelenés';

  @override
  String get lookTheme => 'Téma';

  @override
  String get lookLight => 'Világos';

  @override
  String get lookDark => 'Sötét';

  @override
  String get lookPhone => 'Telefon';

  @override
  String get lookPhoneNote =>
      'A „Telefon” a telefon világos vagy sötét beállítását követi.';

  @override
  String get storeSentLater => 'A boltot az első árával együtt küldjük el.';

  @override
  String get storeRequired => 'Kötelező';

  @override
  String get storeAddTitle => 'Bolt hozzáadása';

  @override
  String get storeReadingAddress => 'Cím beolvasása';

  @override
  String get storeName => 'Bolt neve';

  @override
  String get storeChain => 'Üzletlánc (nem kötelező)';

  @override
  String get storeCity => 'Település';

  @override
  String get storeState => 'Megye vagy tagállam (nem kötelező)';

  @override
  String get storeRegion => 'Régió (nem kötelező)';

  @override
  String get storeCountry => 'Országkód';

  @override
  String get storeCountryHelp => 'Két betű, például EE vagy US';

  @override
  String get storeCountryError => 'Két betű';

  @override
  String get storeAddButton => 'Bolt hozzáadása';

  @override
  String get storePositionFailed => 'Nem sikerült meghatározni a helyzetét.';

  @override
  String get storeLoadFailed => 'Nem sikerült betölteni a boltokat.';

  @override
  String storeSeenBefore(String city) {
    return '$city · már járt itt';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · ezen a telefonon hozzáadva';
  }

  @override
  String get storeWithin => 'Távolság';

  @override
  String get storeOpenSettings => 'Beállítások megnyitása';

  @override
  String get storeFinding => 'Közeli boltok keresése';

  @override
  String storeNoNameMatch(String distance) {
    return 'Nincs ilyen nevű bolt $distance-en belül.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Nem ismerünk boltot $distance-en belül.';
  }

  @override
  String get storeNoneRemembered =>
      'A korábbi látogatásokból nincs bolt a közelben.';

  @override
  String get productReadFailed => 'Nem sikerült betölteni a termékeket.';

  @override
  String get productScan => 'Termék beolvasása';

  @override
  String get productUnknown =>
      'Ezt a terméket még senki sem rögzítette. Olvassa be az árcímkéjét a Beolvasás lapon az első ár hozzáadásához.';

  @override
  String get productLookupFailed =>
      'Nem sikerült megkeresni a terméket. Ellenőrizze a jelet.';

  @override
  String get productLookingUp => 'Keresés...';

  @override
  String get productTitle => 'Termékek';

  @override
  String get productTrends => 'Trendek';

  @override
  String get productSearch => 'Termék neve vagy UPC';

  @override
  String get productNoneFound => 'Nincs találat.';

  @override
  String get productLoadMore => 'Továbbiak betöltése';

  @override
  String get productListUpdating =>
      'A telefonon lévő terméklista frissítése...';

  @override
  String get productListMissing => 'A terméklista még nincs ezen a telefonon.';

  @override
  String get productListProgress => 'Terméklista frissítése';

  @override
  String productListFailed(String error) {
    return 'Nem sikerült frissíteni a terméklistát. $error';
  }

  @override
  String get trendReadPricesFailed => 'Nem sikerült betölteni az árakat.';

  @override
  String get trendReadFailed => 'Nem sikerült betölteni az ártrendet.';

  @override
  String get trendTitle => 'Árak';

  @override
  String get trendNoPrices =>
      'Ehhez a termékhez még nincs rögzített ár. Olvassa be az árcímkéjét a Beolvasás lapon az első hozzáadásához.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · jellemző ár';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency / $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Tartomány: $low–$high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ár',
      one: '1 ár',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores boltból',
      one: '1 boltból',
    );
    return '$_temp0 $_temp1, legutóbbi: $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eddig csak $count ár van, ezért óvatosan kezelje.',
      one: 'Eddig csak egy ár van, lehet, hogy nem jellemző.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ezek az árak $days naposak.',
      one: 'Ezek az árak 1 naposak.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ár',
      one: '1 ár',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Régiónként, $unit egységre';
  }

  @override
  String get trendWholeCountry => 'Az egész ország';

  @override
  String get trendNoPricesHere => 'Itt még nincs ár.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'A trendhez két különböző hónap árai kellenek. Eddig csak ez van: $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Havi medián ár ($unit), $first – $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ár',
      one: '1 ár',
    );
    return '$_temp0 · kiszerelés: $size $unit';
  }

  @override
  String get trendPackSmaller => 'A kiszerelés kisebb lett.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area időbeli alakulása, $unit egységre';
  }

  @override
  String get trendMineFailed => 'Nem sikerült betölteni az árait.';

  @override
  String get trendNothingToCompare =>
      'Még nincs mit összehasonlítani. A termék akkor jelenik meg itt, ha két különböző hónapból vannak árai.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A(z) $count beolvasott termék egységárának középső változása',
      one: 'Az 1 beolvasott termék egységárának változása',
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
    return '$first → $latest $currency / $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first – $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beolvasás',
      one: '1 beolvasás',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count telefonon lévő beolvasás még nincs beleszámítva.',
      one: '$count telefonon lévő beolvasás még nincs beleszámítva.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Még nincs beolvasási munkamenet.';

  @override
  String get sessionLoadMore => 'Továbbiak betöltése';

  @override
  String get sentFilterTooltip => 'Szűrés állapot szerint';

  @override
  String get sentFilterAll => 'Mind';

  @override
  String get sentLegend => 'Jelmagyarázat';

  @override
  String get sentNothing => 'Még nem küldött semmit.';

  @override
  String get sentLoadMore => 'Továbbiak betöltése';

  @override
  String get scanTitle => 'Olvassa be a vonalkódot';

  @override
  String get scanBadRead =>
      'A vonalkód nem olvasódott be helyesen. Próbálja tovább.';

  @override
  String get scanShopCode => 'Ez a bolt saját kódja, nem a termék vonalkódja.';

  @override
  String get scanHold => 'Tartsa a vonalkódot a kereten belül.';

  @override
  String get scanSkip => 'Kihagyás';

  @override
  String get scanNoCamera =>
      'A kamera nem érhető el. Engedélyezze az alkalmazás beállításaiban.';

  @override
  String get scanTorch => 'Zseblámpa';

  @override
  String get awardNoLevel => 'Még nincs szint';

  @override
  String get awardProgressLabel => 'Haladás a következő szintig';

  @override
  String get awardTop => 'Elérte a legmagasabb szintet.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target beolvasás',
      one: '1 beolvasás',
    );
    return '$scans / $_temp0. Még $remaining a(z) $level szintig.';
  }

  @override
  String get awardEarned => 'Megszerezve';

  @override
  String get awardNotEarned => 'Még nincs megszerezve';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beolvasás',
      one: '1 beolvasás',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Kirakatnézegető';

  @override
  String get awardBargainHunter => 'Akcióvadász';

  @override
  String get awardPriceSleuth => 'Árdetektív';

  @override
  String get awardMarketWatcher => 'Piacfigyelő';

  @override
  String get awardInflationOracle => 'Inflációjós';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hetes sorozat',
      one: '1 hetes sorozat',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Haladás a heti cél felé';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heti cél teljesítve: $count beolvasás.',
      one: 'Heti cél teljesítve: 1 beolvasás.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal beolvasás',
      one: '1 beolvasás',
    );
    return '$done / $_temp0 ezen a héten.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Hibakereső verzió: $server kiszolgáló';
  }

  @override
  String get meServerLocal => 'Helyi';

  @override
  String get meServerProduction => 'Éles';

  @override
  String get meServerAddressInvalid =>
      'Az ebben a verzióban lévő kiszolgálócím érvénytelen.';

  @override
  String get meServerAddressInsecure =>
      'Ehhez a verzióhoz biztonságos (https) kiszolgálócím kell.';

  @override
  String get serverPhotoPurged =>
      'A fotót törölték, mielőtt beolvasható lett volna. Adja meg az adatokat, és küldje el újra.';

  @override
  String get serverGaveUp =>
      'Ezt az árat nem sikerült beolvasni. Javítsa ki, és küldje el újra.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'A címkén lévő vonalkód egy másik termékhez tartozik.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Ennél az üzletláncnál a címke vonalkódja már másik termékhez tartozik.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Ebben a boltban a címke vonalkódja már másik termékhez tartozik.';

  @override
  String get serverNoBarcode =>
      'Nem olvastak be vonalkódot, és a fotóról sem sikerült.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'A címkén ($tag) és a terméken ($product) lévő vonalkód eltér. Melyik a helyes?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code nem érvényes vonalkód.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code nem termékvonalkód. Olvassa be a terméken lévőt.';
  }

  @override
  String get serverNoPrice =>
      'Nem adtak meg árat, és a címkéről sem sikerült leolvasni.';

  @override
  String get serverPriceNotPositive => 'Az árnak 0-nál nagyobbnak kell lennie.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'A beírt ár ($typed) eltér a címkén lévőtől ($label).';
  }

  @override
  String get serverNoCurrency =>
      'Nem adtak meg pénznemet, és a címkéről sem sikerült leolvasni.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency nem ismert pénznemkód.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'A pénznem $currency, de ebben az üzletben az árak pénzneme $local.';
  }

  @override
  String get serverNeedsName => 'Az új termékhez név kell.';

  @override
  String get serverNeedsSize => 'Az új termékhez kiszerelés kell.';

  @override
  String get serverSizeNotPositive =>
      'A kiszerelésnek 0-nál nagyobbnak kell lennie.';

  @override
  String get serverNeedsUnit => 'Az új termékhez egység kell.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': '/ kilogramm',
      'litre': '/ liter',
      'piece': '/ darab',
      'other': '/ egység',
    });
    return 'Ez messze van a szokásos, körülbelül $median $currency $_temp0 ártól. Ellenőrizze, és ha helyes, küldje el újra.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'kilogrammra',
      'litre': 'literre',
      'piece': 'darabra',
      'other': 'egységre',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kilogrammban',
      'litre': 'literben',
      'piece': 'darabban',
      'other': 'egységben',
    });
    return 'A címke egységára $_temp0 vonatkozik, a kiszerelés viszont $_temp1 van megadva.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': '/ kilogramm',
      'litre': '/ liter',
      'piece': '/ darab',
      'other': '/ egység',
    });
    return 'Az ár osztva a kiszereléssel $actual $_temp0, a címkén viszont $printed áll.';
  }

  @override
  String get meLanguage => 'Nyelv';

  @override
  String get camWhere => 'Hol van?';

  @override
  String get camStripStore => 'Bolt';

  @override
  String get camStripPhoto => 'Fotó';

  @override
  String get camStripCheck => 'Ellenőrzés';

  @override
  String get meAutoVerify => 'Automatikus jóváhagyás';

  @override
  String get meAutoVerifyDetail =>
      'Ki: mentés előtt minden árat ellenőriz. Be: a tisztán leolvasott árak kérdés nélkül mentődnek; ami nem egyértelmű, továbbra is Önre vár.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ár mentve',
      one: '$count ár mentve',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Frissítés szükséges';

  @override
  String get updateBody =>
      'Az alkalmazásnak ez a verziója túl régi a legfrissebb árakhoz. Kérjük, frissítse.';

  @override
  String get updateButton => 'Frissítés';

  @override
  String get updateCheckAgain => 'Ellenőrzés újra';

  @override
  String get updateOffer => 'Elérhető az alkalmazás újabb verziója.';

  @override
  String get updateLater => 'Később';

  @override
  String get meSimulateOldApp => 'Frissítési képernyő megjelenítése';

  @override
  String get trendsFailed => 'Nem sikerült betölteni a trendeket.';

  @override
  String get trendsIndexTitle => 'Mennyit emelkedtek az árak?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Összehasonlított hónapok: $months';
  }

  @override
  String get trendsYear => '12 hónap';

  @override
  String get trendsEverything => 'Összes';

  @override
  String get trendsAllProducts => 'Minden termék';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Az első hónap 100. Érintse meg a vonalat egy hónap megtekintéséhez.';

  @override
  String get trendsMoversTitle => 'Az év legnagyobb változásai';

  @override
  String get trendsRose => 'Leggyorsabban dráguló';

  @override
  String get trendsFell => 'Leggyorsabban olcsóbbodó';

  @override
  String get trendsNoFallers => 'Egyetlen ár sem csökkent.';

  @override
  String get trendsShrinkTitle => 'Kisebb kiszerelések';

  @override
  String trendsShrinkCount(int count) {
    return 'Idén kisebb lett termékek: $count';
  }

  @override
  String get trendsShrinkNone => 'Nem találtunk kisebb kiszerelést.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Polci ár $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change / $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Üzletek: $count';
  }

  @override
  String get trendsShowAll => 'Összes mutatása';

  @override
  String get trendsChainsTitle => 'Melyik üzletlánc olcsóbb?';

  @override
  String get trendsChainsHint =>
      'Ugyanazon termékek szokásos árához képest, utolsó 6 hónap.';

  @override
  String trendsCheaper(String size) {
    return '$size-kal olcsóbb';
  }

  @override
  String trendsDearer(String size) {
    return '$size-kal drágább';
  }

  @override
  String get trendsTypical => 'Átlagos';

  @override
  String get trendsSalesTitle => 'Milyen gyakran akciós?';

  @override
  String get trendsNotEnough =>
      'Még nincs elég ár ehhez a grafikonhoz. Segítsen újabbakkal.';

  @override
  String get trendsMine => 'Saját beolvasások';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Árak: $prices · Termékek: $products · Üzletek: $stores';
  }

  @override
  String get catDairy => 'Tejtermékek';

  @override
  String get catBakery => 'Pékáru';

  @override
  String get catMeat => 'Hús és hal';

  @override
  String get catPantry => 'Tartós élelmiszer';

  @override
  String get catFrozen => 'Fagyasztott';

  @override
  String get catDrinks => 'Italok';

  @override
  String get catSnacks => 'Nassolnivalók';

  @override
  String get catHousehold => 'Háztartás';

  @override
  String get catPersonal => 'Testápolás';

  @override
  String get catBaby => 'Baba és kisállat';

  @override
  String get catOther => 'Egyéb';

  @override
  String get meDistanceUnits => 'Távolságegység';

  @override
  String get meKilometres => 'Kilométer';

  @override
  String get meMiles => 'Mérföld';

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
    return 'Minden kész. $saved.';
  }

  @override
  String get checkBackToScan => 'Vissza a beolvasáshoz';

  @override
  String get goalTitle => 'A célunk';

  @override
  String get goalOpenHeading =>
      'Nyílt nyilvántartás arról, mi mennyibe kerül valójában';

  @override
  String get goalOpenBody =>
      'A Price Scout célja, hogy közösen építsünk nyilvántartást a valódi polci árakról, amelyeket Önhöz hasonló emberek gyűjtenek, egyszerre egy árcédulát. Független minden kormánytól és vállalattól.';

  @override
  String get goalIndependentBody =>
      'A hivatalos inflációs adatok kormányoktól és nagy szervezetektől származnak, és lehetnek késésben, átlagoltak vagy nehezen ellenőrizhetők. Úgy gondoljuk, mindenkinek látnia kellene, mi történik valójában az árakkal.';

  @override
  String get goalHowHeading => 'Hogyan működik';

  @override
  String get goalHowBody =>
      'Minden beolvasott ár egy kis darabot ad hozzá a közös képhez. Idővel ezek a darabok megmutatják, hogyan változik ugyanannak a terméknek az ára boltról boltra és hónapról hónapra.';

  @override
  String get goalAheadHeading => 'Merre tartunk';

  @override
  String get goalAheadWorld => 'Árakat gyűjteni a világ minden tájáról.';

  @override
  String get goalAheadCompare =>
      'Ugyanannak a vállalatnak a termékeit összehasonlítani régiók és országok között.';

  @override
  String get goalAheadMonitor =>
      'Időben követni az inflációt és a zsugorinflációt bárki által használható eszközökkel.';

  @override
  String get goalClosing =>
      'A lehető legkevesebb adatot szeretnénk gyűjteni Önről. Az adatvédelemnél pontosan látja, mit őrzünk meg.';

  @override
  String get storeTagBarcode => 'Az árcímkéken a termékvonalkód látható';

  @override
  String get detailTitle => 'Termék adatai';

  @override
  String get detailBrand => 'Márka';

  @override
  String get detailBarcode => 'Vonalkód';

  @override
  String get detailShopCode => 'Bolti kód';

  @override
  String get detailGrade => 'Osztály';

  @override
  String get detailLowest => 'Legalacsonyabb';

  @override
  String get detailHighest => 'Legmagasabb';

  @override
  String get detailLatest => 'Legutóbbi ár';

  @override
  String get detailStores => 'Boltok';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Körülbelül $price $currency / $size';
  }

  @override
  String get detailRegularOnly =>
      'Az utóbbi 180 nap normál árai. Az akciós és kártyás árak nem számítanak.';

  @override
  String detailSince(String change, String month) {
    return '$change ettől: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Átnézett legutóbbi mentett áraid: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Egységár a címkén: $price';
  }

  @override
  String get storeWhichOne => 'Melyik üzletben van?';

  @override
  String get storeNoneOfThese => 'Egyik sem';

  @override
  String get offlineBanner =>
      'Nincs kapcsolat. A beolvasásokat mentjük, és később elküldjük.';

  @override
  String offlineWaiting(int count) {
    return 'Küldésre vár: $count';
  }

  @override
  String get meDebugging => 'Hibakeresés';

  @override
  String get meDebuggingDetail =>
      'További eszközök az alkalmazás hibáinak kivizsgálásához.';

  @override
  String get fixSavePhoto => 'Fotó mentése a telefonra';

  @override
  String get fixPhotoSaved => 'A fotó a Pictures/Price Scout mappába került.';

  @override
  String get fixPhotoNotSaved => 'A fotót nem sikerült menteni.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency / $size';
  }

  @override
  String get messagesTitle => 'Üzenetek';

  @override
  String get messagesIntro =>
      'Írj nekünk egy problémáról vagy ötletről. A válaszaink itt jelennek meg. Az alkalmazás induláskor, majd óránként egyszer keres válaszokat, amíg nyitva van.';

  @override
  String get messagesEmpty => 'Még nincs üzenet.';

  @override
  String get messagesHint => 'Üzeneted';

  @override
  String get messagesSend => 'Küldés';

  @override
  String get messagesYou => 'Te';

  @override
  String get messagesNew => 'Új';

  @override
  String get messagesLimited =>
      'Ma sok üzenetet küldtél. Kérjük, várj a válaszra.';

  @override
  String get messagesSendFailed =>
      'Az üzenet nem lett elküldve. Ellenőrizd a kapcsolatot, és próbáld újra.';

  @override
  String get privacyMessagesHeading => 'Üzenetek nekünk';

  @override
  String get privacyMessagesBody =>
      'Ha a Profil képernyőről írsz nekünk, megőrizzük az üzenetedet és a válaszunkat a véletlenszerű azonosítódhoz kapcsolva, hogy válaszolhassunk. Ne írd az üzenetbe a nevedet, elérhetőségedet vagy bármi magánjellegűt. Csak mi olvashatjuk őket; másoknak soha nem jelennek meg. Addig őrizzük őket, amíg ki nem törlöd az adataidat.';
}
