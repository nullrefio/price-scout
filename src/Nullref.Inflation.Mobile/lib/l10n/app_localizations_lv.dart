// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get commonCancel => 'Atcelt';

  @override
  String get commonDiscard => 'Atmest';

  @override
  String get commonKeep => 'Paturēt';

  @override
  String get commonDone => 'Gatavs';

  @override
  String get commonTryAgain => 'Mēģināt vēlreiz';

  @override
  String get commonVerify => 'Apstiprināt';

  @override
  String get commonEdit => 'Labot';

  @override
  String get commonChange => 'Mainīt';

  @override
  String get commonGotIt => 'Sapratu';

  @override
  String get commonTakePhoto => 'Skenēt cenu';

  @override
  String get fixNoTagNumber =>
      'No cenu zīmes netika nolasīts svītrkoda numurs.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Numurs $code uz zīmes nav pilns svītrkods, tāpēc to neizmanto.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Numurs $code uz zīmes ir veikala paša numurs, nevis preces svītrkods.';
  }

  @override
  String get fixCouldNotDiscard => 'Neizdevās atmest.';

  @override
  String get fixCouldNotRead => 'Neizdevās ielādēt šo cenu.';

  @override
  String get fixScanTitle => 'Noskenējiet preces svītrkodu';

  @override
  String fixUseShelfCode(String code) {
    return 'Tāds pats kā uz zīmes: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Svītrkodi uz zīmes un preces atšķiras. Kurš ir pareizais?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Zīme: $tag\nPrece: $product';
  }

  @override
  String get fixUseTagCode => 'Izmantot zīmes kodu';

  @override
  String get fixUseProductCode => 'Izmantot preces kodu';

  @override
  String get fixDecodedFromPhoto => 'Nolasīts no foto';

  @override
  String get fixReadFromDigits => 'Nolasīts no drukātajiem cipariem';

  @override
  String get fixFromTag => 'No cenu zīmes';

  @override
  String get fixCopiedFromShelf => 'Nokopēts no cenu zīmes';

  @override
  String get fixScannedFromProduct => 'Noskenēts no preces';

  @override
  String get fixScanToVerify =>
      'Lai apstiprinātu cenu, noskenējiet preces svītrkodu.';

  @override
  String get fixAlreadySent => 'Šī cena jau ir nosūtīta.';

  @override
  String get fixCouldNotSave => 'Neizdevās saglabāt.';

  @override
  String get fixTitleVerify => 'Apstiprināt cenu';

  @override
  String get fixTitleEditBarcodes => 'Labot svītrkodus';

  @override
  String fixNextOf(int total, int position) {
    return 'Nākamā: $position/$total';
  }

  @override
  String get fixSaveChanges => 'Saglabāt';

  @override
  String get fixPhotoLabel => 'Cenu zīmes foto';

  @override
  String get fixPhotoError => 'Foto nevar parādīt.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lauki jāpārbauda',
      one: '$count lauks jāpārbauda',
      zero: '$count lauku jāpārbauda',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Šo cenu vairs nevar mainīt.';

  @override
  String fixPhotoTaken(String time) {
    return 'Fotografēts $time';
  }

  @override
  String get fixShelfCodeLabel => 'Svītrkods uz zīmes';

  @override
  String get fixProductBarcodeLabel => 'Svītrkods uz preces';

  @override
  String get fixBarcodesMatch => 'Zīmes un iepakojuma svītrkodi sakrīt';

  @override
  String get fixNoProductCode =>
      'Preces svītrkods netika nolasīts. Noskenējiet kodu uz preces.';

  @override
  String get fixScanProductButton => 'Skenēt preci';

  @override
  String get fixCardLabelPhoto => 'Zīmes foto';

  @override
  String get chipWaiting => 'Gaida nosūtīšanu';

  @override
  String get chipUploading => 'Notiek sūtīšana';

  @override
  String get chipUploadRefused => 'Sūtīšana noraidīta';

  @override
  String get modelStatusUnknown => 'Nezināms';

  @override
  String get modelStatusPending => 'Apstrādā';

  @override
  String get modelStatusAccepted => 'Pieņemta';

  @override
  String get modelStatusNeedsReview => 'Trūkst datu';

  @override
  String get modelStatusRejected => 'Noraidīta';

  @override
  String get modelStatusAwaitingVerification => 'Gatava apstiprināšanai';

  @override
  String get modelPriceTypeUnknown => 'Nezināma';

  @override
  String get modelPriceTypeRegular => 'Parastā';

  @override
  String get modelPriceTypePromotion => 'Akcija';

  @override
  String get modelPriceTypeLoyalty => 'Ar klienta karti';

  @override
  String tagSale(String now, String regular) {
    return 'Akcija: $now (parasti $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Datums uz zīmes: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Piedāvājums: $count gab. par $total ($each/gab.). Pērkot pa vienai, cena var būt augstāka.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Cena spēkā līdz $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Uz zīmes rakstīts: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Iespējams, šis svītrkods: $code';
  }

  @override
  String get tagUseThisCode => 'Izmantot šo svītrkodu';

  @override
  String get tagDiffers => 'Šis svītrkods atšķiras no numura uz zīmes.';

  @override
  String tagProbably(String name) {
    return 'Iespējams: $name';
  }

  @override
  String get tagUseThis => 'Izmantot';

  @override
  String get entryMarkConfident => 'Nolasīts no foto';

  @override
  String get entryMarkCheck => 'Pārbaudiet';

  @override
  String get entryMarkNotRead => 'Nav nolasīts';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Pārbaudiet. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Nav nolasīts. $note';
  }

  @override
  String get entryAddDeposit => 'Pievienot depozītu';

  @override
  String get entryDeposit => 'Depozīts';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Kasē: $total $currency';
  }

  @override
  String get entryPrice => 'Cena';

  @override
  String get entryCurrency => 'Valūta';

  @override
  String get entryUnitPrice => 'Vienības cena uz zīmes (neobligāti)';

  @override
  String get entryProductName => 'Preces nosaukums';

  @override
  String get entryRequired => 'Obligāts';

  @override
  String get entryEnglishName => 'Nosaukums angliski';

  @override
  String get entryEnglishNameOptional => 'Nosaukums angliski (neobligāti)';

  @override
  String get entryBrand => 'Zīmols (neobligāti)';

  @override
  String get entrySize => 'Izmērs';

  @override
  String get entryUnit => 'Mērvienība';

  @override
  String get entryBadBarcode =>
      'Nederīgs svītrkods. Pārbaudiet ciparus vai notīriet lauku.';

  @override
  String get entryShopCode =>
      'Tas ir veikala iekšējais kods, nevis preces svītrkods. Noskenējiet kodu uz preces.';

  @override
  String get entryUnknownCurrency => 'Nezināms kods';

  @override
  String get entryEnterPrice => 'Ievadiet cenu';

  @override
  String entryNoDecimals(String currency) {
    return 'Valūtai $currency nav decimāldaļu. Ievadiet tikai ciparus.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Ievadiet cenu ar ne vairāk kā $decimals zīmēm aiz komata',
      one: 'Ievadiet cenu ar ne vairāk kā $decimals zīmi aiz komata',
      zero: 'Ievadiet cenu ar ne vairāk kā $decimals zīmēm aiz komata',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Ievadiet depozītu, kā uz zīmes';

  @override
  String get entryEnterSize => 'Ievadiet izmēru';

  @override
  String get entryDigitsOnly =>
      'Ievadiet tikai ciparus, bez tūkstošu atdalītājiem';

  @override
  String get entryPickUnit => 'Izvēlieties mērvienību';

  @override
  String get entryUnitPriceAsPrinted => 'Ievadiet vienības cenu, kā uz zīmes';

  @override
  String get camStepStore => 'Izvēlieties veikalu';

  @override
  String get camStepPhotograph => 'Skenējiet cenu zīmes';

  @override
  String get camStepCheck => 'Pārbaudiet cenas';

  @override
  String get camChooseFromGallery => 'Izvēlēties no galerijas';

  @override
  String get camCheckLink => 'Pārbaudīt →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neizdevās nosūtīt',
      one: '$count neizdevās nosūtīt',
      zero: '$count neizdevās nosūtīt',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Neizdevās atvērt galeriju.';

  @override
  String get camNotAPicture => 'Šo failu neizdevās nolasīt kā attēlu.';

  @override
  String get camCameraUnavailable =>
      'Neizdevās izmantot kameru. Pārbaudiet tās atļauju iestatījumos.';

  @override
  String get camPhotoFailed => 'Neizdevās nofotografēt.';

  @override
  String get camSaveFailed =>
      'Neizdevās saglabāt tālrunī. Pārbaudiet brīvo vietu.';

  @override
  String get camAlreadySent => 'Tas jau ir nosūtīts.';

  @override
  String get camHintPoint =>
      'Pavērsiet pret cenu zīmēm un pieskarieties Skenēt cenu.';

  @override
  String get camHintShelf => 'Viena zīme vai viss plaukts, der abi.';

  @override
  String get camHintDone =>
      'Kad pabeidzat, pieskarieties Gatavs un pārbaudiet cenas.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto',
      one: '$count foto',
      zero: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerija';

  @override
  String get camUndoLast => 'Atsaukt pēdējo';

  @override
  String get checkTitle => 'Pārbaudīt cenas';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cenas jāpārbauda',
      one: '$count cena jāpārbauda',
      zero: '$count cenu jāpārbauda',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vēl tiek sūtīti $count.',
      one: 'Vēl tiek sūtīts $count.',
      zero: 'Vēl tiek sūtīti $count.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Neizdevās apstiprināt, pavelciet uz leju un mēģiniet vēlreiz:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Neizdevās apstiprināt:\n$names';
  }

  @override
  String get checkNoPrice => 'Nav cenas';

  @override
  String get checkNeedsBarcode => 'Vajag preces svītrkodu';

  @override
  String get checkBarcodesDiffer => 'Svītrkodi atšķiras';

  @override
  String get checkNeedsLook => 'Jāpārbauda';

  @override
  String checkProcessingHeading(int count) {
    return 'Vēl nav gatavs ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Fotografēts plkst. $time';
  }

  @override
  String get checkPhotoSending =>
      'Notiek sūtīšana. Cenu varēsiet pārbaudīt vēlāk.';

  @override
  String get checkPhotoProcessing =>
      'Notiek apstrāde. Cenu varēsiet pārbaudīt vēlāk.';

  @override
  String get checkNothing =>
      'Vēl nav ko pārbaudīt. Foto tiek nolasīti pēc nosūtīšanas; pavelciet uz leju, lai skatītu vēlreiz.';

  @override
  String checkNeedHeading(int count) {
    return 'Jāpārbauda ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Cenas neatbilstība ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Neatbilst etiķetē norādītajai vienības cenai';

  @override
  String get checkDismissAll => 'Noraidīt visu';

  @override
  String checkDismissTitle(int count) {
    return 'Noraidīt visu ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Nekas no tā nav ierakstīts. Noraidot šīs cenas un to fotoattēli tiks neatgriezeniski dzēsti.';

  @override
  String checkDismissFailed(String names) {
    return 'Neizdevās noraidīt:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Gatavas ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Skatīt $count';
  }

  @override
  String get checkAcceptAll => 'Apstiprināt visas';

  @override
  String checkAcceptAllCount(int count) {
    return 'Apstiprināt visas ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Vispirms jāpārbauda katra: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Pieņemtas: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jāpārbauda',
      one: '$count jāpārbauda',
      zero: '$count jāpārbauda',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neizdevās',
      one: '$count neizdevās',
      zero: '$count neizdevās',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apstiprināt $count cenas?',
      one: 'Apstiprināt $count cenu?',
      zero: 'Apstiprināt $count cenu?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paliek sarakstā: $why.',
      one: '$count paliek sarakstā: $why.',
      zero: '$count paliek sarakstā: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Apstiprināt $count';
  }

  @override
  String get checkDiscardTitle => 'Atmest šo cenu?';

  @override
  String get checkDiscardMessage =>
      'Tā vēl nav reģistrēta. Atmetot tā un tās foto tiek neatgriezeniski dzēsti.';

  @override
  String get checkFlagNotReady => 'nav gatava';

  @override
  String get checkFlagProductBarcode => 'vajag preces svītrkodu';

  @override
  String get checkFlagBarcodesDiffer => 'svītrkodi atšķiras';

  @override
  String get checkFlagNoPrice => 'nav cenas';

  @override
  String get checkFlagNoCurrency => 'nav valūtas';

  @override
  String get checkFlagNoName => 'nav nosaukuma';

  @override
  String get checkFlagNoSize => 'nav izmēra';

  @override
  String get checkFlagPrice => 'jāpārbauda cena';

  @override
  String get checkFlagCurrency => 'jāpārbauda valūta';

  @override
  String get checkFlagDeposit => 'jāpārbauda depozīts';

  @override
  String get checkFlagSize => 'jāpārbauda izmērs';

  @override
  String get checkFlagUnit => 'jāpārbauda mērvienība';

  @override
  String get checkFlagName => 'jāpārbauda nosaukums';

  @override
  String get checkFlagSaleDate => 'jāpārbauda akcijas datums';

  @override
  String get checkFlagReview => 'lūdzu, pārbaudiet';

  @override
  String get historyTitle => 'Vēsture';

  @override
  String get historyFilterToCheck => 'Jāpārbauda';

  @override
  String get historyFilterInProgress => 'Procesā';

  @override
  String get historyFilterProblems => 'Problēmas';

  @override
  String get historyFilterAll => 'Visas';

  @override
  String get historyReadFailed => 'Neizdevās nolasīt jūsu cenas.';

  @override
  String get historyDiscardMessage =>
      'Tā vēl nav nosūtīta. Atmetot tā un foto tiek neatgriezeniski dzēsti no šī tālruņa.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Neizdevās nolasīt $count šajā tālrunī saglabātas cenas.',
      one: 'Neizdevās nolasīt $count šajā tālrunī saglabātu cenu.',
      zero: 'Neizdevās nolasīt $count šajā tālrunī saglabātu cenu.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Jāpārbauda ($count)';
  }

  @override
  String get historyYourPrices => 'Jūsu cenas';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problēmas',
      one: '$count problēma',
      zero: '$count problēmu',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count procesā',
      one: '$count procesā',
      zero: '$count procesā',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Šeit vēl nekā nav.';

  @override
  String get historyLoadMore => 'Ielādēt vēl';

  @override
  String get historyFilterTooltip => 'Filtrēt pēc statusa';

  @override
  String get historyLabelPhoto => 'Zīmes foto';

  @override
  String get historyRetryNow => 'Mēģināt tagad';

  @override
  String get netBadSignIn => 'Neizdevās pierakstīties. Mēģiniet pēc minūtes.';

  @override
  String get netUnexpectedReply =>
      'Kaut kas nogāja greizi. Mēģiniet pēc minūtes.';

  @override
  String get netTimeout => 'Tas aizņēma pārāk ilgu laiku. Mēģiniet vēlreiz.';

  @override
  String get netUnreachable =>
      'Neizdevās izveidot savienojumu. Pārbaudiet signālu un mēģiniet vēlreiz.';

  @override
  String get netRequestFailed =>
      'Kaut kas nogāja greizi. Mēģiniet pēc minūtes.';

  @override
  String get netServerProblem =>
      'Kaut kas nogāja greizi. Mēģiniet pēc minūtes.';

  @override
  String get netPhotoMissing => 'Trūkst šīs cenas foto.';

  @override
  String get netUploadFailed => 'Sūtīšana neizdevās.';

  @override
  String get netCatalogFailed => 'Neizdevās atjaunināt preču sarakstu.';

  @override
  String get netLocationOff => 'Atrašanās vietas noteikšana ir izslēgta.';

  @override
  String get netLocationNeeded =>
      'Lai atrastu veikalu, kurā esat, vajadzīga atrašanās vietas atļauja.';

  @override
  String get netLocationBlocked =>
      'Atrašanās vietas atļauja ir bloķēta. Atļaujiet to lietotnes iestatījumos.';

  @override
  String get netLocationApproximate =>
      'Atļauta tikai aptuvena atrašanās vieta. Ieslēdziet precīzu atrašanās vietu lietotnes iestatījumos.';

  @override
  String get netLocationNoFix =>
      'Neizdevās noteikt jūsu atrašanās vietu. Pieejiet pie loga un mēģiniet vēlreiz.';

  @override
  String get listUnnamedItem => 'Prece bez nosaukuma';

  @override
  String get listLoading => 'Notiek ielāde';

  @override
  String get listRetry => 'Atkārtot';

  @override
  String get listNavAdd => 'Skenēt';

  @override
  String get listNavProducts => 'Preces';

  @override
  String get listNavMe => 'Profils';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Kā tas darbojas';

  @override
  String get infoStepsHeading => 'Cenu skenēšana soli pa solim';

  @override
  String infoStep1(String scanTab) {
    return 'Atveriet cilni “$scanTab” un izvēlieties veikalu, kurā atrodaties. Vienmēr izvēlieties veikalu, lai cenas nonāktu pareizajā vietā.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Pieskarieties “$scanTags” un nofotografējiet cenu zīmes. Uzņemiet tik fotoattēlu, cik vēlaties, tad pieskarieties “$done”.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Pārbaudiet cenas. Pieskarieties “$verify”, lai apskatītu vienu cenu, vai “$acceptAll”, kad visas cenas ir skaidri salasāmas.';
  }

  @override
  String get infoTagHeading => 'Viena cenu zīme';

  @override
  String get infoTagBody =>
      'Piepildiet kadru ar zīmi, lai cena un svītrkods būtu skaidri redzami. Veikali, kas veikalu sarakstā redzami ar svītrkoda simbolu, drukā produkta svītrkodu (UPC) uz cenu zīmes. Šajos veikalos zīmē ir viss nepieciešamais, un produktu kadrā iekļaut nav vajadzības. Citos veikalos iekļaujiet arī produktu, lai būtu redzams tā svītrkods.';

  @override
  String get infoShelfHeading => 'Vairākas cenu zīmes';

  @override
  String get infoShelfBody =>
      'Nofotografējiet visu plauktu uzreiz. Katra zīme kļūst par atsevišķu cenu. Atkāpieties, līdz iekļaujas visas zīmes, un turiet tālruni mierīgi.';

  @override
  String get infoBarcodeHeading => 'Svītrkoda skenēšana';

  @override
  String get infoBarcodeBody =>
      'Vajadzīgs tikai veikalos bez svītrkoda simbola, kur cenu zīmei nav produkta svītrkoda. Noskenējiet svītrkodu uz iepakojuma un turiet to rāmī.';

  @override
  String get infoTipsHeading => 'Der zināt';

  @override
  String get infoTip1 =>
      'Fotoattēli tiek glabāti jūsu tālrunī un nosūtīti, kad ir savienojums.';

  @override
  String get infoTip2 => 'Neskaidras cenas tiek atstātas jums apskatei.';

  @override
  String get utilUnderMinute => 'mazāk par 1 min';

  @override
  String utilMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String utilHours(int hours) {
    return '$hours st.';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours st. $minutes min';
  }

  @override
  String get privacyTitle => 'Privātums un noteikumi';

  @override
  String get privacyWhoHeading => 'Kas jūs esat';

  @override
  String get privacyWhoBody =>
      'Mēs neprasām jūsu vārdu, e-pasta adresi vai tālruņa numuru, un nav konta, kurā pierakstīties. Lietotne katrai instalācijai piešķir nejaušu ID, lai serveris zinātu, kuri skenējumi nāk no vienas un tās pašas lietotnes. Pārinstalējot tiek izveidots jauns ID.';

  @override
  String get privacyKeepHeading => 'Ko mēs glabājam';

  @override
  String get privacyKeepBody =>
      'Par katru skenējumu: svītrkodus, cenu un preces datus, veikalu, laiku un jūsu nejaušo ID. No tiem serveris arī sagrupē jūsu skenējumus sesijās, tāpēc tam ir zināms, kuros veikalos un kad šis ID ir skenējis. Tehniskajos žurnālos ID tiek ierakstīts pie katra pieprasījuma. Kad tālrunis reģistrējas pirmo reizi, serveris saglabā arī tā interneta adresi, lai pamanītu masveida reģistrācijas. Adrese tiek dzēsta pēc 30 dienām vai uzreiz, kad izdzēs savus datus.';

  @override
  String get privacyNoAdsHeading => 'Bez reklāmām, bez izsekošanas';

  @override
  String get privacyNoAdsBody =>
      'Reklāmu nav, un mēs nepievienojam savu analītiku vai izsekošanu. Lietotne nekad nenolasa jūsu atrašanās vietu fonā, un tā pārtrauc sūtīt skenējumus, kamēr nav redzama.';

  @override
  String get privacyLocationHeading => 'Atrašanās vieta';

  @override
  String get privacyLocationBody =>
      'Atrašanās vieta tiek nolasīta tikai tad, kad lietojat lietotni: kad atverat cenu skenēšanas ekrānu, sākat skenēšanu vai izvēlaties vai pievienojat veikalu. To izmanto, lai atrastu veikalu, kurā esat. Serveris saņem jūsu atrašanās vietu, lai parādītu tuvumā esošos veikalus, un, kad pievienojat veikalu, tā tiek saglabāta kā šī veikala atrašanās vieta. Skenējumi tiek saglabāti ar veikalu, nevis ar jūsu atrašanās vietu. Tālrunis atceras tuvumā esošos veikalus, vietu, no kuras tos meklējāt, un pēdējo izvēlēto veikalu kopā ar jūsu toreizējo atrašanās vietu.';

  @override
  String get privacyPhotosHeading => 'Foto';

  @override
  String get privacyPhotosBody =>
      'Fotoattēls tiek nosūtīts tikai tad, ja produkts vēl nav zināms vai neesat apstiprinājis cenu. Serveris noņem slēpto informāciju, piemēram, kur un kad tas uzņemts, un izdzēš attēlu, kad etiķete ir apstrādāta. Ikstundas tīrīšana izdzēš visus attēlus, kas vecāki par stundu. Nosūtīšanu gaidošs attēls paliek tālrunī, līdz tas ir nosūtīts vai jūs to atmetat. Lai jūs varētu pārbaudīt cenu, tālrunis glabā arī kopiju, līdz cena ir pārbaudīta, atmesta vai pierakstīta, un ne ilgāk par 7 dienām. Lai nolasītu etiķetes informāciju, serveris var nosūtīt attēlu ārējam MI pakalpojumam, kuram ir savi glabāšanas noteikumi. Fotografējiet cenu zīmes un produktus, nevis cilvēkus.';

  @override
  String get privacyCompaniesHeading => 'Citi uzņēmumi';

  @override
  String get privacyCompaniesBody =>
      'Svītrkodi un teksts tiek nolasīti jūsu tālrunī ar Google ML Kit. Google no tā vāc diagnostikas un lietojuma datus, piemēram, jūsu tālruņa modeli un to, cik labi tas darbojās, un var tos nosūtīt, kad lietotne ir aizvērta. Pievienojot veikalu, tiek izmantota jūsu tālruņa adrešu meklēšana, ko nodrošina tā ražotājs vai Google. ASV Walmart veikalā tālrunis var atvērt preces lapu vietnē walmart.com, lai atrastu tās svītrkodu. Tad Walmart redz jūsu tālruņa interneta adresi, tāpat kā pārlūkojot tās vietni.';

  @override
  String get privacyDeletingHeading => 'Jūsu datu dzēšana';

  @override
  String get privacyDeletingBody =>
      'Profila ekrāna poga „Dzēst manus datus” izdzēš jūsu skenējumus, sesijas un nejaušo ID no servera un šī tālruņa. Jūsu pievienotie veikali un preču nosaukumi paliek, un nekas nenorāda, kas tos pievienojis.';

  @override
  String get privacyContactHeading => 'Saziņa';

  @override
  String get privacyContactBody =>
      'Jautājumi par šo tekstu vai par serverī glabātajiem datiem: cdavis@nullref.io. Mēs nevaram atrast jūsu skenējumus pēc vārda, jo serveris jūsu vārdu nezina. Lai tos dzēstu, izmantojiet „Dzēst manus datus”.';

  @override
  String get privacyTermsHeading => 'Lietošanas noteikumi';

  @override
  String get privacyTermsBody =>
      'Jūsu nosūtītās cenas var tikt rādītas citiem un izmantotas cenu statistikā bez jūsu ID. Sūtiet tikai to, ko pats redzējāt, un ievērojiet tā veikala noteikumus, kurā atrodaties. Mēs varam noraidīt ierakstus vai bloķēt lietotni, kas sūta nepatiesus vai ļaunprātīgus ierakstus. Cenas nāk no pircējiem un var būt nepareizas vai novecojušas, tāpēc nepaļaujieties uz tām.';

  @override
  String get privacyStoreDataHeading => 'Veikalu dati';

  @override
  String get privacyStoreDataBody =>
      'Veikalu nosaukumi un atrašanās vietas ietver datus no OpenStreetMap, © OpenStreetMap līdzautori, un no Overture Maps.';

  @override
  String get meDeleteTitle => 'Dzēst jūsu datus?';

  @override
  String get meDeleteMessage =>
      'Jūsu skenējumi, sesijas, līmeņi un ID tiek izdzēsti no servera, un šajā tālrunī gaidošie skenējumi tiek atmesti. To nevar atsaukt.';

  @override
  String get meDeleteConfirm => 'Dzēst';

  @override
  String get meDeleted => 'Jūsu dati ir izdzēsti.';

  @override
  String get meChangeIdTitle => 'Mainīt ierīces ID?';

  @override
  String get meChangeIdMessage =>
      'Tas ir tas pats, kas izveidot jaunu kontu. Jūs saņemat jaunu ID, bet skenējumi, sesijas un līmeņi paliek pie vecā ID, ko atgūt nevar. To var darīt reizi dienā.';

  @override
  String get meChangeIdConfirm => 'Mainīt ID';

  @override
  String get meIdChanged => 'Jums tagad ir jauns ierīces ID.';

  @override
  String get meIdChangeLimited => 'ID var mainīt reizi dienā. Mēģiniet vēlāk.';

  @override
  String meNothingDeleted(String reason) {
    return 'Nekas netika izdzēsts. $reason';
  }

  @override
  String get meAppBuild => 'Lietotnes versija';

  @override
  String get meAppBuildCopied => 'Lietotnes versija nokopēta.';

  @override
  String get meServerBuild => 'Servera versija';

  @override
  String get meServerBuildUnknown => 'nav zināma';

  @override
  String get meServerBuildCopied => 'Servera versija nokopēta.';

  @override
  String get meScansSent => 'Nosūtītie';

  @override
  String get meToCheck => 'Jāpārbauda';

  @override
  String get meAccepted => 'Pieņemtie';

  @override
  String get meBeingProcessed => 'Apstrādē';

  @override
  String get meDeleteData => 'Dzēst manus datus';

  @override
  String get meHistory => 'Vēsture';

  @override
  String get meAllowUploads => 'Atļaut foto sūtīšanu';

  @override
  String get meAllowUploadsDetail =>
      'Izslēgts: var nosūtīt tikai ar kameru uzņemtus foto. Ieslēgts: var izvēlēties foto arī no galerijas.';

  @override
  String get meAdvanced => 'Papildu';

  @override
  String get meSentCaptures => 'Nosūtītie uzņēmumi';

  @override
  String get meDetails => 'Informācija';

  @override
  String get meAnonymous => 'Anonīms dalībnieks';

  @override
  String get meNoName => 'Vārds un e-pasts netiek glabāti.';

  @override
  String get meSignedUp => 'Pievienojies';

  @override
  String get meDifferentProducts => 'Dažādas preces';

  @override
  String get meDifferentStores => 'Dažādi veikali';

  @override
  String get meScansPerSession => 'Skenējumi vienā apmeklējumā';

  @override
  String get meTimeScanning => 'Skenēšanas laiks';

  @override
  String get meWaiting => 'Gaida šajā tālrunī';

  @override
  String get meDeviceId => 'Ierīces ID';

  @override
  String get sessionTitle => 'Skenēšanas sesijas';

  @override
  String get lookTitle => 'Izskats';

  @override
  String get lookTheme => 'Motīvs';

  @override
  String get lookLight => 'Gaišs';

  @override
  String get lookDark => 'Tumšs';

  @override
  String get lookPhone => 'Tālrunis';

  @override
  String get lookPhoneNote =>
      '„Tālrunis” atbilst tālruņa gaišajam vai tumšajam iestatījumam.';

  @override
  String get storeSentLater => 'Veikals tiks nosūtīts kopā ar jūsu pirmo cenu.';

  @override
  String get storeRequired => 'Obligāts';

  @override
  String get storeAddTitle => 'Pievienot veikalu';

  @override
  String get storeReadingAddress => 'Nolasa adresi';

  @override
  String get storeName => 'Veikala nosaukums';

  @override
  String get storeChain => 'Ķēde (neobligāti)';

  @override
  String get storeCity => 'Pilsēta vai ciems';

  @override
  String get storeState => 'Novads (neobligāti)';

  @override
  String get storeRegion => 'Reģions (neobligāti)';

  @override
  String get storeCountry => 'Valsts kods';

  @override
  String get storeCountryHelp => 'Divi burti, piemēram, EE vai US';

  @override
  String get storeCountryError => 'Divi burti';

  @override
  String get storeAddButton => 'Pievienot veikalu';

  @override
  String get storePositionFailed => 'Neizdevās noteikt jūsu atrašanās vietu.';

  @override
  String get storeLoadFailed => 'Neizdevās ielādēt veikalus.';

  @override
  String storeSeenBefore(String city) {
    return '$city · šeit redzēts agrāk';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · pievienots šajā tālrunī';
  }

  @override
  String get storeWithin => 'Rādiuss';

  @override
  String get storeOpenSettings => 'Atvērt iestatījumus';

  @override
  String get storeFinding => 'Meklē tuvumā esošos veikalus';

  @override
  String storeNoNameMatch(String distance) {
    return '$distance rādiusā nav veikala ar šādu nosaukumu.';
  }

  @override
  String storeNoneKnown(String distance) {
    return '$distance rādiusā nav zināms neviens veikals.';
  }

  @override
  String get storeNoneRemembered =>
      'Tuvumā nav neviena veikala no iepriekšējiem apmeklējumiem.';

  @override
  String get productReadFailed => 'Neizdevās nolasīt preces.';

  @override
  String get productScan => 'Skenēt preci';

  @override
  String get productUnknown =>
      'Šo preci vēl neviens nav reģistrējis. Lai pievienotu pirmo cenu, noskenējiet tās cenu zīmi cilnē Skenēt.';

  @override
  String get productLookupFailed =>
      'Neizdevās sameklēt preci. Pārbaudiet signālu.';

  @override
  String get productLookingUp => 'Meklē...';

  @override
  String get productTitle => 'Preces';

  @override
  String get productTrends => 'Tendences';

  @override
  String get productSearch => 'Preces nosaukums vai UPC';

  @override
  String get productNoneFound => 'Preces nav atrastas.';

  @override
  String get productLoadMore => 'Ielādēt vēl';

  @override
  String get productListUpdating => 'Atjaunina preču sarakstu šajā tālrunī...';

  @override
  String get productListMissing => 'Preču saraksta šajā tālrunī vēl nav.';

  @override
  String get productListProgress => 'Atjaunina preču sarakstu';

  @override
  String productListFailed(String error) {
    return 'Neizdevās atjaunināt preču sarakstu. $error';
  }

  @override
  String get trendReadPricesFailed => 'Neizdevās nolasīt cenas.';

  @override
  String get trendReadFailed => 'Neizdevās nolasīt cenu tendenci.';

  @override
  String get trendTitle => 'Cenas';

  @override
  String get trendNoPrices =>
      'Šai precei vēl nav reģistrētu cenu. Lai pievienotu pirmo, noskenējiet tās cenu zīmi cilnē Skenēt.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · tipiskā cena';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency / $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Diapazons $low–$high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cenas',
      one: '$count cena',
      zero: '$count cenu',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores veikaliem',
      one: '$stores veikala',
      zero: '$stores veikaliem',
    );
    return '$_temp0 no $_temp1, jaunākā $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pagaidām tikai $count cenas, tāpēc vērtējiet piesardzīgi.',
      one: 'Pagaidām tikai $count cena, tāpēc tā var nebūt tipiska.',
      zero: 'Pagaidām tikai $count cenu, tāpēc vērtējiet piesardzīgi.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Šīs cenas ir $days dienas vecas.',
      one: 'Šīs cenas ir $days dienu vecas.',
      zero: 'Šīs cenas ir $days dienu vecas.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cenas',
      one: '$count cena',
      zero: '$count cenu',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Pa reģioniem, par $unit';
  }

  @override
  String get trendWholeCountry => 'Visa valsts';

  @override
  String get trendNoPricesHere => 'Šeit vēl nav cenu.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Tendencei vajag cenas no diviem dažādiem mēnešiem. Pagaidām ir tikai viens: $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Mediānas cena par $unit pa mēnešiem, $first – $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cenas',
      one: '$count cena',
      zero: '$count cenu',
    );
    return '$_temp0 · iepakojums $size $unit';
  }

  @override
  String get trendPackSmaller => 'Iepakojums kļuvis mazāks.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: izmaiņas laika gaitā, par $unit';
  }

  @override
  String get trendMineFailed => 'Neizdevās nolasīt jūsu cenas.';

  @override
  String get trendNothingToCompare =>
      'Vēl nav ko salīdzināt. Prece parādās šeit, kad tai ir cenas no diviem dažādiem mēnešiem.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vienības cenas vidējās (mediānas) izmaiņas $count jūsu skenētām precēm',
      one: 'Vienības cenas izmaiņas $count jūsu skenētai precei',
      zero:
          'Vienības cenas vidējās (mediānas) izmaiņas $count jūsu skenētām precēm',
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
      other: '$count skenējumi',
      one: '$count skenējums',
      zero: '$count skenējumu',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count šajā tālrunī esošie skenējumi vēl nav ieskaitīti.',
      one: '$count šajā tālrunī esošais skenējums vēl nav ieskaitīts.',
      zero: '$count šajā tālrunī esošie skenējumi vēl nav ieskaitīti.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Vēl nav skenēšanas sesiju.';

  @override
  String get sessionLoadMore => 'Ielādēt vēl';

  @override
  String get sentFilterTooltip => 'Filtrēt pēc statusa';

  @override
  String get sentFilterAll => 'Visi';

  @override
  String get sentLegend => 'Apzīmējumi';

  @override
  String get sentNothing => 'Vēl nekas nav nosūtīts.';

  @override
  String get sentLoadMore => 'Ielādēt vēl';

  @override
  String get scanTitle => 'Noskenējiet svītrkodu';

  @override
  String get scanBadRead => 'Svītrkods netika nolasīts pareizi. Mēģiniet vēl.';

  @override
  String get scanShopCode =>
      'Tas ir veikala iekšējais kods, nevis preces svītrkods.';

  @override
  String get scanHold => 'Turiet svītrkodu rāmī.';

  @override
  String get scanSkip => 'Izlaist';

  @override
  String get scanNoCamera =>
      'Kamera nav pieejama. Atļaujiet piekļuvi kamerai lietotnes iestatījumos.';

  @override
  String get scanTorch => 'Lukturītis';

  @override
  String get awardNoLevel => 'Vēl nav līmeņa';

  @override
  String get awardProgressLabel => 'Virzība uz nākamo līmeni';

  @override
  String get awardTop => 'Jūs esat sasniedzis augstāko līmeni.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skenējumi',
      one: '$target skenējums',
      zero: '$target skenējumu',
    );
    return '$scans/$_temp0. Nākamais līmenis: $level, vēl atlicis $remaining.';
  }

  @override
  String get awardEarned => 'Iegūts';

  @override
  String get awardNotEarned => 'Vēl nav iegūts';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skenējumi',
      one: '$count skenējums',
      zero: '$count skenējumu',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Skatlogu vērotājs';

  @override
  String get awardBargainHunter => 'Atlaižu mednieks';

  @override
  String get awardPriceSleuth => 'Cenu detektīvs';

  @override
  String get awardMarketWatcher => 'Tirgus vērotājs';

  @override
  String get awardInflationOracle => 'Inflācijas orākuls';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedēļas pēc kārtas',
      one: '$count nedēļa pēc kārtas',
      zero: '$count nedēļu pēc kārtas',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Virzība uz nedēļas mērķi';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nedēļas mērķis sasniegts: $count skenējumi.',
      one: 'Nedēļas mērķis sasniegts: $count skenējums.',
      zero: 'Nedēļas mērķis sasniegts: $count skenējumu.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skenējumi',
      one: '$goal skenējums',
      zero: '$goal skenējumu',
    );
    return '$done/$_temp0 šonedēļ.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Testa versija, serveris: $server';
  }

  @override
  String get meServerLocal => 'Lokālais';

  @override
  String get meServerProduction => 'Produkcijas';

  @override
  String get meServerAddressInvalid =>
      'Servera adrese šajā versijā nav derīga.';

  @override
  String get meServerAddressInsecure =>
      'Šai versijai vajadzīga droša (https) servera adrese.';

  @override
  String get serverPhotoPurged =>
      'Foto tika izdzēsts, pirms to varēja nolasīt. Ievadiet datus un nosūtiet vēlreiz.';

  @override
  String get serverGaveUp =>
      'Šo cenu neizdevās nolasīt. Izlabojiet un nosūtiet vēlreiz.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Svītrkods uz zīmes pieder citai precei.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Šajā ķēdē zīmes svītrkods jau attiecas uz citu preci.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Šajā veikalā zīmes svītrkods jau attiecas uz citu preci.';

  @override
  String get serverNoBarcode =>
      'Svītrkods netika ne noskenēts, ne nolasīts no foto.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Svītrkods uz zīmes ($tag) un preces ($product) atšķiras. Kurš ir pareizais?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code nav derīgs svītrkods.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code nav preces svītrkods. Noskenējiet to, kas ir uz preces.';
  }

  @override
  String get serverNoPrice => 'Cena netika ne ievadīta, ne nolasīta no zīmes.';

  @override
  String get serverPriceNotPositive => 'Cenai jābūt lielākai par 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Ievadītā cena $typed atšķiras no cenas uz zīmes: $label.';
  }

  @override
  String get serverNoCurrency =>
      'Valūta netika ne ievadīta, ne nolasīta no zīmes.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency nav zināms valūtas kods.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Valūta ir $currency, bet cenas šajā veikalā ir $local.';
  }

  @override
  String get serverNeedsName => 'Jaunai precei vajag nosaukumu.';

  @override
  String get serverNeedsSize => 'Jaunai precei vajag izmēru.';

  @override
  String get serverSizeNotPositive => 'Izmēram jābūt lielākam par 0.';

  @override
  String get serverNeedsUnit => 'Jaunai precei vajag mērvienību.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'par kilogramu',
      'litre': 'par litru',
      'piece': 'par gabalu',
      'other': 'par vienību',
    });
    return 'Tas ievērojami atšķiras no ierastās cenas, kas ir apmēram $median $currency $_temp0. Pārbaudiet un, ja viss ir pareizi, nosūtiet vēlreiz.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'par kilogramu',
      'litre': 'par litru',
      'piece': 'par gabalu',
      'other': 'par vienību',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kilogramos',
      'litre': 'litros',
      'piece': 'gabalos',
      'other': 'citās vienībās',
    });
    return 'Vienības cena uz zīmes ir norādīta $_temp0, bet izmērs ir norādīts $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'par kilogramu',
      'litre': 'par litru',
      'piece': 'par gabalu',
      'other': 'par vienību',
    });
    return 'Cena, dalīta ar izmēru, ir $actual $_temp0, bet uz zīmes rakstīts $printed.';
  }

  @override
  String get meLanguage => 'Valoda';

  @override
  String get camWhere => 'Kur jūs esat?';

  @override
  String get camStripStore => 'Veikals';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Pārbaude';

  @override
  String get meAutoVerify => 'Automātiska apstiprināšana';

  @override
  String get meAutoVerifyDetail =>
      'Izslēgta: katru cenu pārbaudāt pirms saglabāšanas. Ieslēgta: skaidri nolasītas cenas tiek saglabātas bez jautāšanas; neskaidrās joprojām gaida jūs.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saglabātas $count cenas',
      one: 'Saglabāta $count cena',
      zero: 'Saglabātas $count cenas',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Nepieciešams atjauninājums';

  @override
  String get updateBody =>
      'Šī lietotnes versija ir pārāk veca jaunākajām cenām. Lūdzu, atjauniniet to.';

  @override
  String get updateButton => 'Atjaunināt';

  @override
  String get updateCheckAgain => 'Pārbaudīt vēlreiz';

  @override
  String get updateOffer => 'Ir pieejama jaunāka lietotnes versija.';

  @override
  String get updateLater => 'Vēlāk';

  @override
  String get meSimulateOldApp => 'Rādīt atjaunināšanas ekrānu';

  @override
  String get trendsFailed => 'Neizdevās ielādēt tendences.';

  @override
  String get trendsIndexTitle => 'Cik daudz ir kāpušas cenas?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Salīdzinātie mēneši: $months';
  }

  @override
  String get trendsYear => '12 mēneši';

  @override
  String get trendsEverything => 'Viss';

  @override
  String get trendsAllProducts => 'Visas preces';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Pirmais mēnesis ir 100. Pieskarieties līnijai, lai redzētu mēnesi.';

  @override
  String get trendsMoversTitle => 'Lielākās izmaiņas gada laikā';

  @override
  String get trendsRose => 'Visstraujāk dārgst';

  @override
  String get trendsFell => 'Visstraujāk lētāk';

  @override
  String get trendsNoFallers => 'Neviena cena nav kritusies.';

  @override
  String get trendsShrinkTitle => 'Mazāki iepakojumi';

  @override
  String trendsShrinkCount(int count) {
    return 'Šogad samazinātās preces: $count';
  }

  @override
  String get trendsShrinkNone => 'Mazāki iepakojumi nav atrasti.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Plaukta cena $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change par $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Veikali: $count';
  }

  @override
  String get trendsShowAll => 'Rādīt visus';

  @override
  String get trendsChainsTitle => 'Kuri tīkli ir lētāki?';

  @override
  String get trendsChainsHint =>
      'Salīdzinājumā ar to pašu preču parasto cenu, pēdējie 6 mēneši.';

  @override
  String trendsCheaper(String size) {
    return 'par $size lētāk';
  }

  @override
  String trendsDearer(String size) {
    return 'par $size dārgāk';
  }

  @override
  String get trendsTypical => 'Parasta cena';

  @override
  String get trendsSalesTitle => 'Cik bieži ir atlaides?';

  @override
  String get trendsNotEnough =>
      'Šai diagrammai vēl nepietiek cenu. Pievienojiet vēl, lai palīdzētu.';

  @override
  String get trendsMine => 'Mani skenējumi';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Cenas: $prices · Preces: $products · Veikali: $stores';
  }

  @override
  String get catDairy => 'Piena produkti';

  @override
  String get catBakery => 'Maizes izstrādājumi';

  @override
  String get catMeat => 'Gaļa un zivis';

  @override
  String get catPantry => 'Pārtikas krājumi';

  @override
  String get catFrozen => 'Saldēti produkti';

  @override
  String get catDrinks => 'Dzērieni';

  @override
  String get catSnacks => 'Uzkodas';

  @override
  String get catHousehold => 'Mājsaimniecība';

  @override
  String get catPersonal => 'Personīgā higiēna';

  @override
  String get catBaby => 'Bērniem un mājdzīvniekiem';

  @override
  String get catOther => 'Cits';

  @override
  String get meDistanceUnits => 'Attāluma mērvienība';

  @override
  String get meKilometres => 'Kilometri';

  @override
  String get meMiles => 'Jūdzes';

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
    return 'Viss gatavs. $saved.';
  }

  @override
  String get checkBackToScan => 'Atpakaļ uz skenēšanu';

  @override
  String get goalTitle => 'Mūsu mērķis';

  @override
  String get goalOpenHeading =>
      'Atvērts pārskats par to, cik lietas patiesībā maksā';

  @override
  String get goalOpenBody =>
      'Price Scout mērķis ir kopīgi veidot īstu plauktu cenu krājumu, ko vāc tādi cilvēki kā jūs, pa vienai cenu zīmei. Tas nav atkarīgs ne no vienas valdības vai uzņēmuma.';

  @override
  String get goalIndependentBody =>
      'Oficiālos inflācijas datus sniedz valdības un lielas organizācijas, un tie var kavēties, būt vidējoti vai grūti pārbaudāmi. Mēs uzskatām, ka ikvienam jāvar redzēt, kas ar cenām notiek patiesībā.';

  @override
  String get goalHowHeading => 'Kā tas darbojas';

  @override
  String get goalHowBody =>
      'Katra noskenētā cena pievieno kopējai ainai mazu gabaliņu. Laika gaitā šie gabaliņi parāda, kā mainās viena un tā paša produkta cena no veikala uz veikalu un no mēneša uz mēnesi.';

  @override
  String get goalAheadHeading => 'Uz kurieni ejam';

  @override
  String get goalAheadWorld => 'Vākt cenas no visas pasaules.';

  @override
  String get goalAheadCompare =>
      'Salīdzināt viena uzņēmuma produktus dažādos reģionos un valstīs.';

  @override
  String get goalAheadMonitor =>
      'Sekot inflācijai un saraušanās inflācijai laika gaitā ar rīkiem, ko var lietot ikviens.';

  @override
  String get goalClosing =>
      'Mēs vēlamies vākt par jums pēc iespējas mazāk datu. Sadaļā par privātumu redzams, ko tieši glabājam.';

  @override
  String get storeTagBarcode => 'Cenu zīmēs ir preces svītrkods';

  @override
  String get detailTitle => 'Preces informācija';

  @override
  String get detailBrand => 'Zīmols';

  @override
  String get detailBarcode => 'Svītrkods';

  @override
  String get detailShopCode => 'Veikala kods';

  @override
  String get detailGrade => 'Šķira';

  @override
  String get detailLowest => 'Zemākā';

  @override
  String get detailHighest => 'Augstākā';

  @override
  String get detailLatest => 'Jaunākā cena';

  @override
  String get detailStores => 'Veikali';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Apmēram $price $currency par $size';
  }

  @override
  String get detailRegularOnly =>
      'Parastās cenas pēdējās 180 dienās. Akciju un kartes cenas netiek skaitītas.';

  @override
  String detailSince(String change, String month) {
    return '$change kopš: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Pārskatītas jūsu pēdējās saglabātās cenas: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Vienības cena uz etiķetes: $price';
  }

  @override
  String get storeWhichOne => 'Kurā veikalā esat?';

  @override
  String get storeNoneOfThese => 'Neviens no šiem';

  @override
  String get offlineBanner =>
      'Nav savienojuma. Skenējumi tiek saglabāti un nosūtīti vēlāk.';

  @override
  String offlineWaiting(int count) {
    return 'Gaida nosūtīšanu: $count';
  }

  @override
  String get meDebugging => 'Atkļūdošana';

  @override
  String get meDebuggingDetail => 'Papildu rīki lietotnes problēmu izpētei.';

  @override
  String get fixSavePhoto => 'Saglabāt fotoattēlu tālrunī';

  @override
  String get fixPhotoSaved => 'Fotoattēls saglabāts mapē Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Fotoattēlu neizdevās saglabāt.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency par $size';
  }

  @override
  String get messagesTitle => 'Ziņojumi';

  @override
  String get messagesIntro =>
      'Raksti mums par problēmu vai ideju. Mūsu atbildes parādīsies šeit. Lietotne meklē atbildes startējot un reizi stundā, kamēr tā ir atvērta.';

  @override
  String get messagesEmpty => 'Vēl nav ziņojumu.';

  @override
  String get messagesHint => 'Tava ziņa';

  @override
  String get messagesSend => 'Sūtīt';

  @override
  String get messagesYou => 'Tu';

  @override
  String get messagesNew => 'Jauns';

  @override
  String get messagesLimited =>
      'Šodien esi nosūtījis daudz ziņojumu. Lūdzu, gaidi atbildi.';

  @override
  String get messagesSendFailed =>
      'Ziņojums netika nosūtīts. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String get privacyMessagesHeading => 'Ziņojumi mums';

  @override
  String get privacyMessagesBody =>
      'Ja raksti mums no profila ekrāna, mēs glabājam tavu ziņu un mūsu atbildi kopā ar tavu nejaušo ID, lai varētu tev atbildēt. Neraksti ziņā savu vārdu, kontaktinformāciju vai ko privātu. Tās varam lasīt tikai mēs; tās nekad netiek rādītas citiem. Mēs tās glabājam, līdz tu izdzēs savus datus.';
}
