// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonDiscard => 'Odrzuć';

  @override
  String get commonKeep => 'Zostaw';

  @override
  String get commonDone => 'Gotowe';

  @override
  String get commonTryAgain => 'Ponów';

  @override
  String get commonVerify => 'Zatwierdź';

  @override
  String get commonEdit => 'Edytuj';

  @override
  String get commonChange => 'Zmień';

  @override
  String get commonGotIt => 'OK';

  @override
  String get commonTakePhoto => 'Skanuj cenę';

  @override
  String get fixNoTagNumber =>
      'Nie odczytano numeru kodu kreskowego z cenówki.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Numer $code na cenówce nie jest pełnym kodem kreskowym, więc nie jest używany.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Numer $code na cenówce to własny numer sklepu, a nie kod produktu.';
  }

  @override
  String get fixCouldNotDiscard => 'Nie udało się odrzucić.';

  @override
  String get fixCouldNotRead => 'Nie udało się wczytać tej ceny.';

  @override
  String get fixScanTitle => 'Zeskanuj kod produktu';

  @override
  String fixUseShelfCode(String code) {
    return 'Taki sam jak na cenówce: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Kody na cenówce i na produkcie są różne. Który jest właściwy?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Cenówka: $tag\nProdukt: $product';
  }

  @override
  String get fixUseTagCode => 'Użyj kodu z cenówki';

  @override
  String get fixUseProductCode => 'Użyj kodu z produktu';

  @override
  String get fixDecodedFromPhoto => 'Odczytane ze zdjęcia';

  @override
  String get fixReadFromDigits => 'Odczytano z nadrukowanych cyfr';

  @override
  String get fixFromTag => 'Z cenówki';

  @override
  String get fixCopiedFromShelf => 'Skopiowane z cenówki';

  @override
  String get fixScannedFromProduct => 'Zeskanowano z produktu';

  @override
  String get fixScanToVerify =>
      'Zeskanuj kod kreskowy produktu, aby zatwierdzić cenę.';

  @override
  String get fixAlreadySent => 'Ta cena została już wysłana.';

  @override
  String get fixCouldNotSave => 'Nie udało się zapisać.';

  @override
  String get fixTitleVerify => 'Sprawdź cenę';

  @override
  String get fixTitleEditBarcodes => 'Edytuj kody';

  @override
  String fixNextOf(int total, int position) {
    return 'Następna z $total: $position';
  }

  @override
  String get fixSaveChanges => 'Zapisz zmiany';

  @override
  String get fixPhotoLabel => 'Zdjęcie cenówki';

  @override
  String get fixPhotoError => 'Nie można wyświetlić zdjęcia.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pola do sprawdzenia',
      many: '$count pól do sprawdzenia',
      few: '$count pola do sprawdzenia',
      one: '$count pole do sprawdzenia',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Tej ceny nie można już zmienić.';

  @override
  String fixPhotoTaken(String time) {
    return 'Zdjęcie zrobione $time';
  }

  @override
  String get fixShelfCodeLabel => 'Kod na cenówce';

  @override
  String get fixProductBarcodeLabel => 'Kod na produkcie';

  @override
  String get fixBarcodesMatch => 'Kody z cenówki i opakowania są zgodne';

  @override
  String get fixNoProductCode =>
      'Nie odczytano kodu produktu. Zeskanuj kod na produkcie.';

  @override
  String get fixScanProductButton => 'Skanuj kod produktu';

  @override
  String get fixCardLabelPhoto => 'Zdjęcie etykiety';

  @override
  String get chipWaiting => 'Czeka na wysłanie';

  @override
  String get chipUploading => 'Wysyłanie';

  @override
  String get chipUploadRefused => 'Odmowa wysłania';

  @override
  String get modelStatusUnknown => 'Nieznany';

  @override
  String get modelStatusPending => 'Przetwarzanie';

  @override
  String get modelStatusAccepted => 'Przyjęta';

  @override
  String get modelStatusNeedsReview => 'Brak danych';

  @override
  String get modelStatusRejected => 'Odrzucona';

  @override
  String get modelStatusAwaitingVerification => 'Do sprawdzenia';

  @override
  String get modelPriceTypeUnknown => 'Nieznana';

  @override
  String get modelPriceTypeRegular => 'Zwykła';

  @override
  String get modelPriceTypePromotion => 'Promocja';

  @override
  String get modelPriceTypeLoyalty => 'Z kartą';

  @override
  String tagSale(String now, String regular) {
    return 'Promocja: $now (zwykle $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Data na cenówce: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Oferta: $count szt. za $total ($each za sztukę). Cena jednej sztuki osobno może być wyższa.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Cena ważna do $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Na cenówce: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Być może ten kod: $code';
  }

  @override
  String get tagUseThisCode => 'Użyj tego kodu';

  @override
  String get tagDiffers => 'Ten kod różni się od numeru na cenówce.';

  @override
  String tagProbably(String name) {
    return 'Prawdopodobnie: $name';
  }

  @override
  String get tagUseThis => 'Wybierz';

  @override
  String get entryMarkConfident => 'Odczytane ze zdjęcia';

  @override
  String get entryMarkCheck => 'Sprawdź';

  @override
  String get entryMarkNotRead => 'Nie odczytano';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Sprawdź. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Nie odczytano. $note';
  }

  @override
  String get entryAddDeposit => 'Dodaj kaucję';

  @override
  String get entryDeposit => 'Kaucja';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Przy kasie: $total $currency';
  }

  @override
  String get entryPrice => 'Cena';

  @override
  String get entryCurrency => 'Waluta';

  @override
  String get entryUnitPrice => 'Cena jednostkowa z etykiety (opcjonalnie)';

  @override
  String get entryProductName => 'Nazwa produktu';

  @override
  String get entryRequired => 'Wymagane';

  @override
  String get entryEnglishName => 'Nazwa angielska';

  @override
  String get entryEnglishNameOptional => 'Nazwa angielska (opcjonalnie)';

  @override
  String get entryBrand => 'Marka (opcjonalnie)';

  @override
  String get entrySize => 'Wielkość';

  @override
  String get entryUnit => 'Jednostka';

  @override
  String get entryBadBarcode =>
      'Nieprawidłowy kod. Sprawdź cyfry lub wyczyść pole.';

  @override
  String get entryShopCode =>
      'To wewnętrzny kod sklepu, a nie kod produktu. Zeskanuj kod na produkcie.';

  @override
  String get entryUnknownCurrency => 'Nieznany kod';

  @override
  String get entryEnterPrice => 'Wpisz cenę';

  @override
  String entryNoDecimals(String currency) {
    return 'Waluta $currency nie ma miejsc po przecinku. Wpisz same cyfry.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Wpisz cenę z maks. $decimals miejsca po przecinku',
      many: 'Wpisz cenę z maks. $decimals miejscami po przecinku',
      few: 'Wpisz cenę z maks. $decimals miejscami po przecinku',
      one: 'Wpisz cenę z maks. $decimals miejscem po przecinku',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Wpisz kaucję tak, jak wydrukowano';

  @override
  String get entryEnterSize => 'Wpisz wielkość';

  @override
  String get entryDigitsOnly => 'Same cyfry, bez separatorów tysięcy';

  @override
  String get entryPickUnit => 'Wybierz jednostkę';

  @override
  String get entryUnitPriceAsPrinted =>
      'Wpisz cenę jednostkową tak, jak wydrukowano';

  @override
  String get camStepStore => 'Wybierz sklep';

  @override
  String get camStepPhotograph => 'Zeskanuj cenówki';

  @override
  String get camStepCheck => 'Sprawdź ceny';

  @override
  String get camChooseFromGallery => 'Wybierz z galerii';

  @override
  String get camCheckLink => 'Sprawdź →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie wysłano: $count',
      many: 'Nie wysłano: $count',
      few: 'Nie wysłano: $count',
      one: 'Nie wysłano: $count',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Nie udało się otworzyć galerii.';

  @override
  String get camNotAPicture => 'Nie udało się odczytać tego pliku jako obrazu.';

  @override
  String get camCameraUnavailable =>
      'Nie można użyć aparatu. Sprawdź uprawnienie w ustawieniach.';

  @override
  String get camPhotoFailed => 'Nie udało się zrobić zdjęcia.';

  @override
  String get camSaveFailed =>
      'Nie udało się zapisać w telefonie. Sprawdź wolne miejsce.';

  @override
  String get camAlreadySent => 'To już zostało wysłane.';

  @override
  String get camHintPoint =>
      'Skieruj aparat na cenówki i dotknij „Skanuj cenę”.';

  @override
  String get camHintShelf => 'Jedna cenówka czy cała półka – działa tak i tak.';

  @override
  String get camHintDone => 'Gdy skończysz, dotknij „Gotowe” i sprawdź ceny.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zdjęcia',
      many: '$count zdjęć',
      few: '$count zdjęcia',
      one: '$count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galeria';

  @override
  String get camUndoLast => 'Cofnij';

  @override
  String get checkTitle => 'Sprawdź ceny';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ceny do sprawdzenia',
      many: '$count cen do sprawdzenia',
      few: '$count ceny do sprawdzenia',
      one: '$count cena do sprawdzenia',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze wysyła się $count zdjęcia.',
      many: 'Jeszcze wysyła się $count zdjęć.',
      few: 'Jeszcze wysyłają się $count zdjęcia.',
      one: 'Jeszcze wysyła się $count zdjęcie.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Nie udało się zatwierdzić, pociągnij w dół i spróbuj ponownie:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Nie udało się zatwierdzić:\n$names';
  }

  @override
  String get checkNoPrice => 'Brak ceny';

  @override
  String get checkNeedsBarcode => 'Potrzebny kod produktu';

  @override
  String get checkBarcodesDiffer => 'Kody się różnią';

  @override
  String get checkNeedsLook => 'Do sprawdzenia';

  @override
  String checkProcessingHeading(int count) {
    return 'Jeszcze niegotowe ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Zdjęcie zrobione o $time';
  }

  @override
  String get checkPhotoSending => 'Wysyłanie. Cenę sprawdzisz później.';

  @override
  String get checkPhotoProcessing => 'Przetwarzanie. Cenę sprawdzisz później.';

  @override
  String get checkNothing =>
      'Na razie nie ma nic do sprawdzenia. Zdjęcia są odczytywane po wysłaniu; pociągnij w dół, aby odświeżyć.';

  @override
  String checkNeedHeading(int count) {
    return 'Do sprawdzenia ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Rozbieżność cen ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Nie zgadza się z ceną jednostkową na etykiecie';

  @override
  String get checkDismissAll => 'Odrzuć wszystkie';

  @override
  String checkDismissTitle(int count) {
    return 'Odrzucić wszystkie ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Nic z tego nie zostało zapisane. Odrzucenie trwale usuwa te ceny i ich zdjęcia.';

  @override
  String checkDismissFailed(String names) {
    return 'Nie udało się odrzucić:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Gotowe ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Zobacz $count';
  }

  @override
  String get checkAcceptAll => 'Przyjmij wszystkie';

  @override
  String checkAcceptAllCount(int count) {
    return 'Przyjmij wszystkie ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Najpierw sprawdź każdą: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Przyjęto: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count do sprawdzenia',
      many: '$count do sprawdzenia',
      few: '$count do sprawdzenia',
      one: '$count do sprawdzenia',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count z błędem',
      many: '$count z błędem',
      few: '$count z błędem',
      one: '$count z błędem',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przyjąć $count ceny?',
      many: 'Przyjąć $count cen?',
      few: 'Przyjąć $count ceny?',
      one: 'Przyjąć $count cenę?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zostaje na liście: $why.',
      many: '$count zostaje na liście: $why.',
      few: '$count zostają na liście: $why.',
      one: '$count zostaje na liście: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Przyjmij $count';
  }

  @override
  String get checkDiscardTitle => 'Odrzucić tę cenę?';

  @override
  String get checkDiscardMessage =>
      'Nie została zapisana. Odrzucenie usunie ją i jej zdjęcie na zawsze.';

  @override
  String get checkFlagNotReady => 'niegotowe';

  @override
  String get checkFlagProductBarcode => 'potrzebny kod produktu';

  @override
  String get checkFlagBarcodesDiffer => 'kody się różnią';

  @override
  String get checkFlagNoPrice => 'brak ceny';

  @override
  String get checkFlagNoCurrency => 'brak waluty';

  @override
  String get checkFlagNoName => 'brak nazwy';

  @override
  String get checkFlagNoSize => 'brak wielkości';

  @override
  String get checkFlagPrice => 'cena do sprawdzenia';

  @override
  String get checkFlagCurrency => 'waluta do sprawdzenia';

  @override
  String get checkFlagDeposit => 'kaucja do sprawdzenia';

  @override
  String get checkFlagSize => 'wielkość do sprawdzenia';

  @override
  String get checkFlagUnit => 'jednostka do sprawdzenia';

  @override
  String get checkFlagName => 'nazwa do sprawdzenia';

  @override
  String get checkFlagSaleDate => 'data promocji do sprawdzenia';

  @override
  String get checkFlagReview => 'do sprawdzenia';

  @override
  String get historyTitle => 'Historia';

  @override
  String get historyFilterToCheck => 'Do sprawdzenia';

  @override
  String get historyFilterInProgress => 'W toku';

  @override
  String get historyFilterProblems => 'Problemy';

  @override
  String get historyFilterAll => 'Wszystkie';

  @override
  String get historyReadFailed => 'Nie udało się wczytać Twoich cen.';

  @override
  String get historyDiscardMessage =>
      'Nie została jeszcze wysłana. Odrzucenie trwale usunie ją i zdjęcie z tego telefonu.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się odczytać $count zapisanej ceny w tym telefonie.',
      many: 'Nie udało się odczytać $count zapisanych cen w tym telefonie.',
      few: 'Nie udało się odczytać $count zapisanych cen w tym telefonie.',
      one: 'Nie udało się odczytać $count zapisanej ceny w tym telefonie.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Do sprawdzenia ($count)';
  }

  @override
  String get historyYourPrices => 'Twoje ceny';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemu',
      many: '$count problemów',
      few: '$count problemy',
      one: '$count problem',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count w toku',
      many: '$count w toku',
      few: '$count w toku',
      one: '$count w toku',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Nic tu jeszcze nie ma.';

  @override
  String get historyLoadMore => 'Pokaż więcej';

  @override
  String get historyFilterTooltip => 'Filtruj według stanu';

  @override
  String get historyLabelPhoto => 'Zdjęcie etykiety';

  @override
  String get historyRetryNow => 'Ponów teraz';

  @override
  String get netBadSignIn => 'Nie udało się zalogować. Spróbuj za minutę.';

  @override
  String get netUnexpectedReply => 'Coś poszło nie tak. Spróbuj za minutę.';

  @override
  String get netTimeout => 'Trwało to zbyt długo. Spróbuj ponownie.';

  @override
  String get netUnreachable =>
      'Brak połączenia. Sprawdź zasięg i spróbuj ponownie.';

  @override
  String get netRequestFailed => 'Coś poszło nie tak. Spróbuj za minutę.';

  @override
  String get netServerProblem => 'Coś poszło nie tak. Spróbuj za minutę.';

  @override
  String get netPhotoMissing => 'Brakuje zdjęcia do tej ceny.';

  @override
  String get netUploadFailed => 'Wysyłanie nie powiodło się.';

  @override
  String get netCatalogFailed => 'Nie udało się zaktualizować listy produktów.';

  @override
  String get netLocationOff => 'Lokalizacja jest wyłączona.';

  @override
  String get netLocationNeeded =>
      'Aby znaleźć sklep, w którym jesteś, potrzebny jest dostęp do lokalizacji.';

  @override
  String get netLocationBlocked =>
      'Dostęp do lokalizacji jest zablokowany. Zezwól na niego w ustawieniach aplikacji.';

  @override
  String get netLocationApproximate =>
      'Dozwolona jest tylko przybliżona lokalizacja. Włącz dokładną w ustawieniach aplikacji.';

  @override
  String get netLocationNoFix =>
      'Nie udało się ustalić Twojej pozycji. Podejdź do okna i spróbuj ponownie.';

  @override
  String get listUnnamedItem => 'Bez nazwy';

  @override
  String get listLoading => 'Wczytywanie';

  @override
  String get listRetry => 'Ponów';

  @override
  String get listNavAdd => 'Skanuj';

  @override
  String get listNavProducts => 'Produkty';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Jak to działa';

  @override
  String get infoStepsHeading => 'Skanowanie cen krok po kroku';

  @override
  String infoStep1(String scanTab) {
    return 'Otwórz kartę „$scanTab” i wybierz sklep, w którym jesteś. Zawsze wybieraj sklep, aby ceny trafiały we właściwe miejsce.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Dotknij „$scanTags” i sfotografuj metki z cenami. Zrób tyle zdjęć, ile chcesz, a potem dotknij „$done”.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Sprawdź ceny. Dotknij „$verify”, aby obejrzeć jedną cenę, albo „$acceptAll”, gdy wszystkie ceny są wyraźnie czytelne.';
  }

  @override
  String get infoTagHeading => 'Jedna metka z ceną';

  @override
  String get infoTagBody =>
      'Wypełnij kadr metką, aby cena i kod kreskowy były ostre. Sklepy pokazane na liście z symbolem kodu kreskowego drukują kod kreskowy produktu (UPC) na metce z ceną. W takich sklepach sama metka zawiera wszystko, co potrzebne, i nie musisz uwzględniać produktu. W pozostałych sklepach uwzględnij też produkt, aby było widać jego kod.';

  @override
  String get infoShelfHeading => 'Kilka metek z cenami';

  @override
  String get infoShelfBody =>
      'Sfotografuj całą półkę naraz. Każda metka stanie się osobną ceną. Odsuń się, aż zmieszczą się wszystkie metki, i trzymaj telefon nieruchomo.';

  @override
  String get infoBarcodeHeading => 'Skanowanie kodu kreskowego';

  @override
  String get infoBarcodeBody =>
      'Potrzebne tylko w sklepach bez symbolu kodu kreskowego, gdzie metka nie ma kodu produktu. Zeskanuj kod z opakowania i trzymaj go w ramce.';

  @override
  String get infoTipsHeading => 'Warto wiedzieć';

  @override
  String get infoTip1 =>
      'Zdjęcia są przechowywane w telefonie i wysyłane, gdy jest połączenie.';

  @override
  String get infoTip2 => 'Niejasne ceny zostają dla Ciebie do sprawdzenia.';

  @override
  String get utilUnderMinute => 'poniżej 1 min';

  @override
  String utilMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String utilHours(int hours) {
    return '$hours godz.';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours godz. $minutes min';
  }

  @override
  String get privacyTitle => 'Prywatność i regulamin';

  @override
  String get privacyWhoHeading => 'Kim jesteś';

  @override
  String get privacyWhoBody =>
      'Nie pytamy o Twoje imię i nazwisko, e-mail ani numer telefonu i nie ma konta, na które trzeba się logować. Aplikacja nadaje każdej instalacji losowy identyfikator, aby serwer wiedział, które skany pochodzą z tej samej aplikacji. Ponowna instalacja tworzy nowy.';

  @override
  String get privacyKeepHeading => 'Co przechowujemy';

  @override
  String get privacyKeepBody =>
      'Dla każdego skanu: kody kreskowe, cenę i dane produktu, sklep, czas oraz Twój losowy identyfikator. Na tej podstawie serwer grupuje też Twoje skany w sesje, więc przechowuje informację o tym, w których sklepach i kiedy skanowano z tym identyfikatorem. Dzienniki techniczne zapisują identyfikator przy każdym żądaniu. Gdy telefon rejestruje się po raz pierwszy, serwer zapisuje także jego adres internetowy, aby wykrywać masowe rejestracje. Adres jest usuwany po 30 dniach lub od razu, gdy usuniesz swoje dane.';

  @override
  String get privacyNoAdsHeading => 'Bez reklam i śledzenia';

  @override
  String get privacyNoAdsBody =>
      'Nie ma reklam i nie dodajemy własnej analityki ani śledzenia. Aplikacja nigdy nie odczytuje Twojej lokalizacji w tle i przestaje wysyłać skany, gdy nie jest widoczna na ekranie.';

  @override
  String get privacyLocationHeading => 'Lokalizacja';

  @override
  String get privacyLocationBody =>
      'Lokalizacja jest odczytywana tylko podczas korzystania z aplikacji: gdy otwierasz ekran „Skanuj ceny”, rozpoczynasz skanowanie albo wybierasz lub dodajesz sklep. Służy do znalezienia sklepu, w którym jesteś. Serwer otrzymuje Twoją pozycję, aby wyświetlić pobliskie sklepy, a gdy dodajesz sklep, jest ona zapisywana jako lokalizacja tego sklepu. Skany są zapisywane ze sklepem, a nie z Twoją pozycją. Telefon zapamiętuje pobliskie sklepy, miejsce, w którym ich szukano, oraz ostatnio wybrany sklep wraz z Twoją ówczesną pozycją.';

  @override
  String get privacyPhotosHeading => 'Zdjęcia';

  @override
  String get privacyPhotosBody =>
      'Zdjęcie jest wysyłane tylko wtedy, gdy produkt nie jest jeszcze znany lub cena nie została potwierdzona. Serwer usuwa z niego ukryte dane, takie jak miejsce i czas wykonania, i kasuje je po obsłużeniu etykiety. Cogodzinne czyszczenie usuwa każde zdjęcie starsze niż godzina. Zdjęcie czekające na wysłanie zostaje w telefonie, dopóki nie zostanie wysłane lub go nie odrzucisz. Abyś mógł porównać cenę, telefon przechowuje też kopię, dopóki cena nie zostanie sprawdzona, odrzucona lub zapisana, nie dłużej niż 7 dni. Aby odczytać informacje z etykiety, serwer może wysłać zdjęcie do zewnętrznej usługi AI, która ma własne zasady przechowywania. Fotografuj etykiety i produkty, nie ludzi.';

  @override
  String get privacyCompaniesHeading => 'Inne firmy';

  @override
  String get privacyCompaniesBody =>
      'Kody kreskowe i tekst są odczytywane w Twoim telefonie za pomocą ML Kit firmy Google. Google zbiera z niego dane diagnostyczne i dane o użytkowaniu, takie jak model telefonu i to, jak dobrze sobie poradził, i może je wysyłać, gdy aplikacja jest zamknięta. Gdy dodajesz sklep, używane jest wyszukiwanie adresu w Twoim telefonie, obsługiwane przez jego producenta lub Google. W sklepie Walmart w USA telefon może otworzyć stronę produktu w serwisie walmart.com, aby znaleźć jego kod kreskowy. Walmart widzi wtedy adres internetowy telefonu, tak jak podczas przeglądania jego strony.';

  @override
  String get privacyDeletingHeading => 'Usuwanie Twoich danych';

  @override
  String get privacyDeletingBody =>
      '„Usuń moje dane” na ekranie profilu usuwa Twoje skany, sesje i losowy identyfikator z serwera i z tego telefonu. Dodane przez Ciebie sklepy i nazwy produktów pozostają, bez żadnej informacji o tym, kto je dodał.';

  @override
  String get privacyContactHeading => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Pytania dotyczące tego tekstu lub danych przechowywanych na serwerze: cdavis@nullref.io. Nie możemy wyszukać Twoich skanów po imieniu i nazwisku, ponieważ serwer ich nie zna. Aby je usunąć, użyj „Usuń moje dane”.';

  @override
  String get privacyTermsHeading => 'Regulamin';

  @override
  String get privacyTermsBody =>
      'Wysłane przez Ciebie ceny mogą być pokazywane innym i wykorzystywane w statystykach cen, bez Twojego identyfikatora. Wysyłaj tylko to, co widzisz na własne oczy, i przestrzegaj zasad sklepu, w którym jesteś. Możemy odrzucać wpisy lub zablokować aplikację, która wysyła fałszywe lub szkodliwe wpisy. Ceny pochodzą od kupujących i mogą być błędne lub nieaktualne, więc nie polegaj na nich.';

  @override
  String get privacyStoreDataHeading => 'Dane o sklepach';

  @override
  String get privacyStoreDataBody =>
      'Nazwy i lokalizacje sklepów zawierają dane z OpenStreetMap, © autorzy OpenStreetMap, oraz z Overture Maps.';

  @override
  String get meDeleteTitle => 'Usunąć Twoje dane?';

  @override
  String get meDeleteMessage =>
      'Twoje skany, sesje, poziomy i identyfikator zostaną usunięte z serwera, a skany czekające w tym telefonie przepadną. Tego nie można cofnąć.';

  @override
  String get meDeleteConfirm => 'Usuń';

  @override
  String get meDeleted => 'Twoje dane zostały usunięte.';

  @override
  String get meChangeIdTitle => 'Zmienić ID urządzenia?';

  @override
  String get meChangeIdMessage =>
      'To to samo, co utworzenie nowego konta. Dostajesz nowe ID, a skany, sesje i poziomy zostają przy starym ID, którego nie da się odzyskać. Można to zrobić raz dziennie.';

  @override
  String get meChangeIdConfirm => 'Zmień ID';

  @override
  String get meIdChanged => 'Masz teraz nowe ID urządzenia.';

  @override
  String get meIdChangeLimited =>
      'ID można zmienić raz dziennie. Spróbuj później.';

  @override
  String meNothingDeleted(String reason) {
    return 'Nic nie usunięto. $reason';
  }

  @override
  String get meAppBuild => 'Wersja aplikacji';

  @override
  String get meAppBuildCopied => 'Skopiowano wersję aplikacji.';

  @override
  String get meServerBuild => 'Wersja serwera';

  @override
  String get meServerBuildUnknown => 'nieznana';

  @override
  String get meServerBuildCopied => 'Skopiowano wersję serwera.';

  @override
  String get meScansSent => 'Wysłane skany';

  @override
  String get meToCheck => 'Do sprawdzenia';

  @override
  String get meAccepted => 'Przyjęte';

  @override
  String get meBeingProcessed => 'Przetwarzane';

  @override
  String get meDeleteData => 'Usuń moje dane';

  @override
  String get meHistory => 'Historia';

  @override
  String get meAllowUploads => 'Zezwól na zdjęcia z galerii';

  @override
  String get meAllowUploadsDetail =>
      'Wył.: można wysyłać tylko zdjęcia z aparatu. Wł.: można też wybierać zdjęcia z galerii.';

  @override
  String get meAdvanced => 'Zaawansowane';

  @override
  String get meSentCaptures => 'Wysłane';

  @override
  String get meDetails => 'Szczegóły';

  @override
  String get meAnonymous => 'Anonimowy uczestnik';

  @override
  String get meNoName => 'Nie przechowujemy imienia ani e-maila.';

  @override
  String get meSignedUp => 'Data rejestracji';

  @override
  String get meDifferentProducts => 'Różne produkty';

  @override
  String get meDifferentStores => 'Różne sklepy';

  @override
  String get meScansPerSession => 'Skany na wizytę';

  @override
  String get meTimeScanning => 'Czas skanowania';

  @override
  String get meWaiting => 'Czekają w telefonie';

  @override
  String get meDeviceId => 'ID urządzenia';

  @override
  String get sessionTitle => 'Sesje skanowania';

  @override
  String get lookTitle => 'Wygląd';

  @override
  String get lookTheme => 'Motyw';

  @override
  String get lookLight => 'Jasny';

  @override
  String get lookDark => 'Ciemny';

  @override
  String get lookPhone => 'Telefon';

  @override
  String get lookPhoneNote =>
      '„Telefon” oznacza jasny lub ciemny motyw według ustawień telefonu.';

  @override
  String get storeSentLater => 'Sklep zostanie wysłany z pierwszą ceną.';

  @override
  String get storeRequired => 'Wymagane';

  @override
  String get storeAddTitle => 'Dodaj sklep';

  @override
  String get storeReadingAddress => 'Ustalanie adresu';

  @override
  String get storeName => 'Nazwa sklepu';

  @override
  String get storeChain => 'Sieć (opcjonalnie)';

  @override
  String get storeCity => 'Miejscowość';

  @override
  String get storeState => 'Województwo lub powiat (opcjonalnie)';

  @override
  String get storeRegion => 'Region (opcjonalnie)';

  @override
  String get storeCountry => 'Kod kraju';

  @override
  String get storeCountryHelp => 'Dwie litery, np. EE lub US';

  @override
  String get storeCountryError => 'Dwie litery';

  @override
  String get storeAddButton => 'Dodaj sklep';

  @override
  String get storePositionFailed => 'Nie udało się ustalić Twojej pozycji.';

  @override
  String get storeLoadFailed => 'Nie udało się wczytać sklepów.';

  @override
  String storeSeenBefore(String city) {
    return '$city · znany z wcześniejszych wizyt';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · dodany w tym telefonie';
  }

  @override
  String get storeWithin => 'W promieniu';

  @override
  String get storeOpenSettings => 'Ustawienia';

  @override
  String get storeFinding => 'Szukamy sklepów w pobliżu';

  @override
  String storeNoNameMatch(String distance) {
    return 'W promieniu $distance nie ma sklepu o takiej nazwie.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'W promieniu $distance nie znamy żadnego sklepu.';
  }

  @override
  String get storeNoneRemembered =>
      'W pobliżu nie ma sklepu z poprzednich wizyt.';

  @override
  String get productReadFailed => 'Nie udało się wczytać produktów.';

  @override
  String get productScan => 'Skanuj produkt';

  @override
  String get productUnknown =>
      'Nikt jeszcze nie zapisał tego produktu. Zeskanuj jego cenówkę w zakładce „Skanuj”, aby dodać pierwszą cenę.';

  @override
  String get productLookupFailed =>
      'Nie udało się wyszukać produktu. Sprawdź zasięg.';

  @override
  String get productLookingUp => 'Szukanie...';

  @override
  String get productTitle => 'Produkty';

  @override
  String get productTrends => 'Trendy';

  @override
  String get productSearch => 'Nazwa produktu lub UPC';

  @override
  String get productNoneFound => 'Nie znaleziono produktów.';

  @override
  String get productLoadMore => 'Pokaż więcej';

  @override
  String get productListUpdating =>
      'Aktualizowanie listy produktów w telefonie...';

  @override
  String get productListMissing =>
      'W tym telefonie nie ma jeszcze listy produktów.';

  @override
  String get productListProgress => 'Aktualizowanie listy produktów';

  @override
  String productListFailed(String error) {
    return 'Nie udało się zaktualizować listy produktów. $error';
  }

  @override
  String get trendReadPricesFailed => 'Nie udało się wczytać cen.';

  @override
  String get trendReadFailed => 'Nie udało się wczytać trendu cen.';

  @override
  String get trendTitle => 'Ceny';

  @override
  String get trendNoPrices =>
      'Nie ma jeszcze cen tego produktu. Zeskanuj jego cenówkę w zakładce „Skanuj”, aby dodać pierwszą.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · typowa cena';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency za $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Od $low do $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ceny',
      many: '$count cen',
      few: '$count ceny',
      one: '$count cena',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores sklepu',
      many: '$stores sklepów',
      few: '$stores sklepów',
      one: '$stores sklepu',
    );
    return '$_temp0 z $_temp1, najnowsza $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na razie tylko $count ceny, więc podchodź do tego ostrożnie.',
      many: 'Na razie tylko $count cen, więc podchodź do tego ostrożnie.',
      few: 'Na razie tylko $count ceny, więc podchodź do tego ostrożnie.',
      one: 'Na razie tylko $count cena, więc może nie być typowa.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Te ceny mają $days dnia.',
      many: 'Te ceny mają $days dni.',
      few: 'Te ceny mają $days dni.',
      one: 'Te ceny mają $days dzień.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ceny',
      many: '$count cen',
      few: '$count ceny',
      one: '$count cena',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Według regionów, za $unit';
  }

  @override
  String get trendWholeCountry => 'Cały kraj';

  @override
  String get trendNoPricesHere => 'Nie ma tu jeszcze cen.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Do trendu potrzebne są ceny z dwóch różnych miesięcy. Na razie jest tylko $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Mediana ceny za $unit według miesięcy, od $first do $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ceny',
      many: '$count cen',
      few: '$count ceny',
      one: '$count cena',
    );
    return '$_temp0 · opak. $size $unit';
  }

  @override
  String get trendPackSmaller => 'Opakowanie się zmniejszyło.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: zmiany w czasie, za $unit';
  }

  @override
  String get trendMineFailed => 'Nie udało się wczytać Twoich cen.';

  @override
  String get trendNothingToCompare =>
      'Na razie nie ma czego porównywać. Produkt pojawi się tu, gdy będzie mieć ceny z dwóch różnych miesięcy.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Środkowa (medianowa) zmiana ceny jednostkowej $count zeskanowanych przez Ciebie produktów',
      many:
          'Środkowa (medianowa) zmiana ceny jednostkowej $count zeskanowanych przez Ciebie produktów',
      few:
          'Środkowa (medianowa) zmiana ceny jednostkowej $count zeskanowanych przez Ciebie produktów',
      one:
          'Zmiana ceny jednostkowej $count zeskanowanego przez Ciebie produktu',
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
    return 'Od $first do $latest $currency za $unit';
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
      other: '$count skanu',
      many: '$count skanów',
      few: '$count skany',
      one: '$count skan',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skanu w tym telefonie nie jest jeszcze wliczone.',
      many: '$count skanów w tym telefonie nie jest jeszcze wliczonych.',
      few: '$count skany w tym telefonie nie są jeszcze wliczone.',
      one: '$count skan w tym telefonie nie jest jeszcze wliczony.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Nie ma jeszcze sesji skanowania.';

  @override
  String get sessionLoadMore => 'Pokaż więcej';

  @override
  String get sentFilterTooltip => 'Filtruj według stanu';

  @override
  String get sentFilterAll => 'Wszystkie';

  @override
  String get sentLegend => 'Legenda';

  @override
  String get sentNothing => 'Jeszcze nic nie wysłano.';

  @override
  String get sentLoadMore => 'Pokaż więcej';

  @override
  String get scanTitle => 'Zeskanuj kod';

  @override
  String get scanBadRead => 'Kod nie odczytał się poprawnie. Próbuj dalej.';

  @override
  String get scanShopCode => 'To wewnętrzny kod sklepu, a nie kod produktu.';

  @override
  String get scanHold => 'Trzymaj kod kreskowy w ramce.';

  @override
  String get scanSkip => 'Pomiń';

  @override
  String get scanNoCamera =>
      'Aparat jest niedostępny. Zezwól na dostęp w ustawieniach aplikacji.';

  @override
  String get scanTorch => 'Latarka';

  @override
  String get awardNoLevel => 'Brak poziomu';

  @override
  String get awardProgressLabel => 'Postęp do następnego poziomu';

  @override
  String get awardTop => 'Masz już najwyższy poziom.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skanu',
      many: '$target skanów',
      few: '$target skanów',
      one: '$target skanu',
    );
    return '$scans z $_temp0. Do poziomu „$level” brakuje: $remaining.';
  }

  @override
  String get awardEarned => 'Zdobyty';

  @override
  String get awardNotEarned => 'Jeszcze niezdobyty';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skanu',
      many: '$count skanów',
      few: '$count skany',
      one: '$count skan',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Oglądacz witryn';

  @override
  String get awardBargainHunter => 'Łowca okazji';

  @override
  String get awardPriceSleuth => 'Detektyw cenowy';

  @override
  String get awardMarketWatcher => 'Obserwator rynku';

  @override
  String get awardInflationOracle => 'Wyrocznia inflacji';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodnia z rzędu',
      many: '$count tygodni z rzędu',
      few: '$count tygodnie z rzędu',
      one: '$count tydzień z rzędu',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Postęp do celu tygodnia';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cel tygodnia osiągnięty: $count skanu.',
      many: 'Cel tygodnia osiągnięty: $count skanów.',
      few: 'Cel tygodnia osiągnięty: $count skany.',
      one: 'Cel tygodnia osiągnięty: $count skan.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skanu',
      many: '$goal skanów',
      few: '$goal skanów',
      one: '$goal skanu',
    );
    return '$done z $_temp0 w tym tygodniu.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Wersja debug, serwer: $server';
  }

  @override
  String get meServerLocal => 'Lokalny';

  @override
  String get meServerProduction => 'Produkcyjny';

  @override
  String get meServerAddressInvalid =>
      'Adres serwera w tej wersji jest nieprawidłowy.';

  @override
  String get meServerAddressInsecure =>
      'Ta wersja wymaga bezpiecznego (https) adresu serwera.';

  @override
  String get serverPhotoPurged =>
      'Zdjęcie usunięto, zanim zostało odczytane. Wpisz dane i wyślij ponownie.';

  @override
  String get serverGaveUp =>
      'Nie udało się odczytać tej ceny. Popraw ją i wyślij ponownie.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Kod na cenówce należy do innego produktu.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'W tej sieci kod z cenówki oznacza już inny produkt.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'W tym sklepie kod z cenówki oznacza już inny produkt.';

  @override
  String get serverNoBarcode =>
      'Nie zeskanowano ani nie odczytano ze zdjęcia żadnego kodu.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Kod na cenówce ($tag) i na produkcie ($product) są różne. Który jest właściwy?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code to nieprawidłowy kod kreskowy.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code to nie jest kod produktu. Zeskanuj ten na produkcie.';
  }

  @override
  String get serverNoPrice =>
      'Nie wpisano ani nie odczytano z etykiety żadnej ceny.';

  @override
  String get serverPriceNotPositive => 'Cena musi być większa niż 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Wpisana cena $typed różni się od ceny na etykiecie, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Nie wpisano ani nie odczytano z etykiety waluty.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency to nieznany kod waluty.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Waluta to $currency, ale ceny w tym sklepie są w $local.';
  }

  @override
  String get serverNeedsName => 'Nowy produkt wymaga nazwy.';

  @override
  String get serverNeedsSize => 'Nowy produkt wymaga wielkości.';

  @override
  String get serverSizeNotPositive => 'Wielkość musi być większa niż 0.';

  @override
  String get serverNeedsUnit => 'Nowy produkt wymaga jednostki.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'za kilogram',
      'litre': 'za litr',
      'piece': 'za sztukę',
      'other': 'za jednostkę',
    });
    return 'To mocno odbiega od zwykłej ceny, wynoszącej około $median $currency $_temp0. Sprawdź i wyślij ponownie, jeśli się zgadza.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'za kilogram',
      'litre': 'za litr',
      'piece': 'za sztukę',
      'other': 'za jednostkę',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'w kilogramach',
      'litre': 'w litrach',
      'piece': 'w sztukach',
      'other': 'w innych jednostkach',
    });
    return 'Cena jednostkowa na etykiecie jest podana $_temp0, a wielkość mierzona jest $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'za kilogram',
      'litre': 'za litr',
      'piece': 'za sztukę',
      'other': 'za jednostkę',
    });
    return 'Cena podzielona przez wielkość to $actual $_temp0, a na etykiecie jest $printed.';
  }

  @override
  String get meLanguage => 'Język';

  @override
  String get camWhere => 'Gdzie jesteś?';

  @override
  String get camStripStore => 'Sklep';

  @override
  String get camStripPhoto => 'Zdjęcie';

  @override
  String get camStripCheck => 'Sprawdź';

  @override
  String get meAutoVerify => 'Automatyczne zatwierdzanie';

  @override
  String get meAutoVerifyDetail =>
      'Wył.: sprawdzasz każdą cenę przed zapisaniem. Wł.: wyraźnie odczytane ceny są zapisywane bez pytania; niejasne nadal czekają na ciebie.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zapisano $count cen',
      few: 'Zapisano $count ceny',
      one: 'Zapisano $count cenę',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Wymagana aktualizacja';

  @override
  String get updateBody =>
      'Ta wersja aplikacji jest zbyt stara, by działać z najnowszymi cenami. Zaktualizuj ją.';

  @override
  String get updateButton => 'Aktualizuj';

  @override
  String get updateCheckAgain => 'Sprawdź ponownie';

  @override
  String get updateOffer => 'Dostępna jest nowsza wersja aplikacji.';

  @override
  String get updateLater => 'Później';

  @override
  String get meSimulateOldApp => 'Pokaż ekran aktualizacji';

  @override
  String get trendsFailed => 'Nie udało się wczytać trendów.';

  @override
  String get trendsIndexTitle => 'O ile wzrosły ceny?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Porównane miesiące: $months';
  }

  @override
  String get trendsYear => '12 miesięcy';

  @override
  String get trendsEverything => 'Wszystko';

  @override
  String get trendsAllProducts => 'Wszystkie produkty';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Pierwszy miesiąc to 100. Dotknij linii, aby zobaczyć miesiąc.';

  @override
  String get trendsMoversTitle => 'Największe zmiany w ciągu roku';

  @override
  String get trendsRose => 'Najszybciej drożeją';

  @override
  String get trendsFell => 'Najszybciej tanieją';

  @override
  String get trendsNoFallers => 'Żadna cena nie spadła.';

  @override
  String get trendsShrinkTitle => 'Mniejsze opakowania';

  @override
  String trendsShrinkCount(int count) {
    return 'Produkty, które zmalały w tym roku: $count';
  }

  @override
  String get trendsShrinkNone => 'Nie znaleziono mniejszych opakowań.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Cena na półce $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change za $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Sklepy: $count';
  }

  @override
  String get trendsShowAll => 'Pokaż wszystkie';

  @override
  String get trendsChainsTitle => 'Które sieci są tańsze?';

  @override
  String get trendsChainsHint =>
      'W porównaniu z typową ceną tych samych produktów, ostatnie 6 miesięcy.';

  @override
  String trendsCheaper(String size) {
    return 'o $size taniej';
  }

  @override
  String trendsDearer(String size) {
    return 'o $size drożej';
  }

  @override
  String get trendsTypical => 'Typowo';

  @override
  String get trendsSalesTitle => 'Jak często są promocje?';

  @override
  String get trendsNotEnough =>
      'Za mało cen na ten wykres. Dodaj więcej cen, aby pomóc.';

  @override
  String get trendsMine => 'Moje skany';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Ceny: $prices · Produkty: $products · Sklepy: $stores';
  }

  @override
  String get catDairy => 'Nabiał';

  @override
  String get catBakery => 'Pieczywo';

  @override
  String get catMeat => 'Mięso i ryby';

  @override
  String get catPantry => 'Spiżarnia';

  @override
  String get catFrozen => 'Mrożonki';

  @override
  String get catDrinks => 'Napoje';

  @override
  String get catSnacks => 'Przekąski';

  @override
  String get catHousehold => 'Dom';

  @override
  String get catPersonal => 'Higiena';

  @override
  String get catBaby => 'Dzieci i zwierzęta';

  @override
  String get catOther => 'Inne';

  @override
  String get meDistanceUnits => 'Jednostki odległości';

  @override
  String get meKilometres => 'Kilometry';

  @override
  String get meMiles => 'Mile';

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
    return 'Gotowe. $saved.';
  }

  @override
  String get checkBackToScan => 'Wróć do skanowania';

  @override
  String get goalTitle => 'Nasz cel';

  @override
  String get goalOpenHeading =>
      'Otwarty zapis tego, ile rzeczy naprawdę kosztują';

  @override
  String get goalOpenBody =>
      'Price Scout ma wspólnymi siłami budować zbiór prawdziwych cen z półek, zbieranych przez ludzi takich jak ty, po jednej etykiecie. Jest niezależny od jakiegokolwiek rządu i firmy.';

  @override
  String get goalIndependentBody =>
      'Oficjalne dane o inflacji pochodzą od rządów i dużych organizacji i bywają spóźnione, uśrednione lub trudne do sprawdzenia. Uważamy, że każdy powinien widzieć, co naprawdę dzieje się z cenami.';

  @override
  String get goalHowHeading => 'Jak to działa';

  @override
  String get goalHowBody =>
      'Każda zeskanowana cena dodaje mały element do wspólnego obrazu. Z czasem te elementy pokazują, jak zmienia się cena tego samego produktu, od sklepu do sklepu i z miesiąca na miesiąc.';

  @override
  String get goalAheadHeading => 'Dokąd zmierzamy';

  @override
  String get goalAheadWorld => 'Zbierać ceny z całego świata.';

  @override
  String get goalAheadCompare =>
      'Porównywać produkty tej samej firmy między regionami i krajami.';

  @override
  String get goalAheadMonitor =>
      'Śledzić inflację i shrinkflację w czasie za pomocą narzędzi, z których każdy może korzystać.';

  @override
  String get goalClosing =>
      'Chcemy zbierać o tobie jak najmniej danych. W sekcji o prywatności opisano dokładnie, co przechowujemy.';

  @override
  String get storeTagBarcode => 'Na cenówkach jest kod kreskowy produktu';

  @override
  String get detailTitle => 'Szczegóły produktu';

  @override
  String get detailBrand => 'Marka';

  @override
  String get detailBarcode => 'Kod kreskowy';

  @override
  String get detailShopCode => 'Kod sklepu';

  @override
  String get detailGrade => 'Klasa';

  @override
  String get detailLowest => 'Najniższa';

  @override
  String get detailHighest => 'Najwyższa';

  @override
  String get detailLatest => 'Ostatnia cena';

  @override
  String get detailStores => 'Sklepy';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Około $price $currency za $size';
  }

  @override
  String get detailRegularOnly =>
      'Zwykłe ceny z ostatnich 180 dni. Promocje i ceny z kartą nie są liczone.';

  @override
  String detailSince(String change, String month) {
    return '$change od: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Przejrzano Twoje ostatnie zapisane ceny: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Cena jednostkowa na etykiecie: $price';
  }

  @override
  String get storeWhichOne => 'W którym sklepie jesteś?';

  @override
  String get storeNoneOfThese => 'Żaden z nich';

  @override
  String get offlineBanner =>
      'Brak połączenia. Skany są zapisywane i wysyłane później.';

  @override
  String offlineWaiting(int count) {
    return 'Czeka na wysłanie: $count';
  }

  @override
  String get meDebugging => 'Debugowanie';

  @override
  String get meDebuggingDetail =>
      'Dodatkowe narzędzia do badania problemów z aplikacją.';

  @override
  String get fixSavePhoto => 'Zapisz zdjęcie w telefonie';

  @override
  String get fixPhotoSaved => 'Zdjęcie zapisano w Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Nie udało się zapisać zdjęcia.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency za $size';
  }

  @override
  String get messagesTitle => 'Wiadomości';

  @override
  String get messagesIntro =>
      'Napisz do nas o problemie lub pomyśle. Nasze odpowiedzi pojawią się tutaj. Aplikacja szuka odpowiedzi przy uruchomieniu i raz na godzinę, gdy jest otwarta.';

  @override
  String get messagesEmpty => 'Brak wiadomości.';

  @override
  String get messagesHint => 'Twoja wiadomość';

  @override
  String get messagesSend => 'Wyślij';

  @override
  String get messagesYou => 'Ty';

  @override
  String get messagesNew => 'Nowa';

  @override
  String get messagesLimited =>
      'Wysłano dziś wiele wiadomości. Poczekaj na odpowiedź.';

  @override
  String get messagesSendFailed =>
      'Nie wysłano wiadomości. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get privacyMessagesHeading => 'Wiadomości do nas';

  @override
  String get privacyMessagesBody =>
      'Jeśli piszesz do nas z ekranu Profil, przechowujemy Twoją wiadomość i naszą odpowiedź razem z Twoim losowym identyfikatorem, abyśmy mogli Ci odpowiedzieć. Nie podawaj w wiadomości imienia, danych kontaktowych ani niczego prywatnego. Tylko my możemy je czytać; nigdy nie są pokazywane innym osobom. Przechowujemy je, dopóki nie usuniesz swoich danych.';
}
