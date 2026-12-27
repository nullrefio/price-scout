// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get commonCancel => 'Atšaukti';

  @override
  String get commonDiscard => 'Išmesti';

  @override
  String get commonKeep => 'Palikti';

  @override
  String get commonDone => 'Baigti';

  @override
  String get commonTryAgain => 'Bandyti dar';

  @override
  String get commonVerify => 'Patvirtinti';

  @override
  String get commonEdit => 'Taisyti';

  @override
  String get commonChange => 'Keisti';

  @override
  String get commonGotIt => 'Supratau';

  @override
  String get commonTakePhoto => 'Skenuoti kainą';

  @override
  String get fixNoTagNumber =>
      'Iš etiketės nenuskaitytas brūkšninio kodo numeris.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Numeris $code etiketėje nėra pilnas brūkšninis kodas, todėl nenaudojamas.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Numeris $code etiketėje yra parduotuvės vidinis, o ne prekės brūkšninis kodas.';
  }

  @override
  String get fixCouldNotDiscard => 'Nepavyko išmesti.';

  @override
  String get fixCouldNotRead => 'Nepavyko įkelti šios kainos.';

  @override
  String get fixScanTitle => 'Nuskaitykite prekės kodą';

  @override
  String fixUseShelfCode(String code) {
    return 'Toks pat kaip etiketėje: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Brūkšniniai kodai etiketėje ir ant prekės skiriasi. Kuris teisingas?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Etiketė: $tag\nPrekė: $product';
  }

  @override
  String get fixUseTagCode => 'Naudoti etiketės kodą';

  @override
  String get fixUseProductCode => 'Naudoti prekės kodą';

  @override
  String get fixDecodedFromPhoto => 'Nuskaityta iš nuotraukos';

  @override
  String get fixReadFromDigits => 'Perskaityta iš atspausdintų skaitmenų';

  @override
  String get fixFromTag => 'Iš kainos etiketės';

  @override
  String get fixCopiedFromShelf => 'Nukopijuota iš kainos etiketės';

  @override
  String get fixScannedFromProduct => 'Nuskaityta nuo prekės';

  @override
  String get fixScanToVerify =>
      'Kad patvirtintumėte kainą, nuskaitykite prekės brūkšninį kodą.';

  @override
  String get fixAlreadySent => 'Ši kaina jau išsiųsta.';

  @override
  String get fixCouldNotSave => 'Nepavyko išsaugoti.';

  @override
  String get fixTitleVerify => 'Patikrinkite kainą';

  @override
  String get fixTitleEditBarcodes => 'Taisyti kodus';

  @override
  String fixNextOf(int total, int position) {
    return 'Kita iš $total: $position';
  }

  @override
  String get fixSaveChanges => 'Išsaugoti';

  @override
  String get fixPhotoLabel => 'Kainos etiketės nuotrauka';

  @override
  String get fixPhotoError => 'Nuotraukos parodyti nepavyksta.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tikrintinų $count laukų',
      many: 'Tikrintino $count lauko',
      few: 'Tikrintini $count laukai',
      one: 'Tikrintinas $count laukas',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Šios kainos keisti nebegalima.';

  @override
  String fixPhotoTaken(String time) {
    return 'Fotografuota $time';
  }

  @override
  String get fixShelfCodeLabel => 'Brūkšninis kodas etiketėje';

  @override
  String get fixProductBarcodeLabel => 'Brūkšninis kodas ant prekės';

  @override
  String get fixBarcodesMatch => 'Etiketės ir pakuotės kodai sutampa';

  @override
  String get fixNoProductCode =>
      'Prekės kodas nenuskaitytas. Nuskaitykite kodą nuo prekės.';

  @override
  String get fixScanProductButton => 'Skenuoti prekės kodą';

  @override
  String get fixCardLabelPhoto => 'Etiketės nuotrauka';

  @override
  String get chipWaiting => 'Laukia siuntimo';

  @override
  String get chipUploading => 'Siunčiama';

  @override
  String get chipUploadRefused => 'Siuntimas atmestas';

  @override
  String get modelStatusUnknown => 'Nežinoma';

  @override
  String get modelStatusPending => 'Apdorojama';

  @override
  String get modelStatusAccepted => 'Priimta';

  @override
  String get modelStatusNeedsReview => 'Trūksta duomenų';

  @override
  String get modelStatusRejected => 'Atmesta';

  @override
  String get modelStatusAwaitingVerification => 'Reikia patikrinti';

  @override
  String get modelPriceTypeUnknown => 'Nežinoma';

  @override
  String get modelPriceTypeRegular => 'Įprasta';

  @override
  String get modelPriceTypePromotion => 'Akcija';

  @override
  String get modelPriceTypeLoyalty => 'Su kortele';

  @override
  String tagSale(String now, String regular) {
    return 'Akcija: $now (įprastai $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Data etiketėje: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Pasiūlymas: $count vnt. už $total (po $each). Perkant vieną atskirai kaina gali būti didesnė.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Kaina galioja iki $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Etiketėje: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Galbūt šis brūkšninis kodas: $code';
  }

  @override
  String get tagUseThisCode => 'Naudoti šį kodą';

  @override
  String get tagDiffers => 'Šis kodas skiriasi nuo numerio etiketėje.';

  @override
  String tagProbably(String name) {
    return 'Tikriausiai: $name';
  }

  @override
  String get tagUseThis => 'Naudoti';

  @override
  String get entryMarkConfident => 'Nuskaityta iš nuotraukos';

  @override
  String get entryMarkCheck => 'Patikrinkite';

  @override
  String get entryMarkNotRead => 'Nenuskaityta';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Patikrinkite. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Nenuskaityta. $note';
  }

  @override
  String get entryAddDeposit => 'Pridėti užstatą';

  @override
  String get entryDeposit => 'Užstatas';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Kasoje: $total $currency';
  }

  @override
  String get entryPrice => 'Kaina';

  @override
  String get entryCurrency => 'Valiuta';

  @override
  String get entryUnitPrice => 'Vieneto kaina etiketėje (neprivaloma)';

  @override
  String get entryProductName => 'Prekės pavadinimas';

  @override
  String get entryRequired => 'Privaloma';

  @override
  String get entryEnglishName => 'Pavadinimas anglų k.';

  @override
  String get entryEnglishNameOptional => 'Pavadinimas anglų k. (neprivaloma)';

  @override
  String get entryBrand => 'Prekės ženklas (neprivaloma)';

  @override
  String get entrySize => 'Dydis';

  @override
  String get entryUnit => 'Vienetas';

  @override
  String get entryBadBarcode =>
      'Netinkamas kodas. Patikrinkite skaitmenis arba išvalykite lauką.';

  @override
  String get entryShopCode =>
      'Tai vidinis parduotuvės kodas, o ne prekės kodas. Nuskaitykite kodą nuo prekės.';

  @override
  String get entryUnknownCurrency => 'Nežinomas kodas';

  @override
  String get entryEnterPrice => 'Įveskite kainą';

  @override
  String entryNoDecimals(String currency) {
    return 'Valiuta $currency neturi trupmeninės dalies. Įveskite tik skaitmenis.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other:
          'Įveskite kainą su ne daugiau kaip $decimals skaitmenų po kablelio',
      many: 'Įveskite kainą su ne daugiau kaip $decimals skaitmens po kablelio',
      few:
          'Įveskite kainą su ne daugiau kaip $decimals skaitmenimis po kablelio',
      one: 'Įveskite kainą su ne daugiau kaip $decimals skaitmeniu po kablelio',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Įveskite užstatą, kaip atspausdinta';

  @override
  String get entryEnterSize => 'Įveskite dydį';

  @override
  String get entryDigitsOnly => 'Tik skaitmenys, be tūkstančių skyriklių';

  @override
  String get entryPickUnit => 'Pasirinkite vienetą';

  @override
  String get entryUnitPriceAsPrinted =>
      'Įveskite vieneto kainą, kaip atspausdinta';

  @override
  String get camStepStore => 'Pasirinkite parduotuvę';

  @override
  String get camStepPhotograph => 'Nuskaitykite etiketes';

  @override
  String get camStepCheck => 'Patikrinkite kainas';

  @override
  String get camChooseFromGallery => 'Rinktis iš galerijos';

  @override
  String get camCheckLink => 'Tikrinti →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Neišsiųsta: $count',
      many: 'Neišsiųsta: $count',
      few: 'Neišsiųsta: $count',
      one: 'Neišsiųsta: $count',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Nepavyko atverti galerijos.';

  @override
  String get camNotAPicture =>
      'Šio failo nepavyko perskaityti kaip paveikslėlio.';

  @override
  String get camCameraUnavailable =>
      'Nepavyko naudoti kameros. Patikrinkite leidimą nustatymuose.';

  @override
  String get camPhotoFailed => 'Nepavyko nufotografuoti.';

  @override
  String get camSaveFailed =>
      'Nepavyko išsaugoti telefone. Patikrinkite laisvą vietą.';

  @override
  String get camAlreadySent => 'Tai jau išsiųsta.';

  @override
  String get camHintPoint =>
      'Nukreipkite į kainų etiketes ir spauskite „Skenuoti kainą“.';

  @override
  String get camHintShelf =>
      'Viena etiketė ar visa lentyna – tinka abu variantai.';

  @override
  String get camHintDone => 'Baigę spauskite „Baigti“ ir patikrinkite kainas.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuotraukų',
      many: '$count nuotraukos',
      few: '$count nuotraukos',
      one: '$count nuotrauka',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerija';

  @override
  String get camUndoLast => 'Atšaukti';

  @override
  String get checkTitle => 'Kainų tikrinimas';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tikrintinų $count kainų',
      many: 'Tikrintinos $count kainos',
      few: 'Tikrintinos $count kainos',
      one: 'Tikrintina $count kaina',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dar siunčiama $count nuotraukų.',
      many: 'Dar siunčiama $count nuotraukos.',
      few: 'Dar siunčiamos $count nuotraukos.',
      one: 'Dar siunčiama $count nuotrauka.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Nepavyko patvirtinti, patraukite žemyn ir bandykite dar:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Nepavyko patvirtinti:\n$names';
  }

  @override
  String get checkNoPrice => 'Nėra kainos';

  @override
  String get checkNeedsBarcode => 'Reikia prekės kodo';

  @override
  String get checkBarcodesDiffer => 'Kodai skiriasi';

  @override
  String get checkNeedsLook => 'Reikia peržiūrėti';

  @override
  String checkProcessingHeading(int count) {
    return 'Dar neparuošta ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Nufotografuota $time';
  }

  @override
  String get checkPhotoSending =>
      'Siunčiama. Kainą galėsite patikrinti vėliau.';

  @override
  String get checkPhotoProcessing =>
      'Apdorojama. Kainą galėsite patikrinti vėliau.';

  @override
  String get checkNothing =>
      'Kol kas nėra ką tikrinti. Nuotraukos nuskaitomos jas išsiuntus; patraukite žemyn, kad atnaujintumėte.';

  @override
  String checkNeedHeading(int count) {
    return 'Reikia peržiūrėti ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Kainos neatitikimas ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Neatitinka etiketėje nurodytos vieneto kainos';

  @override
  String get checkDismissAll => 'Atmesti viską';

  @override
  String checkDismissTitle(int count) {
    return 'Atmesti viską ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Niekas iš to nebuvo įrašyta. Atmetus šios kainos ir jų nuotraukos bus ištrintos visam laikui.';

  @override
  String checkDismissFailed(String names) {
    return 'Nepavyko atmesti:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Paruošta ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Peržiūrėti $count';
  }

  @override
  String get checkAcceptAll => 'Priimti visas';

  @override
  String checkAcceptAllCount(int count) {
    return 'Priimti visas ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Pirmiausia peržiūrėkite kiekvieną: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Priimta: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reikia peržiūrėti',
      many: '$count reikia peržiūrėti',
      few: '$count reikia peržiūrėti',
      one: '$count reikia peržiūrėti',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nepavyko',
      many: '$count nepavyko',
      few: '$count nepavyko',
      one: '$count nepavyko',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Priimti $count kainų?',
      many: 'Priimti $count kainos?',
      few: 'Priimti $count kainas?',
      one: 'Priimti $count kainą?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieka sąraše: $why.',
      many: '$count lieka sąraše: $why.',
      few: '$count lieka sąraše: $why.',
      one: '$count lieka sąraše: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Priimti $count';
  }

  @override
  String get checkDiscardTitle => 'Išmesti šią kainą?';

  @override
  String get checkDiscardMessage =>
      'Ji dar neįrašyta. Išmetus ji ir jos nuotrauka bus pašalintos visam laikui.';

  @override
  String get checkFlagNotReady => 'neparuošta';

  @override
  String get checkFlagProductBarcode => 'reikia prekės kodo';

  @override
  String get checkFlagBarcodesDiffer => 'kodai skiriasi';

  @override
  String get checkFlagNoPrice => 'nėra kainos';

  @override
  String get checkFlagNoCurrency => 'nėra valiutos';

  @override
  String get checkFlagNoName => 'nėra pavadinimo';

  @override
  String get checkFlagNoSize => 'nėra dydžio';

  @override
  String get checkFlagPrice => 'patikrinti kainą';

  @override
  String get checkFlagCurrency => 'patikrinti valiutą';

  @override
  String get checkFlagDeposit => 'patikrinti užstatą';

  @override
  String get checkFlagSize => 'patikrinti dydį';

  @override
  String get checkFlagUnit => 'patikrinti vienetą';

  @override
  String get checkFlagName => 'patikrinti pavadinimą';

  @override
  String get checkFlagSaleDate => 'patikrinti akcijos datą';

  @override
  String get checkFlagReview => 'patikrinkite';

  @override
  String get historyTitle => 'Istorija';

  @override
  String get historyFilterToCheck => 'Tikrintinos';

  @override
  String get historyFilterInProgress => 'Vykdomos';

  @override
  String get historyFilterProblems => 'Problemos';

  @override
  String get historyFilterAll => 'Visos';

  @override
  String get historyReadFailed => 'Nepavyko įkelti jūsų kainų.';

  @override
  String get historyDiscardMessage =>
      'Ji dar neišsiųsta. Atmetus ji ir nuotrauka visam laikui pašalinami iš šio telefono.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Šiame telefone nepavyko perskaityti $count išsaugotų kainų.',
      many: 'Šiame telefone nepavyko perskaityti $count išsaugotos kainos.',
      few: 'Šiame telefone nepavyko perskaityti $count išsaugotų kainų.',
      one: 'Šiame telefone nepavyko perskaityti $count išsaugotos kainos.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Tikrintinos ($count)';
  }

  @override
  String get historyYourPrices => 'Jūsų kainos';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemų',
      many: '$count problemos',
      few: '$count problemos',
      one: '$count problema',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vykdomų',
      many: '$count vykdomos',
      few: '$count vykdomos',
      one: '$count vykdoma',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Čia dar nieko nėra.';

  @override
  String get historyLoadMore => 'Rodyti daugiau';

  @override
  String get historyFilterTooltip => 'Filtruoti pagal būseną';

  @override
  String get historyLabelPhoto => 'Etiketės nuotrauka';

  @override
  String get historyRetryNow => 'Kartoti dabar';

  @override
  String get netBadSignIn => 'Prisijungti nepavyko. Bandykite po minutės.';

  @override
  String get netUnexpectedReply => 'Kažkas nepavyko. Bandykite po minutės.';

  @override
  String get netTimeout => 'Tai užtruko per ilgai. Bandykite dar kartą.';

  @override
  String get netUnreachable =>
      'Nepavyko prisijungti. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get netRequestFailed => 'Kažkas nepavyko. Bandykite po minutės.';

  @override
  String get netServerProblem => 'Kažkas nepavyko. Bandykite po minutės.';

  @override
  String get netPhotoMissing => 'Trūksta šios kainos nuotraukos.';

  @override
  String get netUploadFailed => 'Išsiųsti nepavyko.';

  @override
  String get netCatalogFailed => 'Nepavyko atnaujinti prekių sąrašo.';

  @override
  String get netLocationOff => 'Vietos nustatymas išjungtas.';

  @override
  String get netLocationNeeded =>
      'Kad rastume parduotuvę, kurioje esate, reikia leidimo naudoti vietą.';

  @override
  String get netLocationBlocked =>
      'Leidimas naudoti vietą užblokuotas. Suteikite jį programėlės nustatymuose.';

  @override
  String get netLocationApproximate =>
      'Leidžiama tik apytikslė vieta. Programėlės nustatymuose įjunkite tikslią vietą.';

  @override
  String get netLocationNoFix =>
      'Nepavyko nustatyti jūsų vietos. Prieikite prie lango ir bandykite dar kartą.';

  @override
  String get listUnnamedItem => 'Be pavadinimo';

  @override
  String get listLoading => 'Įkeliama';

  @override
  String get listRetry => 'Kartoti';

  @override
  String get listNavAdd => 'Skenuoti';

  @override
  String get listNavProducts => 'Prekės';

  @override
  String get listNavMe => 'Profilis';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Kaip tai veikia';

  @override
  String get infoStepsHeading => 'Kainų skenavimas žingsnis po žingsnio';

  @override
  String infoStep1(String scanTab) {
    return 'Atidarykite skirtuką „$scanTab“ ir pasirinkite parduotuvę, kurioje esate. Visada pasirinkite parduotuvę, kad kainos patektų į tinkamą vietą.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Palieskite „$scanTags“ ir nufotografuokite kainų etiketes. Padarykite tiek nuotraukų, kiek norite, tada palieskite „$done“.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Patikrinkite kainas. Palieskite „$verify“, kad pamatytumėte vieną kainą, arba „$acceptAll“, kai visos kainos aiškiai matomos.';
  }

  @override
  String get infoTagHeading => 'Viena kainos etiketė';

  @override
  String get infoTagBody =>
      'Užpildykite kadrą etikete, kad kaina ir brūkšninis kodas būtų ryškūs. Parduotuvės, rodomos sąraše su brūkšninio kodo simboliu, ant kainos etiketės spausdina prekės brūkšninį kodą (UPC). Tose parduotuvėse etiketėje yra viskas, ko reikia, ir prekės į kadrą įtraukti nereikia. Kitose parduotuvėse įtraukite ir prekę, kad matytųsi jos kodas.';

  @override
  String get infoShelfHeading => 'Kelios kainų etiketės';

  @override
  String get infoShelfBody =>
      'Nufotografuokite visą lentyną iš karto. Kiekviena etiketė tampa atskira kaina. Atsitraukite, kol tilps visos etiketės, ir laikykite telefoną ramiai.';

  @override
  String get infoBarcodeHeading => 'Brūkšninio kodo skenavimas';

  @override
  String get infoBarcodeBody =>
      'Reikalinga tik parduotuvėse be brūkšninio kodo simbolio, kur kainos etiketėje nėra prekės brūkšninio kodo. Nuskenuokite kodą ant pakuotės ir laikykite jį rėmelyje.';

  @override
  String get infoTipsHeading => 'Verta žinoti';

  @override
  String get infoTip1 =>
      'Nuotraukos saugomos jūsų telefone ir išsiunčiamos, kai yra ryšys.';

  @override
  String get infoTip2 => 'Neaiškios kainos paliekamos jums peržiūrėti.';

  @override
  String get utilUnderMinute => 'mažiau nei 1 min.';

  @override
  String utilMinutes(int minutes) {
    return '$minutes min.';
  }

  @override
  String utilHours(int hours) {
    return '$hours val.';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours val. $minutes min.';
  }

  @override
  String get privacyTitle => 'Privatumas ir sąlygos';

  @override
  String get privacyWhoHeading => 'Kas jūs esate';

  @override
  String get privacyWhoBody =>
      'Neprašome jūsų vardo, el. pašto ar telefono numerio ir nėra paskyros, prie kurios reikėtų prisijungti. Programėlė kiekvienam įdiegimui suteikia atsitiktinį ID, kad serveris žinotų, kurie nuskaitymai atsiųsti iš tos pačios programėlės. Įdiegus iš naujo sukuriamas naujas.';

  @override
  String get privacyKeepHeading => 'Ką saugome';

  @override
  String get privacyKeepBody =>
      'Apie kiekvieną nuskaitymą: brūkšninius kodus, kainą ir prekės duomenis, parduotuvę, laiką ir jūsų atsitiktinį ID. Pagal juos serveris taip pat sugrupuoja jūsų nuskaitymus į seansus, todėl jis saugo, kuriose parduotuvėse ir kada buvo nuskaityta su tuo ID. Techniniai žurnalai įrašo ID su kiekviena užklausa. Kai telefonas užsiregistruoja pirmą kartą, serveris įrašo ir jo interneto adresą, kad pastebėtų masines registracijas. Adresas ištrinamas po 30 dienų arba iš karto, kai ištrini savo duomenis.';

  @override
  String get privacyNoAdsHeading => 'Be reklamos ir sekimo';

  @override
  String get privacyNoAdsBody =>
      'Reklamos nėra, ir mes nepridedame jokios savo analitikos ar sekimo. Programėlė niekada neskaito jūsų vietos fone ir nustoja siųsti nuskaitymus, kol jos nesimato ekrane.';

  @override
  String get privacyLocationHeading => 'Vieta';

  @override
  String get privacyLocationBody =>
      'Vieta nuskaitoma tik naudojantis programėle: kai atidarote ekraną „Skenuoti kainas“, pradedate nuskaitymą arba pasirenkate ar pridedate parduotuvę. Ji naudojama parduotuvei, kurioje esate, surasti. Serveris gauna jūsų vietą, kad parodytų netoliese esančias parduotuves, o kai pridedate parduotuvę, ji išsaugoma kaip tos parduotuvės vieta. Nuskaitymai išsaugomi su parduotuve, o ne su jūsų vieta. Telefonas įsimena netoliese esančias parduotuves, vietą, kurioje jų ieškota, ir paskutinę jūsų pasirinktą parduotuvę kartu su tuometine jūsų vieta.';

  @override
  String get privacyPhotosHeading => 'Nuotraukos';

  @override
  String get privacyPhotosBody =>
      'Nuotrauka siunčiama tik tada, kai prekė dar nežinoma arba nepatvirtinote kainos. Serveris pašalina paslėptus duomenis, pavyzdžiui, kur ir kada ji daryta, ir ištrina ją, kai etiketė apdorota. Kas valandą vykstantis valymas ištrina visas senesnes nei valandos nuotraukas. Išsiuntimo laukianti nuotrauka lieka telefone, kol išsiunčiama arba ją atmetate. Kad galėtumėte patikrinti kainą, telefonas taip pat saugo kopiją, kol kaina patikrinta, atmesta ar įrašyta, bet ne ilgiau kaip 7 dienas. Etiketės informacijai nuskaityti serveris gali nusiųsti nuotrauką išorinei DI paslaugai, kuri turi savo saugojimo taisykles. Fotografuokite kainų etiketes ir prekes, o ne žmones.';

  @override
  String get privacyCompaniesHeading => 'Kitos įmonės';

  @override
  String get privacyCompaniesBody =>
      'Brūkšniniai kodai ir tekstas jūsų telefone nuskaitomi naudojant „Google“ ML Kit. „Google“ iš jo renka diagnostikos ir naudojimo duomenis, pavyzdžiui, jūsų telefono modelį ir kaip gerai jis veikė, ir gali juos išsiųsti, kai programėlė uždaryta. Kai pridedate parduotuvę, naudojama jūsų telefono adresų paieška, kurią teikia jo gamintojas arba „Google“. JAV „Walmart“ parduotuvėje telefonas gali atverti prekės puslapį svetainėje walmart.com, kad rastų jos brūkšninį kodą. Tada „Walmart“ mato jūsų telefono interneto adresą, kaip ir naršant jos svetainėje.';

  @override
  String get privacyDeletingHeading => 'Jūsų duomenų ištrynimas';

  @override
  String get privacyDeletingBody =>
      '„Ištrinti mano duomenis“ profilio ekrane pašalina jūsų nuskaitymus, seansus ir atsitiktinį ID iš serverio ir šio telefono. Jūsų pridėtos parduotuvės ir prekių pavadinimai lieka, be jokios informacijos, kas juos pridėjo.';

  @override
  String get privacyContactHeading => 'Kontaktai';

  @override
  String get privacyContactBody =>
      'Klausimai apie šį tekstą ar serveryje saugomus duomenis: cdavis@nullref.io. Negalime surasti jūsų nuskaitymų pagal vardą, nes serveris jūsų vardo nežino. Norėdami juos pašalinti, naudokite „Ištrinti mano duomenis“.';

  @override
  String get privacyTermsHeading => 'Naudojimo sąlygos';

  @override
  String get privacyTermsBody =>
      'Jūsų atsiųstos kainos gali būti rodomos kitiems ir naudojamos kainų statistikoje be jūsų ID. Siųskite tik tai, ką matėte patys, ir laikykitės parduotuvės, kurioje esate, taisyklių. Galime atmesti įrašus arba užblokuoti programėlę, kuri siunčia melagingus ar piktavališkus įrašus. Kainas pateikia pirkėjai, todėl jos gali būti klaidingos ar pasenusios, tad nesiremkite jomis.';

  @override
  String get privacyStoreDataHeading => 'Parduotuvių duomenys';

  @override
  String get privacyStoreDataBody =>
      'Parduotuvių pavadinimai ir vietos apima duomenis iš OpenStreetMap, © OpenStreetMap bendraautoriai, ir iš Overture Maps.';

  @override
  String get meDeleteTitle => 'Ištrinti jūsų duomenis?';

  @override
  String get meDeleteMessage =>
      'Jūsų nuskaitymai, seansai, lygiai ir ID bus pašalinti iš serverio, o šiame telefone laukiantys nuskaitymai bus išmesti. To atšaukti negalima.';

  @override
  String get meDeleteConfirm => 'Ištrinti';

  @override
  String get meDeleted => 'Jūsų duomenys ištrinti.';

  @override
  String get meChangeIdTitle => 'Pakeisti įrenginio ID?';

  @override
  String get meChangeIdMessage =>
      'Tai tas pats, kas sukurti naują paskyrą. Gausite naują ID, o jūsų nuskaitymai, sesijos ir lygiai liks prie seno ID, kurio atgauti negalėsite. Tai galima daryti kartą per dieną.';

  @override
  String get meChangeIdConfirm => 'Pakeisti ID';

  @override
  String get meIdChanged => 'Dabar turite naują įrenginio ID.';

  @override
  String get meIdChangeLimited =>
      'ID galima keisti kartą per dieną. Bandykite vėliau.';

  @override
  String meNothingDeleted(String reason) {
    return 'Niekas neištrinta. $reason';
  }

  @override
  String get meAppBuild => 'Programėlės versija';

  @override
  String get meAppBuildCopied => 'Programėlės versija nukopijuota.';

  @override
  String get meServerBuild => 'Serverio versija';

  @override
  String get meServerBuildUnknown => 'nežinoma';

  @override
  String get meServerBuildCopied => 'Serverio versija nukopijuota.';

  @override
  String get meScansSent => 'Išsiųsta';

  @override
  String get meToCheck => 'Tikrintinos';

  @override
  String get meAccepted => 'Priimta';

  @override
  String get meBeingProcessed => 'Apdorojama';

  @override
  String get meDeleteData => 'Ištrinti mano duomenis';

  @override
  String get meHistory => 'Istorija';

  @override
  String get meAllowUploads => 'Leisti įkelti nuotraukas';

  @override
  String get meAllowUploadsDetail =>
      'Išjungta: galima siųsti tik kamera darytas nuotraukas. Įjungta: galima rinktis ir nuotraukas iš galerijos.';

  @override
  String get meAdvanced => 'Išplėstiniai';

  @override
  String get meSentCaptures => 'Išsiųsti įrašai';

  @override
  String get meDetails => 'Išsamiau';

  @override
  String get meAnonymous => 'Anoniminis dalyvis';

  @override
  String get meNoName => 'Vardas ir el. paštas nesaugomi.';

  @override
  String get meSignedUp => 'Pradžios data';

  @override
  String get meDifferentProducts => 'Skirtingų prekių';

  @override
  String get meDifferentStores => 'Skirtingų parduotuvių';

  @override
  String get meScansPerSession => 'Nuskaitymų per vizitą';

  @override
  String get meTimeScanning => 'Skenavimo laikas';

  @override
  String get meWaiting => 'Laukia šiame telefone';

  @override
  String get meDeviceId => 'Įrenginio ID';

  @override
  String get sessionTitle => 'Nuskaitymo seansai';

  @override
  String get lookTitle => 'Išvaizda';

  @override
  String get lookTheme => 'Tema';

  @override
  String get lookLight => 'Šviesi';

  @override
  String get lookDark => 'Tamsi';

  @override
  String get lookPhone => 'Telefono';

  @override
  String get lookPhoneNote =>
      '„Telefono“ – šviesi ar tamsi, kaip nustatyta telefone.';

  @override
  String get storeSentLater => 'Parduotuvė bus išsiųsta su pirmąja kaina.';

  @override
  String get storeRequired => 'Privaloma';

  @override
  String get storeAddTitle => 'Pridėti parduotuvę';

  @override
  String get storeReadingAddress => 'Nustatomas adresas';

  @override
  String get storeName => 'Parduotuvės pavadinimas';

  @override
  String get storeChain => 'Tinklas (neprivaloma)';

  @override
  String get storeCity => 'Miestas ar miestelis';

  @override
  String get storeState => 'Apskritis ar savivaldybė (neprivaloma)';

  @override
  String get storeRegion => 'Regionas (neprivaloma)';

  @override
  String get storeCountry => 'Šalies kodas';

  @override
  String get storeCountryHelp => 'Dvi raidės, pvz., EE arba US';

  @override
  String get storeCountryError => 'Dvi raidės';

  @override
  String get storeAddButton => 'Pridėti';

  @override
  String get storePositionFailed => 'Nepavyko nustatyti jūsų vietos.';

  @override
  String get storeLoadFailed => 'Nepavyko įkelti parduotuvių.';

  @override
  String storeSeenBefore(String city) {
    return '$city · jau matyta čia';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · pridėta šiame telefone';
  }

  @override
  String get storeWithin => 'Spinduliu';

  @override
  String get storeOpenSettings => 'Nustatymai';

  @override
  String get storeFinding => 'Ieškoma parduotuvių netoliese';

  @override
  String storeNoNameMatch(String distance) {
    return 'Per $distance nėra parduotuvės tokiu pavadinimu.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Per $distance nežinoma nė viena parduotuvė.';
  }

  @override
  String get storeNoneRemembered =>
      'Netoliese nėra parduotuvių iš ankstesnių apsilankymų.';

  @override
  String get productReadFailed => 'Nepavyko įkelti prekių.';

  @override
  String get productScan => 'Skenuoti prekę';

  @override
  String get productUnknown =>
      'Šios prekės dar niekas neįrašė. Nuskaitykite jos kainos etiketę skirtuke „Skenuoti“ ir įveskite pirmą kainą.';

  @override
  String get productLookupFailed =>
      'Nepavyko surasti prekės. Patikrinkite ryšį.';

  @override
  String get productLookingUp => 'Ieškoma...';

  @override
  String get productTitle => 'Prekės';

  @override
  String get productTrends => 'Tendencijos';

  @override
  String get productSearch => 'Prekės pavadinimas arba UPC';

  @override
  String get productNoneFound => 'Prekių nerasta.';

  @override
  String get productLoadMore => 'Rodyti daugiau';

  @override
  String get productListUpdating => 'Atnaujinamas prekių sąrašas telefone...';

  @override
  String get productListMissing => 'Šiame telefone prekių sąrašo dar nėra.';

  @override
  String get productListProgress => 'Atnaujinamas prekių sąrašas';

  @override
  String productListFailed(String error) {
    return 'Nepavyko atnaujinti prekių sąrašo. $error';
  }

  @override
  String get trendReadPricesFailed => 'Nepavyko įkelti kainų.';

  @override
  String get trendReadFailed => 'Nepavyko įkelti kainų tendencijos.';

  @override
  String get trendTitle => 'Kainos';

  @override
  String get trendNoPrices =>
      'Šios prekės kainų dar nėra. Nuskaitykite jos kainos etiketę skirtuke „Skenuoti“ ir įveskite pirmą.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · tipinė kaina';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency už $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Nuo $low iki $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kainų',
      many: '$count kainos',
      few: '$count kainos',
      one: '$count kaina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores parduotuvių',
      many: '$stores parduotuvės',
      few: '$stores parduotuvių',
      one: '$stores parduotuvės',
    );
    return '$_temp0 iš $_temp1, naujausia $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kol kas tik $count kainų, tad vertinkite atsargiai.',
      many: 'Kol kas tik $count kainos, tad vertinkite atsargiai.',
      few: 'Kol kas tik $count kainos, tad vertinkite atsargiai.',
      one: 'Kol kas tik $count kaina, todėl ji gali būti netipinė.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Šios kainos yra $days dienų senumo.',
      many: 'Šios kainos yra $days dienos senumo.',
      few: 'Šios kainos yra $days dienų senumo.',
      one: 'Šios kainos yra $days dienos senumo.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kainų',
      many: '$count kainos',
      few: '$count kainos',
      one: '$count kaina',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Pagal regionus, už $unit';
  }

  @override
  String get trendWholeCountry => 'Visa šalis';

  @override
  String get trendNoPricesHere => 'Čia kainų dar nėra.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Tendencijai reikia dviejų skirtingų mėnesių kainų. Kol kas yra tik $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Kainos už $unit mediana pagal mėnesius, nuo $first iki $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kainų',
      many: '$count kainos',
      few: '$count kainos',
      one: '$count kaina',
    );
    return '$_temp0 · pakuotė $size $unit';
  }

  @override
  String get trendPackSmaller => 'Pakuotė sumažėjo.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: pokytis laike, už $unit';
  }

  @override
  String get trendMineFailed => 'Nepavyko įkelti jūsų kainų.';

  @override
  String get trendNothingToCompare =>
      'Kol kas nėra ką lyginti. Prekė čia atsiras, kai turės dviejų skirtingų mėnesių kainas.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vidurinis (medianinis) $count jūsų nuskaitytų prekių vieneto kainos pokytis',
      many:
          'Vidurinis (medianinis) $count jūsų nuskaitytos prekės vieneto kainos pokytis',
      few:
          'Vidurinis (medianinis) $count jūsų nuskaitytų prekių vieneto kainos pokytis',
      one: '$count jūsų nuskaitytos prekės vieneto kainos pokytis',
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
    return 'Nuo $first iki $latest $currency už $unit';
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
      other: '$count nuskaitymų',
      many: '$count nuskaitymo',
      few: '$count nuskaitymai',
      one: '$count nuskaitymas',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count šiame telefone esančių nuskaitymų dar neįskaičiuota.',
      many: '$count šiame telefone esančio nuskaitymo dar neįskaičiuota.',
      few: '$count šiame telefone esantys nuskaitymai dar neįskaičiuoti.',
      one: '$count šiame telefone esantis nuskaitymas dar neįskaičiuotas.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Nuskaitymo seansų dar nėra.';

  @override
  String get sessionLoadMore => 'Rodyti daugiau';

  @override
  String get sentFilterTooltip => 'Filtruoti pagal būseną';

  @override
  String get sentFilterAll => 'Visi';

  @override
  String get sentLegend => 'Legenda';

  @override
  String get sentNothing => 'Dar nieko neišsiųsta.';

  @override
  String get sentLoadMore => 'Rodyti daugiau';

  @override
  String get scanTitle => 'Nuskaitykite kodą';

  @override
  String get scanBadRead => 'Kodas nuskaitytas neteisingai. Bandykite toliau.';

  @override
  String get scanShopCode =>
      'Tai vidinis parduotuvės kodas, o ne prekės kodas.';

  @override
  String get scanHold => 'Laikykite brūkšninį kodą rėmelyje.';

  @override
  String get scanSkip => 'Praleisti';

  @override
  String get scanNoCamera =>
      'Kamera neprieinama. Suteikite prieigą programėlės nustatymuose.';

  @override
  String get scanTorch => 'Žibintuvėlis';

  @override
  String get awardNoLevel => 'Lygio dar nėra';

  @override
  String get awardProgressLabel => 'Pažanga iki kito lygio';

  @override
  String get awardTop => 'Pasiekėte aukščiausią lygį.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target nuskaitymų',
      many: '$target nuskaitymo',
      few: '$target nuskaitymų',
      one: '$target nuskaitymo',
    );
    return '$scans iš $_temp0. Iki lygio „$level“ liko: $remaining.';
  }

  @override
  String get awardEarned => 'Pelnytas';

  @override
  String get awardNotEarned => 'Dar nepelnytas';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuskaitymų',
      many: '$count nuskaitymo',
      few: '$count nuskaitymai',
      one: '$count nuskaitymas',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Vitrinų žiūrovas';

  @override
  String get awardBargainHunter => 'Nuolaidų medžiotojas';

  @override
  String get awardPriceSleuth => 'Kainų seklys';

  @override
  String get awardMarketWatcher => 'Rinkos stebėtojas';

  @override
  String get awardInflationOracle => 'Infliacijos orakulas';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count savaičių iš eilės',
      many: '$count savaitės iš eilės',
      few: '$count savaitės iš eilės',
      one: '$count savaitė iš eilės',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Pažanga iki savaitės tikslo';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Savaitės tikslas pasiektas: $count nuskaitymų.',
      many: 'Savaitės tikslas pasiektas: $count nuskaitymo.',
      few: 'Savaitės tikslas pasiektas: $count nuskaitymai.',
      one: 'Savaitės tikslas pasiektas: $count nuskaitymas.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal nuskaitymų',
      many: '$goal nuskaitymo',
      few: '$goal nuskaitymų',
      one: '$goal nuskaitymo',
    );
    return '$done iš $_temp0 šią savaitę.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Derinimo versija, serveris: $server';
  }

  @override
  String get meServerLocal => 'Vietinis';

  @override
  String get meServerProduction => 'Gamybinis';

  @override
  String get meServerAddressInvalid =>
      'Serverio adresas šioje versijoje netinkamas.';

  @override
  String get meServerAddressInsecure =>
      'Šiai versijai reikia saugaus (https) serverio adreso.';

  @override
  String get serverPhotoPurged =>
      'Nuotrauka pašalinta anksčiau, nei buvo nuskaityta. Įveskite duomenis ir siųskite iš naujo.';

  @override
  String get serverGaveUp =>
      'Šios kainos nepavyko perskaityti. Pataisykite ir siųskite dar kartą.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Etiketėje esantis kodas priklauso kitai prekei.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Šiame tinkle etiketės kodas jau priskirtas kitai prekei.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Šioje parduotuvėje etiketės kodas jau priskirtas kitai prekei.';

  @override
  String get serverNoBarcode =>
      'Joks brūkšninis kodas nebuvo nuskaitytas nei skeneriu, nei iš nuotraukos.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Kodas etiketėje ($tag) ir ant prekės ($product) skiriasi. Kuris teisingas?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code nėra tinkamas brūkšninis kodas.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code nėra prekės brūkšninis kodas. Nuskaitykite esantį ant prekės.';
  }

  @override
  String get serverNoPrice => 'Kaina neįvesta ir nenuskaityta iš etiketės.';

  @override
  String get serverPriceNotPositive => 'Kaina turi būti didesnė už 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Įvesta kaina $typed skiriasi nuo kainos etiketėje, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Valiuta neįvesta ir nenuskaityta iš etiketės.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency nėra žinomas valiutos kodas.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Valiuta yra $currency, bet šios parduotuvės kainos nurodomos $local.';
  }

  @override
  String get serverNeedsName => 'Naujai prekei reikia pavadinimo.';

  @override
  String get serverNeedsSize => 'Naujai prekei reikia dydžio.';

  @override
  String get serverSizeNotPositive => 'Dydis turi būti didesnis už 0.';

  @override
  String get serverNeedsUnit => 'Naujai prekei reikia matavimo vieneto.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'už kilogramą',
      'litre': 'už litrą',
      'piece': 'už vienetą',
      'other': 'už matavimo vienetą',
    });
    return 'Tai labai skiriasi nuo įprastos kainos – maždaug $median $currency $_temp0. Patikrinkite ir, jei teisinga, siųskite iš naujo.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'už kilogramą',
      'litre': 'už litrą',
      'piece': 'už vienetą',
      'other': 'už matavimo vienetą',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kilogramais',
      'litre': 'litrais',
      'piece': 'vienetais',
      'other': 'kitais vienetais',
    });
    return 'Etiketėje vieneto kaina nurodyta $_temp0, o dydis matuojamas $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'už kilogramą',
      'litre': 'už litrą',
      'piece': 'už vienetą',
      'other': 'už matavimo vienetą',
    });
    return 'Kainą padalijus iš dydžio gaunama $actual $_temp0, o etiketėje nurodyta $printed.';
  }

  @override
  String get meLanguage => 'Kalba';

  @override
  String get camWhere => 'Kur esate?';

  @override
  String get camStripStore => 'Parduotuvė';

  @override
  String get camStripPhoto => 'Nuotrauka';

  @override
  String get camStripCheck => 'Patikra';

  @override
  String get meAutoVerify => 'Automatinis patvirtinimas';

  @override
  String get meAutoVerifyDetail =>
      'Išjungta: kiekvieną kainą patikrinate prieš išsaugant. Įjungta: aiškiai perskaitytos kainos išsaugomos neklausiant; neaiškios vis tiek laukia jūsų.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Išsaugota $count kainų',
      few: 'Išsaugotos $count kainos',
      one: 'Išsaugota $count kaina',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Būtinas atnaujinimas';

  @override
  String get updateBody =>
      'Ši programėlės versija per sena naujausioms kainoms. Atnaujinkite ją.';

  @override
  String get updateButton => 'Atnaujinti';

  @override
  String get updateCheckAgain => 'Tikrinti dar kartą';

  @override
  String get updateOffer => 'Yra naujesnė programėlės versija.';

  @override
  String get updateLater => 'Vėliau';

  @override
  String get meSimulateOldApp => 'Rodyti atnaujinimo ekraną';

  @override
  String get trendsFailed => 'Nepavyko įkelti tendencijų.';

  @override
  String get trendsIndexTitle => 'Kiek pabrango?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Lyginta mėnesių: $months';
  }

  @override
  String get trendsYear => '12 mėn.';

  @override
  String get trendsEverything => 'Viskas';

  @override
  String get trendsAllProducts => 'Visos prekės';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Pirmas mėnuo yra 100. Palieskite liniją, kad pamatytumėte mėnesį.';

  @override
  String get trendsMoversTitle => 'Didžiausi pokyčiai per metus';

  @override
  String get trendsRose => 'Labiausiai brangsta';

  @override
  String get trendsFell => 'Labiausiai pinga';

  @override
  String get trendsNoFallers => 'Nė viena kaina nesumažėjo.';

  @override
  String get trendsShrinkTitle => 'Mažesnės pakuotės';

  @override
  String trendsShrinkCount(int count) {
    return 'Šiemet sumažėjusių prekių: $count';
  }

  @override
  String get trendsShrinkNone => 'Mažesnių pakuočių nerasta.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Lentynos kaina $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change už $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Parduotuvių: $count';
  }

  @override
  String get trendsShowAll => 'Rodyti viską';

  @override
  String get trendsChainsTitle => 'Kurie tinklai pigesni?';

  @override
  String get trendsChainsHint =>
      'Lyginant su įprasta tų pačių prekių kaina, paskutiniai 6 mėn.';

  @override
  String trendsCheaper(String size) {
    return '$size pigiau';
  }

  @override
  String trendsDearer(String size) {
    return '$size brangiau';
  }

  @override
  String get trendsTypical => 'Įprasta';

  @override
  String get trendsSalesTitle => 'Kaip dažnai būna nuolaidos?';

  @override
  String get trendsNotEnough =>
      'Šiai diagramai dar trūksta kainų. Pridėkite daugiau.';

  @override
  String get trendsMine => 'Mano nuskaitymai';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Kainų: $prices · Prekių: $products · Parduotuvių: $stores';
  }

  @override
  String get catDairy => 'Pieno produktai';

  @override
  String get catBakery => 'Duonos gaminiai';

  @override
  String get catMeat => 'Mėsa ir žuvis';

  @override
  String get catPantry => 'Bakalėja';

  @override
  String get catFrozen => 'Šaldyti';

  @override
  String get catDrinks => 'Gėrimai';

  @override
  String get catSnacks => 'Užkandžiai';

  @override
  String get catHousehold => 'Namų ūkis';

  @override
  String get catPersonal => 'Asmens higiena';

  @override
  String get catBaby => 'Kūdikiams ir augintiniams';

  @override
  String get catOther => 'Kita';

  @override
  String get meDistanceUnits => 'Atstumo vienetai';

  @override
  String get meKilometres => 'Kilometrai';

  @override
  String get meMiles => 'Mylios';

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
    return 'Viskas atlikta. $saved.';
  }

  @override
  String get checkBackToScan => 'Grįžti į skenavimą';

  @override
  String get goalTitle => 'Mūsų tikslas';

  @override
  String get goalOpenHeading =>
      'Atviras įrašas apie tai, kiek daiktai kainuoja iš tikrųjų';

  @override
  String get goalOpenBody =>
      '„Price Scout“ skirta bendromis jėgomis kaupti tikras lentynų kainas, kurias renka tokie žmonės kaip jūs, po vieną etiketę. Ji nepriklauso nuo jokios vyriausybės ar įmonės.';

  @override
  String get goalIndependentBody =>
      'Oficialius infliacijos skaičius skelbia vyriausybės ir didelės organizacijos, jie gali vėluoti, būti suvidurkinti ar sunkiai patikrinami. Manome, kad kiekvienas turėtų matyti, kas iš tikrųjų vyksta su kainomis.';

  @override
  String get goalHowHeading => 'Kaip tai veikia';

  @override
  String get goalHowBody =>
      'Kiekviena nuskaityta kaina prideda po mažą dalelę į bendrą vaizdą. Ilgainiui šios dalelės parodo, kaip keičiasi tos pačios prekės kaina nuo parduotuvės iki parduotuvės ir nuo mėnesio iki mėnesio.';

  @override
  String get goalAheadHeading => 'Kur einame';

  @override
  String get goalAheadWorld => 'Rinkti kainas iš viso pasaulio.';

  @override
  String get goalAheadCompare =>
      'Lyginti tos pačios įmonės prekes skirtinguose regionuose ir šalyse.';

  @override
  String get goalAheadMonitor =>
      'Stebėti infliaciją ir susitraukimo infliaciją laikui bėgant įrankiais, kuriais galėtų naudotis kiekvienas.';

  @override
  String get goalClosing =>
      'Norime apie jus rinkti kuo mažiau duomenų. Skiltyje apie privatumą matyti, ką tiksliai saugome.';

  @override
  String get storeTagBarcode => 'Kainų etiketėse yra prekės brūkšninis kodas';

  @override
  String get detailTitle => 'Prekės informacija';

  @override
  String get detailBrand => 'Prekės ženklas';

  @override
  String get detailBarcode => 'Brūkšninis kodas';

  @override
  String get detailShopCode => 'Parduotuvės kodas';

  @override
  String get detailGrade => 'Klasė';

  @override
  String get detailLowest => 'Mažiausia';

  @override
  String get detailHighest => 'Didžiausia';

  @override
  String get detailLatest => 'Naujausia kaina';

  @override
  String get detailStores => 'Parduotuvės';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Apie $price $currency už $size';
  }

  @override
  String get detailRegularOnly =>
      'Įprastos kainos per pastarąsias 180 dienų. Akcijų ir kortelės kainos neskaičiuojamos.';

  @override
  String detailSince(String change, String month) {
    return '$change nuo: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Peržiūrėtos jūsų paskutinės įrašytos kainos: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Vieneto kaina etiketėje: $price';
  }

  @override
  String get storeWhichOne => 'Kurioje parduotuvėje esate?';

  @override
  String get storeNoneOfThese => 'Nė viena iš šių';

  @override
  String get offlineBanner =>
      'Nėra ryšio. Nuskaitymai išsaugomi ir išsiunčiami vėliau.';

  @override
  String offlineWaiting(int count) {
    return 'Laukia išsiuntimo: $count';
  }

  @override
  String get meDebugging => 'Derinimas';

  @override
  String get meDebuggingDetail =>
      'Papildomi įrankiai programėlės problemoms tirti.';

  @override
  String get fixSavePhoto => 'Išsaugoti nuotrauką telefone';

  @override
  String get fixPhotoSaved =>
      'Nuotrauka išsaugota aplanke Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Nuotraukos išsaugoti nepavyko.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency už $size';
  }

  @override
  String get messagesTitle => 'Žinutės';

  @override
  String get messagesIntro =>
      'Parašykite mums apie problemą ar idėją. Mūsų atsakymai rodomi čia. Programėlė ieško atsakymų paleidžiant ir kartą per valandą, kol ji atidaryta.';

  @override
  String get messagesEmpty => 'Žinučių dar nėra.';

  @override
  String get messagesHint => 'Jūsų žinutė';

  @override
  String get messagesSend => 'Siųsti';

  @override
  String get messagesYou => 'Jūs';

  @override
  String get messagesNew => 'Nauja';

  @override
  String get messagesLimited =>
      'Šiandien išsiuntėte daug žinučių. Palaukite atsakymo.';

  @override
  String get messagesSendFailed =>
      'Žinutė neišsiųsta. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get privacyMessagesHeading => 'Žinutės mums';

  @override
  String get privacyMessagesBody =>
      'Jei rašote mums iš profilio ekrano, saugome jūsų žinutę ir mūsų atsakymą kartu su jūsų atsitiktiniu ID, kad galėtume jums atsakyti. Žinutėje nenurodykite savo vardo, kontaktinių duomenų ar nieko privataus. Jas gali skaityti tik mes; kitiems žmonėms jos niekada nerodomos. Saugome jas, kol ištrinate savo duomenis.';
}
