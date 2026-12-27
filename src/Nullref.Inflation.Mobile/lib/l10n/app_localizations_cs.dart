// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get commonCancel => 'Zrušit';

  @override
  String get commonDiscard => 'Zahodit';

  @override
  String get commonKeep => 'Ponechat';

  @override
  String get commonDone => 'Hotovo';

  @override
  String get commonTryAgain => 'Zkusit znovu';

  @override
  String get commonVerify => 'Potvrdit';

  @override
  String get commonEdit => 'Upravit';

  @override
  String get commonChange => 'Změnit';

  @override
  String get commonGotIt => 'Rozumím';

  @override
  String get commonTakePhoto => 'Naskenovat cenu';

  @override
  String get fixNoTagNumber =>
      'Z cenovky se nepodařilo přečíst číslo čárového kódu.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Číslo $code na cenovce není úplný čárový kód, proto se nepoužije.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Číslo $code na cenovce je vlastní číslo obchodu, ne čárový kód výrobku.';
  }

  @override
  String get fixCouldNotDiscard => 'Nepodařilo se zahodit.';

  @override
  String get fixCouldNotRead => 'Tuto cenu se nepodařilo načíst.';

  @override
  String get fixScanTitle => 'Naskenujte čárový kód výrobku';

  @override
  String fixUseShelfCode(String code) {
    return 'Stejný jako na cenovce: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Čárový kód na cenovce a na výrobku se liší. Který je správný?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Cenovka: $tag\nVýrobek: $product';
  }

  @override
  String get fixUseTagCode => 'Použít kód z cenovky';

  @override
  String get fixUseProductCode => 'Použít kód z výrobku';

  @override
  String get fixDecodedFromPhoto => 'Přečteno z fotky';

  @override
  String get fixReadFromDigits => 'Přečteno z vytištěných číslic';

  @override
  String get fixFromTag => 'Z cenovky';

  @override
  String get fixCopiedFromShelf => 'Zkopírováno z cenovky';

  @override
  String get fixScannedFromProduct => 'Naskenováno z výrobku';

  @override
  String get fixScanToVerify =>
      'Pro potvrzení ceny naskenujte čárový kód výrobku.';

  @override
  String get fixAlreadySent => 'Tato cena už byla odeslána.';

  @override
  String get fixCouldNotSave => 'Nepodařilo se uložit.';

  @override
  String get fixTitleVerify => 'Potvrzení ceny';

  @override
  String get fixTitleEditBarcodes => 'Úprava čárových kódů';

  @override
  String fixNextOf(int total, int position) {
    return 'Další z $total: $position';
  }

  @override
  String get fixSaveChanges => 'Uložit změny';

  @override
  String get fixPhotoLabel => 'Fotka cenovky';

  @override
  String get fixPhotoError => 'Fotku nelze zobrazit.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polí ke kontrole',
      many: '$count pole ke kontrole',
      few: '$count pole ke kontrole',
      one: '1 pole ke kontrole',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Tuto cenu už nelze změnit.';

  @override
  String fixPhotoTaken(String time) {
    return 'Vyfoceno $time';
  }

  @override
  String get fixShelfCodeLabel => 'Čárový kód na cenovce';

  @override
  String get fixProductBarcodeLabel => 'Čárový kód na výrobku';

  @override
  String get fixBarcodesMatch => 'Čárové kódy na cenovce a obalu se shodují';

  @override
  String get fixNoProductCode =>
      'Čárový kód výrobku nebyl přečten. Naskenujte ten na výrobku.';

  @override
  String get fixScanProductButton => 'Naskenovat kód výrobku';

  @override
  String get fixCardLabelPhoto => 'Fotka etikety';

  @override
  String get chipWaiting => 'Čeká na odeslání';

  @override
  String get chipUploading => 'Odesílá se';

  @override
  String get chipUploadRefused => 'Odeslání odmítnuto';

  @override
  String get modelStatusUnknown => 'Neznámé';

  @override
  String get modelStatusPending => 'Zpracovává se';

  @override
  String get modelStatusAccepted => 'Přijato';

  @override
  String get modelStatusNeedsReview => 'Chybí údaje';

  @override
  String get modelStatusRejected => 'Zamítnuto';

  @override
  String get modelStatusAwaitingVerification => 'K potvrzení';

  @override
  String get modelPriceTypeUnknown => 'Neznámá';

  @override
  String get modelPriceTypeRegular => 'Běžná';

  @override
  String get modelPriceTypePromotion => 'Akce';

  @override
  String get modelPriceTypeLoyalty => 'Věrnostní karta';

  @override
  String tagSale(String now, String regular) {
    return 'Akce: $now (běžně $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Datum na cenovce: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Výhodná nabídka: $count za $total ($each za kus). Samostatný kus může stát víc.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Cena platí do $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Na cenovce stojí: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Možná tento čárový kód: $code';
  }

  @override
  String get tagUseThisCode => 'Použít tento kód';

  @override
  String get tagDiffers => 'Tento čárový kód se liší od čísla na cenovce.';

  @override
  String tagProbably(String name) {
    return 'Pravděpodobně: $name';
  }

  @override
  String get tagUseThis => 'Použít';

  @override
  String get entryMarkConfident => 'Přečteno z fotky';

  @override
  String get entryMarkCheck => 'Zkontrolujte';

  @override
  String get entryMarkNotRead => 'Nepřečteno';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Zkontrolujte. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Nepřečteno. $note';
  }

  @override
  String get entryAddDeposit => 'Přidat zálohu';

  @override
  String get entryDeposit => 'Záloha';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'U pokladny: $total $currency';
  }

  @override
  String get entryPrice => 'Cena';

  @override
  String get entryCurrency => 'Měna';

  @override
  String get entryUnitPrice => 'Jednotková cena z cenovky (nepovinné)';

  @override
  String get entryProductName => 'Název výrobku';

  @override
  String get entryRequired => 'Povinné';

  @override
  String get entryEnglishName => 'Anglický název';

  @override
  String get entryEnglishNameOptional => 'Anglický název (nepovinné)';

  @override
  String get entryBrand => 'Značka (nepovinné)';

  @override
  String get entrySize => 'Velikost';

  @override
  String get entryUnit => 'Jednotka';

  @override
  String get entryBadBarcode =>
      'Neplatný čárový kód. Zkontrolujte číslice nebo pole vymažte.';

  @override
  String get entryShopCode =>
      'To je vlastní kód obchodu, ne čárový kód výrobku. Naskenujte ten na výrobku.';

  @override
  String get entryUnknownCurrency => 'Neznámý kód';

  @override
  String get entryEnterPrice => 'Zadejte cenu';

  @override
  String entryNoDecimals(String currency) {
    return '$currency nemá desetinná místa. Zadejte jen číslice.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Zadejte cenu nejvýše na $decimals desetinných míst',
      many: 'Zadejte cenu nejvýše na $decimals desetinného místa',
      few: 'Zadejte cenu nejvýše na $decimals desetinná místa',
      one: 'Zadejte cenu nejvýše na 1 desetinné místo',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Opište zálohu tak, jak je vytištěna';

  @override
  String get entryEnterSize => 'Zadejte velikost';

  @override
  String get entryDigitsOnly => 'Zadejte jen číslice, bez oddělovačů tisíců';

  @override
  String get entryPickUnit => 'Vyberte jednotku';

  @override
  String get entryUnitPriceAsPrinted =>
      'Opište jednotkovou cenu tak, jak je vytištěna';

  @override
  String get camStepStore => 'Vyberte obchod';

  @override
  String get camStepPhotograph => 'Naskenujte cenovky';

  @override
  String get camStepCheck => 'Zkontrolujte ceny';

  @override
  String get camChooseFromGallery => 'Vybrat z galerie';

  @override
  String get camCheckLink => 'Zkontrolovat →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count se nepodařilo odeslat',
      many: '$count se nepodařilo odeslat',
      few: '$count se nepodařilo odeslat',
      one: '$count se nepodařilo odeslat',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Galerii se nepodařilo otevřít.';

  @override
  String get camNotAPicture => 'Tento soubor nelze načíst jako obrázek.';

  @override
  String get camCameraUnavailable =>
      'Fotoaparát nelze použít. Zkontrolujte oprávnění v nastavení.';

  @override
  String get camPhotoFailed => 'Fotku se nepodařilo pořídit.';

  @override
  String get camSaveFailed =>
      'Nepodařilo se uložit do telefonu. Zkontrolujte volné místo.';

  @override
  String get camAlreadySent => 'Tahle už byla odeslána.';

  @override
  String get camHintPoint =>
      'Namiřte na cenovky a klepněte na Naskenovat cenu.';

  @override
  String get camHintShelf => 'Jedna cenovka nebo celý regál, funguje obojí.';

  @override
  String get camHintDone =>
      'Až budete hotovi, klepněte na Hotovo a zkontrolujte ceny.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotek',
      many: '$count fotky',
      few: '$count fotky',
      one: '1 fotka',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerie';

  @override
  String get camUndoLast => 'Vrátit poslední';

  @override
  String get checkTitle => 'Kontrola cen';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cen ke kontrole',
      many: '$count ceny ke kontrole',
      few: '$count ceny ke kontrole',
      one: '1 cena ke kontrole',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count se ještě odesílá.',
      many: '$count se ještě odesílá.',
      few: '$count se ještě odesílají.',
      one: '$count se ještě odesílá.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Potvrzení se nezdařilo, stáhněte dolů a zkuste to znovu:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Potvrzení se nezdařilo:\n$names';
  }

  @override
  String get checkNoPrice => 'Bez ceny';

  @override
  String get checkNeedsBarcode => 'Chybí kód výrobku';

  @override
  String get checkBarcodesDiffer => 'Kódy se liší';

  @override
  String get checkNeedsLook => 'Zkontrolujte';

  @override
  String checkProcessingHeading(int count) {
    return 'Ještě nepřipraveno ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Vyfoceno v $time';
  }

  @override
  String get checkPhotoSending => 'Odesílá se. Cenu zkontrolujete později.';

  @override
  String get checkPhotoProcessing =>
      'Zpracovává se. Cenu zkontrolujete později.';

  @override
  String get checkNothing =>
      'Zatím není co kontrolovat. Fotky se čtou po odeslání; stažením dolů obnovíte.';

  @override
  String checkNeedHeading(int count) {
    return 'Ke kontrole ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Nesrovnalost v ceně ($count)';
  }

  @override
  String get checkNeedsDiscrepancy => 'Neodpovídá jednotkové ceně na štítku';

  @override
  String get checkDismissAll => 'Zrušit vše';

  @override
  String checkDismissTitle(int count) {
    return 'Zrušit vše ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Nic z toho nebylo zaznamenáno. Zrušením se tyto ceny i jejich fotky navždy odstraní.';

  @override
  String checkDismissFailed(String names) {
    return 'Nepodařilo se zrušit:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Připraveno ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Zkontrolovat: $count';
  }

  @override
  String get checkAcceptAll => 'Přijmout vše';

  @override
  String checkAcceptAllCount(int count) {
    return 'Přijmout vše ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Každou je nejdřív třeba zkontrolovat: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Přijato: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ke kontrole',
      many: '$count ke kontrole',
      few: '$count ke kontrole',
      one: '$count ke kontrole',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selhalo',
      many: '$count selhalo',
      few: '$count selhaly',
      one: '$count selhala',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Přijmout $count cen?',
      many: 'Přijmout $count ceny?',
      few: 'Přijmout $count ceny?',
      one: 'Přijmout 1 cenu?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zůstane v seznamu: $why.',
      many: '$count zůstane v seznamu: $why.',
      few: '$count zůstanou v seznamu: $why.',
      one: '$count zůstane v seznamu: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Přijmout $count';
  }

  @override
  String get checkDiscardTitle => 'Zahodit tuto cenu?';

  @override
  String get checkDiscardMessage =>
      'Nebyla zaznamenána. Zahozením se odstraní i s fotkou natrvalo.';

  @override
  String get checkFlagNotReady => 'není připraveno';

  @override
  String get checkFlagProductBarcode => 'chybí kód výrobku';

  @override
  String get checkFlagBarcodesDiffer => 'kódy se liší';

  @override
  String get checkFlagNoPrice => 'bez ceny';

  @override
  String get checkFlagNoCurrency => 'bez měny';

  @override
  String get checkFlagNoName => 'bez názvu';

  @override
  String get checkFlagNoSize => 'bez velikosti';

  @override
  String get checkFlagPrice => 'zkontrolovat cenu';

  @override
  String get checkFlagCurrency => 'zkontrolovat měnu';

  @override
  String get checkFlagDeposit => 'zkontrolovat zálohu';

  @override
  String get checkFlagSize => 'zkontrolovat velikost';

  @override
  String get checkFlagUnit => 'zkontrolovat jednotku';

  @override
  String get checkFlagName => 'zkontrolovat název';

  @override
  String get checkFlagSaleDate => 'zkontrolovat datum akce';

  @override
  String get checkFlagReview => 'zkontrolujte';

  @override
  String get historyTitle => 'Historie';

  @override
  String get historyFilterToCheck => 'Ke kontrole';

  @override
  String get historyFilterInProgress => 'Probíhá';

  @override
  String get historyFilterProblems => 'Problémy';

  @override
  String get historyFilterAll => 'Vše';

  @override
  String get historyReadFailed => 'Vaše ceny se nepodařilo načíst.';

  @override
  String get historyDiscardMessage =>
      'Ještě nebyla odeslána. Zahozením se z tohoto telefonu natrvalo odstraní i s fotkou.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uložených cen v tomto telefonu nelze přečíst.',
      many: '$count uložené ceny v tomto telefonu nelze přečíst.',
      few: '$count uložené ceny v tomto telefonu nelze přečíst.',
      one: '$count uloženou cenu v tomto telefonu nelze přečíst.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Ke kontrole ($count)';
  }

  @override
  String get historyYourPrices => 'Vaše ceny';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problémů',
      many: '$count problému',
      few: '$count problémy',
      one: '1 problém',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count probíhá',
      many: '$count probíhá',
      few: '$count probíhají',
      one: '$count probíhá',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Zatím tu nic není.';

  @override
  String get historyLoadMore => 'Načíst další';

  @override
  String get historyFilterTooltip => 'Filtrovat podle stavu';

  @override
  String get historyLabelPhoto => 'Fotka etikety';

  @override
  String get historyRetryNow => 'Zkusit hned';

  @override
  String get netBadSignIn => 'Přihlášení se nezdařilo. Zkuste to za chvíli.';

  @override
  String get netUnexpectedReply => 'Něco se pokazilo. Zkuste to za chvíli.';

  @override
  String get netTimeout => 'Trvalo to příliš dlouho. Zkuste to znovu.';

  @override
  String get netUnreachable =>
      'Nelze se připojit. Zkontrolujte signál a zkuste to znovu.';

  @override
  String get netRequestFailed => 'Něco se pokazilo. Zkuste to za chvíli.';

  @override
  String get netServerProblem => 'Něco se pokazilo. Zkuste to za chvíli.';

  @override
  String get netPhotoMissing => 'Fotka k této ceně chybí.';

  @override
  String get netUploadFailed => 'Odeslání se nezdařilo.';

  @override
  String get netCatalogFailed => 'Seznam výrobků se nepodařilo aktualizovat.';

  @override
  String get netLocationOff => 'Určování polohy je vypnuté.';

  @override
  String get netLocationNeeded =>
      'K nalezení obchodu, ve kterém jste, je potřeba přístup k poloze.';

  @override
  String get netLocationBlocked =>
      'Přístup k poloze je zablokován. Povolte jej v nastavení aplikace.';

  @override
  String get netLocationApproximate =>
      'Je povolena jen přibližná poloha. Zapněte přesnou polohu v nastavení aplikace.';

  @override
  String get netLocationNoFix =>
      'Polohu se nepodařilo zjistit. Přejděte blíž k oknu a zkuste to znovu.';

  @override
  String get listUnnamedItem => 'Položka bez názvu';

  @override
  String get listLoading => 'Načítání';

  @override
  String get listRetry => 'Zkusit znovu';

  @override
  String get listNavAdd => 'Skenovat';

  @override
  String get listNavProducts => 'Výrobky';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Jak to funguje';

  @override
  String get infoStepsHeading => 'Skenování cen krok za krokem';

  @override
  String infoStep1(String scanTab) {
    return 'Otevřete kartu „$scanTab“ a vyberte obchod, ve kterém jste. Obchod vždy vyberte, aby se ceny uložily ke správné prodejně.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Klepněte na „$scanTags“ a vyfoťte cenovky. Pořiďte tolik snímků, kolik chcete, a potom klepněte na „$done“.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Zkontrolujte ceny. Klepnutím na „$verify“ si prohlédnete jednu cenu, nebo na „$acceptAll“, když jsou všechny ceny dobře čitelné.';
  }

  @override
  String get infoTagHeading => 'Jedna cenovka';

  @override
  String get infoTagBody =>
      'Vyplňte záběr cenovkou, aby cena a čárový kód byly ostré. Obchody zobrazené v seznamu se symbolem čárového kódu tisknou čárový kód zboží (UPC) přímo na cenovku. V nich cenovka sama obsahuje vše potřebné a zboží do záběru zahrnovat nemusíte. U ostatních obchodů zahrňte i zboží, aby byl vidět jeho kód.';

  @override
  String get infoShelfHeading => 'Více cenovek';

  @override
  String get infoShelfBody =>
      'Vyfoťte celou polici najednou. Každá cenovka se stane samostatnou cenou. Ustupte, dokud se nevejdou všechny cenovky, a držte telefon pevně.';

  @override
  String get infoBarcodeHeading => 'Skenování čárového kódu';

  @override
  String get infoBarcodeBody =>
      'Potřeba jen v obchodech bez symbolu čárového kódu, kde cenovka kód zboží nemá. Naskenujte kód na obalu a držte ho uvnitř rámečku.';

  @override
  String get infoTipsHeading => 'Dobré vědět';

  @override
  String get infoTip1 =>
      'Fotky zůstávají ve vašem telefonu a odešlou se, když je připojení.';

  @override
  String get infoTip2 => 'Nejasné ceny zůstanou vám k prohlédnutí.';

  @override
  String get utilUnderMinute => 'méně než 1 min';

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
  String get privacyTitle => 'Soukromí a podmínky';

  @override
  String get privacyWhoHeading => 'Kdo jste';

  @override
  String get privacyWhoBody =>
      'Neptáme se na vaše jméno, e-mail ani telefonní číslo a není tu žádný účet k přihlášení. Aplikace dá každé instalaci náhodné ID, aby server věděl, která skenování pocházejí ze stejné aplikace. Po přeinstalaci vznikne nové.';

  @override
  String get privacyKeepHeading => 'Co uchováváme';

  @override
  String get privacyKeepBody =>
      'U každého skenování: čárové kódy, cenu a údaje o výrobku, obchod, čas a vaše náhodné ID. Z nich server také seskupuje vaše skenování do relací, takže ví, ve kterých obchodech a kdy toto ID skenovalo. Technické záznamy evidují ID u každého požadavku. Když se telefon poprvé zaregistruje, server si zaznamená i jeho internetovou adresu, aby odhalil hromadné registrace. Adresa se smaže po 30 dnech, nebo ihned, když své údaje smažete.';

  @override
  String get privacyNoAdsHeading => 'Bez reklam, bez sledování';

  @override
  String get privacyNoAdsBody =>
      'Není tu žádná reklama a nepřidáváme vlastní analytiku ani sledování. Aplikace nikdy nečte polohu na pozadí a přestane odesílat skenování, když není vidět.';

  @override
  String get privacyLocationHeading => 'Poloha';

  @override
  String get privacyLocationBody =>
      'Poloha se čte jen při používání aplikace: když otevřete obrazovku „Skenování cen“, začnete skenovat nebo vybíráte či přidáváte obchod. Slouží k nalezení obchodu, ve kterém jste. Server dostane vaši polohu, aby vypsal blízké obchody, a když obchod přidáte, uloží se jako poloha toho obchodu. Skenování se ukládají s obchodem, ne s vaší polohou. Telefon si pamatuje blízké obchody, kde jste je hledali, a naposledy vybraný obchod s vaší tehdejší polohou.';

  @override
  String get privacyPhotosHeading => 'Fotky';

  @override
  String get privacyPhotosBody =>
      'Fotka se odesílá jen tehdy, když výrobek ještě není známý nebo jste nepotvrdili cenu. Server z ní odstraní skryté údaje, například kde a kdy vznikla, a po zpracování cenovky ji smaže. Úklid každou hodinu smaže všechny fotky starší než hodinu. Fotka čekající na odeslání zůstává v telefonu, dokud se neodešle nebo ji nezahodíte. Abyste si mohli cenu zkontrolovat, telefon si také nechává kopii, dokud cena není ověřena, zahozena nebo zaznamenána, nejdéle 7 dní. Aby se přečetly údaje z cenovky, může server fotku poslat externí službě AI, která má vlastní pravidla uchovávání. Foťte cenovky a výrobky, ne lidi.';

  @override
  String get privacyCompaniesHeading => 'Další společnosti';

  @override
  String get privacyCompaniesBody =>
      'Čárové kódy a text se čtou ve vašem telefonu pomocí ML Kit od Googlu. Google z něj sbírá diagnostické údaje a údaje o používání, například model telefonu a jeho výkon, a může je odesílat i při zavřené aplikaci. Při přidávání obchodu se používá vyhledávání adres vašeho telefonu, které provozuje jeho výrobce nebo Google. V prodejně Walmart v USA může váš telefon otevřít stránku zboží na walmart.com, aby zjistil jeho čárový kód. Walmart přitom vidí internetovou adresu vašeho telefonu, stejně jako když jeho web prohlížíte.';

  @override
  String get privacyDeletingHeading => 'Smazání vašich dat';

  @override
  String get privacyDeletingBody =>
      '„Smazat moje data“ na obrazovce profilu odstraní vaše skenování, relace a náhodné ID ze serveru i z tohoto telefonu. Obchody a názvy výrobků, které jste přidali, zůstanou bez údaje o tom, kdo je přidal.';

  @override
  String get privacyContactHeading => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Dotazy k tomuto textu nebo k datům na serveru: cdavis@nullref.io. Vaše skenování nemůžeme vyhledat podle jména, protože server vaše jméno nezná. K jejich odstranění použijte „Smazat moje data“.';

  @override
  String get privacyTermsHeading => 'Podmínky používání';

  @override
  String get privacyTermsBody =>
      'Ceny, které odešlete, se mohou zobrazit ostatním a použít v cenových statistikách, bez vašeho ID. Posílejte jen to, co jste sami viděli, a dodržujte pravidla obchodu, ve kterém jste. Můžeme odmítnout záznamy nebo zablokovat aplikaci, která posílá nepravdivé či zneužívající. Ceny pocházejí od zákazníků a mohou být chybné nebo zastaralé, proto se na ně nespoléhejte.';

  @override
  String get privacyStoreDataHeading => 'Údaje o obchodech';

  @override
  String get privacyStoreDataBody =>
      'Názvy a polohy obchodů zahrnují údaje z OpenStreetMap, © přispěvatelé OpenStreetMap, a z Overture Maps.';

  @override
  String get meDeleteTitle => 'Smazat vaše data?';

  @override
  String get meDeleteMessage =>
      'Vaše skenování, relace, úrovně a ID se odstraní ze serveru a skenování čekající v tomto telefonu se zahodí. Tuto akci nelze vrátit.';

  @override
  String get meDeleteConfirm => 'Smazat';

  @override
  String get meDeleted => 'Vaše data byla smazána.';

  @override
  String get meChangeIdTitle => 'Změnit ID zařízení?';

  @override
  String get meChangeIdMessage =>
      'Je to totéž jako vytvořit nový účet. Dostanete nové ID a vaše skeny, relace a úrovně zůstanou u starého ID, které nelze získat zpět. Lze to udělat jednou denně.';

  @override
  String get meChangeIdConfirm => 'Změnit ID';

  @override
  String get meIdChanged => 'Nyní máte nové ID zařízení.';

  @override
  String get meIdChangeLimited =>
      'ID lze změnit jednou denně. Zkuste to později.';

  @override
  String meNothingDeleted(String reason) {
    return 'Nic nebylo smazáno. $reason';
  }

  @override
  String get meAppBuild => 'Verze aplikace';

  @override
  String get meAppBuildCopied => 'Verze aplikace zkopírována.';

  @override
  String get meServerBuild => 'Verze serveru';

  @override
  String get meServerBuildUnknown => 'neznámá';

  @override
  String get meServerBuildCopied => 'Verze serveru zkopírována.';

  @override
  String get meScansSent => 'Odeslaná skenování';

  @override
  String get meToCheck => 'Ke kontrole';

  @override
  String get meAccepted => 'Přijato';

  @override
  String get meBeingProcessed => 'Zpracovává se';

  @override
  String get meDeleteData => 'Smazat moje data';

  @override
  String get meHistory => 'Historie';

  @override
  String get meAllowUploads => 'Povolit nahrávání fotek';

  @override
  String get meAllowUploadsDetail =>
      'Vypnuto: lze odeslat jen fotky pořízené fotoaparátem. Zapnuto: můžete vybrat i fotky z galerie.';

  @override
  String get meAdvanced => 'Pokročilé';

  @override
  String get meSentCaptures => 'Odeslané záznamy';

  @override
  String get meDetails => 'Podrobnosti';

  @override
  String get meAnonymous => 'Anonymní přispěvatel';

  @override
  String get meNoName => 'Neukládá se žádné jméno ani e-mail.';

  @override
  String get meSignedUp => 'Registrace';

  @override
  String get meDifferentProducts => 'Různé výrobky';

  @override
  String get meDifferentStores => 'Různé obchody';

  @override
  String get meScansPerSession => 'Skenování na relaci';

  @override
  String get meTimeScanning => 'Čas skenování';

  @override
  String get meWaiting => 'Čeká v tomto telefonu';

  @override
  String get meDeviceId => 'ID zařízení';

  @override
  String get sessionTitle => 'Relace skenování';

  @override
  String get lookTitle => 'Vzhled';

  @override
  String get lookTheme => 'Motiv';

  @override
  String get lookLight => 'Světlý';

  @override
  String get lookDark => 'Tmavý';

  @override
  String get lookPhone => 'Telefon';

  @override
  String get lookPhoneNote =>
      '„Telefon“ se řídí světlým nebo tmavým nastavením telefonu.';

  @override
  String get storeSentLater => 'Obchod se odešle s vaší první cenou.';

  @override
  String get storeRequired => 'Povinné';

  @override
  String get storeAddTitle => 'Přidání obchodu';

  @override
  String get storeReadingAddress => 'Zjišťuje se adresa';

  @override
  String get storeName => 'Název obchodu';

  @override
  String get storeChain => 'Řetězec (nepovinné)';

  @override
  String get storeCity => 'Město nebo obec';

  @override
  String get storeState => 'Stát nebo okres (nepovinné)';

  @override
  String get storeRegion => 'Kraj (nepovinné)';

  @override
  String get storeCountry => 'Kód země';

  @override
  String get storeCountryHelp => 'Dvě písmena, například EE nebo US';

  @override
  String get storeCountryError => 'Dvě písmena';

  @override
  String get storeAddButton => 'Přidat obchod';

  @override
  String get storePositionFailed => 'Polohu se nepodařilo zjistit.';

  @override
  String get storeLoadFailed => 'Obchody se nepodařilo načíst.';

  @override
  String storeSeenBefore(String city) {
    return '$city · už jste tu byli';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · přidáno v tomto telefonu';
  }

  @override
  String get storeWithin => 'V okruhu';

  @override
  String get storeOpenSettings => 'Otevřít nastavení';

  @override
  String get storeFinding => 'Hledají se obchody v okolí';

  @override
  String storeNoNameMatch(String distance) {
    return 'Do $distance není žádný obchod s tímto názvem.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Do $distance není známý žádný obchod.';
  }

  @override
  String get storeNoneRemembered =>
      'Poblíž není žádný obchod z dřívějších návštěv.';

  @override
  String get productReadFailed => 'Výrobky se nepodařilo načíst.';

  @override
  String get productScan => 'Naskenovat výrobek';

  @override
  String get productUnknown =>
      'Tento výrobek zatím nikdo nezaznamenal. Naskenujte jeho cenovku na kartě Skenovat a přidejte první cenu.';

  @override
  String get productLookupFailed =>
      'Výrobek se nepodařilo vyhledat. Zkontrolujte signál.';

  @override
  String get productLookingUp => 'Vyhledává se...';

  @override
  String get productTitle => 'Výrobky';

  @override
  String get productTrends => 'Trendy';

  @override
  String get productSearch => 'Název výrobku nebo UPC';

  @override
  String get productNoneFound => 'Žádné výrobky nenalezeny.';

  @override
  String get productLoadMore => 'Načíst další';

  @override
  String get productListUpdating =>
      'Aktualizuje se seznam výrobků v telefonu...';

  @override
  String get productListMissing => 'Seznam výrobků v telefonu zatím není.';

  @override
  String get productListProgress => 'Aktualizace seznamu výrobků';

  @override
  String productListFailed(String error) {
    return 'Seznam výrobků se nepodařilo aktualizovat. $error';
  }

  @override
  String get trendReadPricesFailed => 'Ceny se nepodařilo načíst.';

  @override
  String get trendReadFailed => 'Vývoj cen se nepodařilo načíst.';

  @override
  String get trendTitle => 'Ceny';

  @override
  String get trendNoPrices =>
      'K tomuto výrobku zatím nejsou žádné ceny. Naskenujte jeho cenovku na kartě Skenovat a přidejte první.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · obvyklá cena';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency za $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Rozmezí $low až $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cen',
      many: '$count ceny',
      few: '$count ceny',
      one: '1 cena',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores obchodů',
      many: '$stores obchodu',
      few: '$stores obchodů',
      one: '1 obchodu',
    );
    return '$_temp0 z $_temp1, nejnovější $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zatím jen $count cen, berte je s rezervou.',
      many: 'Zatím jen $count ceny, berte je s rezervou.',
      few: 'Zatím jen $count ceny, berte je s rezervou.',
      one: 'Zatím jen jedna cena, nemusí být typická.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tyto ceny jsou $days dní staré.',
      many: 'Tyto ceny jsou $days dne staré.',
      few: 'Tyto ceny jsou $days dny staré.',
      one: 'Tyto ceny jsou 1 den staré.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cen',
      many: '$count ceny',
      few: '$count ceny',
      one: '1 cena',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Podle krajů, za $unit';
  }

  @override
  String get trendWholeCountry => 'Celá země';

  @override
  String get trendNoPricesHere => 'Zde zatím žádné ceny nejsou.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Pro vývoj jsou potřeba ceny ze dvou různých měsíců. Zatím je tu jen $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Medián ceny za $unit po měsících, od $first do $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cen',
      many: '$count ceny',
      few: '$count ceny',
      one: '1 cena',
    );
    return '$_temp0 · balení $size $unit';
  }

  @override
  String get trendPackSmaller => 'Balení se zmenšilo.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area v čase, za $unit';
  }

  @override
  String get trendMineFailed => 'Vaše ceny se nepodařilo načíst.';

  @override
  String get trendNothingToCompare =>
      'Zatím není co porovnávat. Výrobek se tu objeví, až bude mít ceny ze dvou různých měsíců.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Prostřední změna jednotkové ceny u $count výrobků, které jste naskenovali',
      many:
          'Prostřední změna jednotkové ceny u $count výrobku, které jste naskenovali',
      few:
          'Prostřední změna jednotkové ceny u $count výrobků, které jste naskenovali',
      one: 'Změna jednotkové ceny 1 výrobku, který jste naskenovali',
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
    return '$first až $latest $currency za $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first až $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skenování',
      many: '$count skenování',
      few: '$count skenování',
      one: '1 skenování',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skenování v telefonu ještě není započteno.',
      many: '$count skenování v telefonu ještě není započteno.',
      few: '$count skenování v telefonu ještě nejsou započtena.',
      one: '$count skenování v telefonu ještě není započteno.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Zatím žádné relace skenování.';

  @override
  String get sessionLoadMore => 'Načíst další';

  @override
  String get sentFilterTooltip => 'Filtrovat podle stavu';

  @override
  String get sentFilterAll => 'Vše';

  @override
  String get sentLegend => 'Legenda';

  @override
  String get sentNothing => 'Zatím nic odesláno.';

  @override
  String get sentLoadMore => 'Načíst další';

  @override
  String get scanTitle => 'Naskenujte čárový kód';

  @override
  String get scanBadRead => 'Kód se nepřečetl správně. Zkoušejte dál.';

  @override
  String get scanShopCode =>
      'To je vlastní kód obchodu, ne čárový kód výrobku.';

  @override
  String get scanHold => 'Držte čárový kód uvnitř rámečku.';

  @override
  String get scanSkip => 'Přeskočit';

  @override
  String get scanNoCamera =>
      'Fotoaparát není k dispozici. Povolte přístup v nastavení aplikace.';

  @override
  String get scanTorch => 'Svítilna';

  @override
  String get awardNoLevel => 'Zatím žádná úroveň';

  @override
  String get awardProgressLabel => 'Postup k další úrovni';

  @override
  String get awardTop => 'Dosáhli jste nejvyšší úrovně.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skenování',
      many: '$target skenování',
      few: '$target skenování',
      one: '1 skenování',
    );
    return '$scans z $_temp0. Do úrovně $level zbývá $remaining.';
  }

  @override
  String get awardEarned => 'Získáno';

  @override
  String get awardNotEarned => 'Zatím nezískáno';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skenování',
      many: '$count skenování',
      few: '$count skenování',
      one: '1 skenování',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Okukovač výloh';

  @override
  String get awardBargainHunter => 'Lovec slev';

  @override
  String get awardPriceSleuth => 'Cenový detektiv';

  @override
  String get awardMarketWatcher => 'Pozorovatel trhu';

  @override
  String get awardInflationOracle => 'Věštec inflace';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týdnů v řadě',
      many: '$count týdne v řadě',
      few: '$count týdny v řadě',
      one: '1 týden v řadě',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Postup k týdennímu cíli';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Týdenní cíl splněn: $count skenování.',
      many: 'Týdenní cíl splněn: $count skenování.',
      few: 'Týdenní cíl splněn: $count skenování.',
      one: 'Týdenní cíl splněn: 1 skenování.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skenování',
      many: '$goal skenování',
      few: '$goal skenování',
      one: '1 skenování',
    );
    return '$done z $_temp0 tento týden.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Ladicí verze: server $server';
  }

  @override
  String get meServerLocal => 'Místní';

  @override
  String get meServerProduction => 'Produkční';

  @override
  String get meServerAddressInvalid =>
      'Adresa serveru v této verzi není platná.';

  @override
  String get meServerAddressInsecure =>
      'Tato verze vyžaduje zabezpečenou (https) adresu serveru.';

  @override
  String get serverPhotoPurged =>
      'Fotka byla odstraněna dřív, než ji bylo možné přečíst. Zadejte údaje a odešlete znovu.';

  @override
  String get serverGaveUp =>
      'Tuto cenu se nepodařilo přečíst. Opravte ji a odešlete znovu.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Čárový kód na cenovce patří jinému výrobku.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'V tomto řetězci je kód z cenovky už použit pro jiný výrobek.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'V tomto obchodě je kód z cenovky už použit pro jiný výrobek.';

  @override
  String get serverNoBarcode =>
      'Žádný čárový kód nebyl naskenován ani přečten z fotky.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Čárový kód na cenovce ($tag) a na výrobku ($product) se liší. Který je správný?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code není platný čárový kód.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code není čárový kód výrobku. Naskenujte ten na výrobku.';
  }

  @override
  String get serverNoPrice => 'Cena nebyla zadána ani přečtena z cenovky.';

  @override
  String get serverPriceNotPositive => 'Cena musí být vyšší než 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Zadaná cena $typed se liší od ceny na cenovce, $label.';
  }

  @override
  String get serverNoCurrency => 'Měna nebyla zadána ani přečtena z cenovky.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency není známý kód měny.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Měna je $currency, ale ceny v tomto obchodě jsou v $local.';
  }

  @override
  String get serverNeedsName => 'Nový výrobek potřebuje název.';

  @override
  String get serverNeedsSize => 'Nový výrobek potřebuje velikost.';

  @override
  String get serverSizeNotPositive => 'Velikost musí být vyšší než 0.';

  @override
  String get serverNeedsUnit => 'Nový výrobek potřebuje jednotku.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'za kilogram',
      'litre': 'za litr',
      'piece': 'za kus',
      'other': 'za jednotku',
    });
    return 'To je daleko od obvyklé ceny kolem $median $currency $_temp0. Zkontrolujte ji, a pokud je správná, odešlete znovu.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'za kilogram',
      'litre': 'za litr',
      'piece': 'za kus',
      'other': 'za jednotku',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'za kilogram',
      'litre': 'za litr',
      'piece': 'za kus',
      'other': 'za jednotku',
    });
    return 'Jednotková cena na cenovce je $_temp0, ale velikost se měří $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'za kilogram',
      'litre': 'za litr',
      'piece': 'za kus',
      'other': 'za jednotku',
    });
    return 'Cena dělená velikostí je $actual $_temp0, ale na cenovce je $printed.';
  }

  @override
  String get meLanguage => 'Jazyk';

  @override
  String get camWhere => 'Kde jste?';

  @override
  String get camStripStore => 'Obchod';

  @override
  String get camStripPhoto => 'Fotka';

  @override
  String get camStripCheck => 'Kontrola';

  @override
  String get meAutoVerify => 'Automatické potvrzení';

  @override
  String get meAutoVerifyDetail =>
      'Vypnuto: každou cenu před uložením zkontrolujete. Zapnuto: jasně přečtené ceny se uloží bez ptaní; vše nejasné na vás počká.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uloženo $count cen',
      few: 'Uloženy $count ceny',
      one: 'Uložena $count cena',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Je nutná aktualizace';

  @override
  String get updateBody =>
      'Tato verze aplikace je pro nejnovější ceny příliš stará. Aktualizujte ji.';

  @override
  String get updateButton => 'Aktualizovat';

  @override
  String get updateCheckAgain => 'Zkontrolovat znovu';

  @override
  String get updateOffer => 'Je k dispozici novější verze aplikace.';

  @override
  String get updateLater => 'Později';

  @override
  String get meSimulateOldApp => 'Zobrazit obrazovku aktualizace';

  @override
  String get trendsFailed => 'Trendy se nepodařilo načíst.';

  @override
  String get trendsIndexTitle => 'O kolik vzrostly ceny?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Porovnané měsíce: $months';
  }

  @override
  String get trendsYear => '12 měsíců';

  @override
  String get trendsEverything => 'Vše';

  @override
  String get trendsAllProducts => 'Všechny výrobky';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'První měsíc je 100. Klepnutím na čáru zobrazíte měsíc.';

  @override
  String get trendsMoversTitle => 'Největší změny za rok';

  @override
  String get trendsRose => 'Nejvíce zdražují';

  @override
  String get trendsFell => 'Nejvíce zlevňují';

  @override
  String get trendsNoFallers => 'Žádná cena neklesla.';

  @override
  String get trendsShrinkTitle => 'Menší balení';

  @override
  String trendsShrinkCount(int count) {
    return 'Výrobky, které se letos zmenšily: $count';
  }

  @override
  String get trendsShrinkNone => 'Žádná menší balení nenalezena.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Cena v regálu $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change za $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Obchody: $count';
  }

  @override
  String get trendsShowAll => 'Zobrazit vše';

  @override
  String get trendsChainsTitle => 'Které řetězce jsou levnější?';

  @override
  String get trendsChainsHint =>
      'Ve srovnání s obvyklou cenou stejných výrobků, posledních 6 měsíců.';

  @override
  String trendsCheaper(String size) {
    return 'o $size levnější';
  }

  @override
  String trendsDearer(String size) {
    return 'o $size dražší';
  }

  @override
  String get trendsTypical => 'Obvyklé';

  @override
  String get trendsSalesTitle => 'Jak často je to v akci?';

  @override
  String get trendsNotEnough =>
      'Pro tento graf zatím není dost cen. Přidejte další.';

  @override
  String get trendsMine => 'Moje skeny';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Ceny: $prices · Výrobky: $products · Obchody: $stores';
  }

  @override
  String get catDairy => 'Mléčné výrobky';

  @override
  String get catBakery => 'Pečivo';

  @override
  String get catMeat => 'Maso a ryby';

  @override
  String get catPantry => 'Trvanlivé potraviny';

  @override
  String get catFrozen => 'Mražené';

  @override
  String get catDrinks => 'Nápoje';

  @override
  String get catSnacks => 'Pochutiny';

  @override
  String get catHousehold => 'Domácnost';

  @override
  String get catPersonal => 'Osobní péče';

  @override
  String get catBaby => 'Děti a mazlíčci';

  @override
  String get catOther => 'Ostatní';

  @override
  String get meDistanceUnits => 'Jednotky vzdálenosti';

  @override
  String get meKilometres => 'Kilometry';

  @override
  String get meMiles => 'Míle';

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
    return 'Hotovo. $saved.';
  }

  @override
  String get checkBackToScan => 'Zpět ke skenování';

  @override
  String get goalTitle => 'Náš cíl';

  @override
  String get goalOpenHeading =>
      'Otevřený záznam o tom, kolik věci skutečně stojí';

  @override
  String get goalOpenBody =>
      'Price Scout má společnými silami vytvářet záznam skutečných cen z regálů, které sbírají lidé jako vy, po jedné cenovce. Je nezávislý na jakékoli vládě i firmě.';

  @override
  String get goalIndependentBody =>
      'Oficiální údaje o inflaci pocházejí od vlád a velkých organizací a mohou přicházet pozdě, být zprůměrované nebo těžko ověřitelné. Myslíme si, že každý by měl vidět, co ceny opravdu dělají.';

  @override
  String get goalHowHeading => 'Jak to funguje';

  @override
  String get goalHowBody =>
      'Každá naskenovaná cena přidá malý dílek do společného obrazu. Časem tyto dílky ukážou, jak se mění cena téhož výrobku obchod od obchodu a měsíc po měsíci.';

  @override
  String get goalAheadHeading => 'Kam směřujeme';

  @override
  String get goalAheadWorld => 'Sbírat ceny z celého světa.';

  @override
  String get goalAheadCompare =>
      'Porovnávat výrobky téže firmy napříč regiony a zeměmi.';

  @override
  String get goalAheadMonitor =>
      'Sledovat inflaci a shrinkflaci v čase pomocí nástrojů, které může používat každý.';

  @override
  String get goalClosing =>
      'Chceme o vás sbírat co nejméně údajů. V části o soukromí najdete přesně to, co uchováváme.';

  @override
  String get storeTagBarcode => 'Na cenovkách je čárový kód výrobku';

  @override
  String get detailTitle => 'Podrobnosti o produktu';

  @override
  String get detailBrand => 'Značka';

  @override
  String get detailBarcode => 'Čárový kód';

  @override
  String get detailShopCode => 'Kód obchodu';

  @override
  String get detailGrade => 'Třída';

  @override
  String get detailLowest => 'Nejnižší';

  @override
  String get detailHighest => 'Nejvyšší';

  @override
  String get detailLatest => 'Poslední cena';

  @override
  String get detailStores => 'Obchody';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Asi $price $currency za $size';
  }

  @override
  String get detailRegularOnly =>
      'Běžné ceny za posledních 180 dní. Akční ceny a ceny s kartou se nepočítají.';

  @override
  String detailSince(String change, String month) {
    return '$change od: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Prohledány vaše poslední uložené ceny: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Jednotková cena na štítku: $price';
  }

  @override
  String get storeWhichOne => 'Ve kterém obchodě jste?';

  @override
  String get storeNoneOfThese => 'Žádný z nich';

  @override
  String get offlineBanner =>
      'Nelze se připojit. Skeny se uloží a odešlou později.';

  @override
  String offlineWaiting(int count) {
    return 'Čeká na odeslání: $count';
  }

  @override
  String get meDebugging => 'Ladění';

  @override
  String get meDebuggingDetail =>
      'Další nástroje pro zkoumání problémů s aplikací.';

  @override
  String get fixSavePhoto => 'Uložit fotku do telefonu';

  @override
  String get fixPhotoSaved => 'Fotka uložena do Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Fotku se nepodařilo uložit.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency za $size';
  }

  @override
  String get messagesTitle => 'Zprávy';

  @override
  String get messagesIntro =>
      'Napište nám o problému nebo nápadu. Naše odpovědi se zobrazí tady. Aplikace hledá odpovědi při spuštění a jednou za hodinu, dokud je otevřená.';

  @override
  String get messagesEmpty => 'Zatím žádné zprávy.';

  @override
  String get messagesHint => 'Vaše zpráva';

  @override
  String get messagesSend => 'Odeslat';

  @override
  String get messagesYou => 'Vy';

  @override
  String get messagesNew => 'Nové';

  @override
  String get messagesLimited =>
      'Dnes jste odeslali mnoho zpráv. Počkejte prosím na odpověď.';

  @override
  String get messagesSendFailed =>
      'Zpráva nebyla odeslána. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get privacyMessagesHeading => 'Zprávy nám';

  @override
  String get privacyMessagesBody =>
      'Pokud nám píšete z obrazovky Profil, uchováváme vaši zprávu a naši odpověď spolu s vaším náhodným ID, abychom vám mohli odpovědět. Do zprávy nepište své jméno, kontaktní údaje ani nic soukromého. Můžeme je číst jen my; nikdy se neukazují jiným lidem. Uchováváme je, dokud neodstraníte svá data.';
}
