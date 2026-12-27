// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get commonCancel => 'Peruuta';

  @override
  String get commonDiscard => 'Hylkää';

  @override
  String get commonKeep => 'Säilytä';

  @override
  String get commonDone => 'Valmis';

  @override
  String get commonTryAgain => 'Yritä uudelleen';

  @override
  String get commonVerify => 'Vahvista';

  @override
  String get commonEdit => 'Muokkaa';

  @override
  String get commonChange => 'Vaihda';

  @override
  String get commonGotIt => 'Selvä';

  @override
  String get commonTakePhoto => 'Skannaa hinta';

  @override
  String get fixNoTagNumber => 'Hintalapusta ei luettu viivakoodin numeroa.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Lapun numero $code ei ole kokonainen viivakoodi, joten sitä ei käytetä.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Lapun numero $code on kaupan oma, ei tuotteen viivakoodi.';
  }

  @override
  String get fixCouldNotDiscard => 'Hylkääminen ei onnistunut.';

  @override
  String get fixCouldNotRead => 'Tätä hintaa ei voitu ladata.';

  @override
  String get fixScanTitle => 'Skannaa tuotteen viivakoodi';

  @override
  String fixUseShelfCode(String code) {
    return 'Sama kuin lapussa: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Lapun ja tuotteen viivakoodit ovat erilaiset. Kumpi on oikea?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Lappu: $tag\nTuote: $product';
  }

  @override
  String get fixUseTagCode => 'Käytä lapun koodia';

  @override
  String get fixUseProductCode => 'Käytä tuotteen koodia';

  @override
  String get fixDecodedFromPhoto => 'Luettu kuvasta';

  @override
  String get fixReadFromDigits => 'Luettu painetuista numeroista';

  @override
  String get fixFromTag => 'Hintalapusta';

  @override
  String get fixCopiedFromShelf => 'Kopioitu hintalapusta';

  @override
  String get fixScannedFromProduct => 'Skannattu tuotteesta';

  @override
  String get fixScanToVerify =>
      'Vahvista hinta skannaamalla tuotteen viivakoodi.';

  @override
  String get fixAlreadySent => 'Tämä hinta on jo lähetetty.';

  @override
  String get fixCouldNotSave => 'Tallennus ei onnistunut.';

  @override
  String get fixTitleVerify => 'Vahvista hinta';

  @override
  String get fixTitleEditBarcodes => 'Muokkaa viivakoodeja';

  @override
  String fixNextOf(int total, int position) {
    return 'Seuraava: $position/$total';
  }

  @override
  String get fixSaveChanges => 'Tallenna';

  @override
  String get fixPhotoLabel => 'Kuva hintalapusta';

  @override
  String get fixPhotoError => 'Kuvaa ei voi näyttää.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kenttää tarkistettavana',
      one: '1 kenttä tarkistettavana',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Tätä hintaa ei voi enää muuttaa.';

  @override
  String fixPhotoTaken(String time) {
    return 'Kuva otettu $time';
  }

  @override
  String get fixShelfCodeLabel => 'Lapun viivakoodi';

  @override
  String get fixProductBarcodeLabel => 'Tuotteen viivakoodi';

  @override
  String get fixBarcodesMatch => 'Lapun ja pakkauksen viivakoodit täsmäävät';

  @override
  String get fixNoProductCode =>
      'Tuotteen viivakoodia ei luettu. Skannaa tuotteessa oleva koodi.';

  @override
  String get fixScanProductButton => 'Skannaa tuote';

  @override
  String get fixCardLabelPhoto => 'Kuva lapusta';

  @override
  String get chipWaiting => 'Odottaa lähetystä';

  @override
  String get chipUploading => 'Lähetetään';

  @override
  String get chipUploadRefused => 'Lähetys hylätty';

  @override
  String get modelStatusUnknown => 'Tuntematon';

  @override
  String get modelStatusPending => 'Käsitellään';

  @override
  String get modelStatusAccepted => 'Hyväksytty';

  @override
  String get modelStatusNeedsReview => 'Tietoja puuttuu';

  @override
  String get modelStatusRejected => 'Hylätty';

  @override
  String get modelStatusAwaitingVerification => 'Valmis vahvistettavaksi';

  @override
  String get modelPriceTypeUnknown => 'Tuntematon';

  @override
  String get modelPriceTypeRegular => 'Normaali';

  @override
  String get modelPriceTypePromotion => 'Tarjous';

  @override
  String get modelPriceTypeLoyalty => 'Kanta-asiakaskortti';

  @override
  String tagSale(String now, String regular) {
    return 'Tarjous: $now (normaalisti $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Päiväys lapussa: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Tarjous: $count kpl yhteensä $total ($each/kpl). Yksittäin ostettuna hinta voi olla korkeampi.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Hinta voimassa $date asti.';
  }

  @override
  String tagSays(String badge) {
    return 'Lapussa lukee: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Ehkä tämä viivakoodi: $code';
  }

  @override
  String get tagUseThisCode => 'Käytä tätä viivakoodia';

  @override
  String get tagDiffers => 'Tämä viivakoodi eroaa lapun numerosta.';

  @override
  String tagProbably(String name) {
    return 'Todennäköisesti: $name';
  }

  @override
  String get tagUseThis => 'Käytä tätä';

  @override
  String get entryMarkConfident => 'Luettu kuvasta';

  @override
  String get entryMarkCheck => 'Tarkista';

  @override
  String get entryMarkNotRead => 'Ei luettu';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Tarkista. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Ei luettu. $note';
  }

  @override
  String get entryAddDeposit => 'Lisää pantti';

  @override
  String get entryDeposit => 'Pantti';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Kassalla: $total $currency';
  }

  @override
  String get entryPrice => 'Hinta';

  @override
  String get entryCurrency => 'Valuutta';

  @override
  String get entryUnitPrice => 'Lapun yksikköhinta (valinnainen)';

  @override
  String get entryProductName => 'Tuotteen nimi';

  @override
  String get entryRequired => 'Pakollinen';

  @override
  String get entryEnglishName => 'Englanninkielinen nimi';

  @override
  String get entryEnglishNameOptional => 'Englanninkielinen nimi (valinnainen)';

  @override
  String get entryBrand => 'Merkki (valinnainen)';

  @override
  String get entrySize => 'Koko';

  @override
  String get entryUnit => 'Yksikkö';

  @override
  String get entryBadBarcode =>
      'Virheellinen viivakoodi. Tarkista numerot tai tyhjennä kenttä.';

  @override
  String get entryShopCode =>
      'Tämä on kaupan oma koodi, ei tuotteen viivakoodi. Skannaa tuotteessa oleva koodi.';

  @override
  String get entryUnknownCurrency => 'Tuntematon koodi';

  @override
  String get entryEnterPrice => 'Anna hinta';

  @override
  String entryNoDecimals(String currency) {
    return 'Valuutassa $currency ei ole desimaaleja. Kirjoita vain numeroita.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Anna hinta, jossa on enintään $decimals desimaalia',
      one: 'Anna hinta, jossa on enintään 1 desimaali',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Kirjoita pantti kuten lapussa';

  @override
  String get entryEnterSize => 'Anna koko';

  @override
  String get entryDigitsOnly => 'Kirjoita vain numeroita, ilman tuhaterottimia';

  @override
  String get entryPickUnit => 'Valitse yksikkö';

  @override
  String get entryUnitPriceAsPrinted => 'Kirjoita yksikköhinta kuten lapussa';

  @override
  String get camStepStore => 'Valitse kauppa';

  @override
  String get camStepPhotograph => 'Skannaa hintalaput';

  @override
  String get camStepCheck => 'Tarkista hinnat';

  @override
  String get camChooseFromGallery => 'Valitse galleriasta';

  @override
  String get camCheckLink => 'Tarkista →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jäi lähettämättä',
      one: '$count jäi lähettämättä',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Gallerian avaaminen ei onnistunut.';

  @override
  String get camNotAPicture => 'Tiedostoa ei voitu lukea kuvana.';

  @override
  String get camCameraUnavailable =>
      'Kameraa ei voitu käyttää. Tarkista sen käyttöoikeus asetuksista.';

  @override
  String get camPhotoFailed => 'Kuvan ottaminen ei onnistunut.';

  @override
  String get camSaveFailed =>
      'Tallennus puhelimeen ei onnistunut. Tarkista vapaa tila.';

  @override
  String get camAlreadySent => 'Se on jo lähetetty.';

  @override
  String get camHintPoint => 'Suuntaa hintalappuihin ja napauta Skannaa hinta.';

  @override
  String get camHintShelf => 'Yksi lappu tai koko hylly, kumpikin käy.';

  @override
  String get camHintDone => 'Napauta lopuksi Valmis ja tarkista sitten hinnat.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuvaa',
      one: '1 kuva',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galleria';

  @override
  String get camUndoLast => 'Kumoa viimeisin';

  @override
  String get checkTitle => 'Tarkista hinnat';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hintaa tarkistettavana',
      one: '1 hinta tarkistettavana',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vielä lähetyksessä.',
      one: '$count vielä lähetyksessä.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Vahvistus ei onnistunut, päivitä vetämällä alas ja yritä uudelleen:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Vahvistus ei onnistunut:\n$names';
  }

  @override
  String get checkNoPrice => 'Ei hintaa';

  @override
  String get checkNeedsBarcode => 'Tuotteen viivakoodi puuttuu';

  @override
  String get checkBarcodesDiffer => 'Viivakoodit eroavat';

  @override
  String get checkNeedsLook => 'Vaatii tarkistuksen';

  @override
  String checkProcessingHeading(int count) {
    return 'Ei vielä valmiina ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Kuva otettu klo $time';
  }

  @override
  String get checkPhotoSending =>
      'Lähetetään. Voit tarkistaa hinnan myöhemmin.';

  @override
  String get checkPhotoProcessing =>
      'Käsitellään. Voit tarkistaa hinnan myöhemmin.';

  @override
  String get checkNothing =>
      'Ei vielä tarkistettavaa. Kuvat luetaan lähettämisen jälkeen; päivitä vetämällä alas.';

  @override
  String checkNeedHeading(int count) {
    return 'Vaatii tarkistuksen ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Hintaristiriita ($count)';
  }

  @override
  String get checkNeedsDiscrepancy => 'Ei vastaa hyllynreunuksen yksikköhintaa';

  @override
  String get checkDismissAll => 'Hylkää kaikki';

  @override
  String checkDismissTitle(int count) {
    return 'Hylkää kaikki ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Mitään näistä ei ole tallennettu. Hylkääminen poistaa nämä hinnat ja niiden kuvat pysyvästi.';

  @override
  String checkDismissFailed(String names) {
    return 'Hylkääminen epäonnistui:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Valmiit ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Katso $count';
  }

  @override
  String get checkAcceptAll => 'Hyväksy kaikki';

  @override
  String checkAcceptAllCount(int count) {
    return 'Hyväksy kaikki ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Jokainen pitää ensin tarkistaa: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Hyväksytty $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pitää tarkistaa',
      one: '$count pitää tarkistaa',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epäonnistui',
      one: '$count epäonnistui',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hyväksytäänkö $count hintaa?',
      one: 'Hyväksytäänkö 1 hinta?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jää luetteloon: $why.',
      one: '$count jää luetteloon: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Hyväksy $count';
  }

  @override
  String get checkDiscardTitle => 'Hylätäänkö hinta?';

  @override
  String get checkDiscardMessage =>
      'Sitä ei ole tallennettu. Hylkääminen poistaa sen ja sen kuvan pysyvästi.';

  @override
  String get checkFlagNotReady => 'ei valmis';

  @override
  String get checkFlagProductBarcode => 'tuotteen viivakoodi puuttuu';

  @override
  String get checkFlagBarcodesDiffer => 'viivakoodit eroavat';

  @override
  String get checkFlagNoPrice => 'ei hintaa';

  @override
  String get checkFlagNoCurrency => 'ei valuuttaa';

  @override
  String get checkFlagNoName => 'ei nimeä';

  @override
  String get checkFlagNoSize => 'ei kokoa';

  @override
  String get checkFlagPrice => 'tarkista hinta';

  @override
  String get checkFlagCurrency => 'tarkista valuutta';

  @override
  String get checkFlagDeposit => 'tarkista pantti';

  @override
  String get checkFlagSize => 'tarkista koko';

  @override
  String get checkFlagUnit => 'tarkista yksikkö';

  @override
  String get checkFlagName => 'tarkista nimi';

  @override
  String get checkFlagSaleDate => 'tarkista tarjouspäivä';

  @override
  String get checkFlagReview => 'tarkista';

  @override
  String get historyTitle => 'Historia';

  @override
  String get historyFilterToCheck => 'Tarkistettavat';

  @override
  String get historyFilterInProgress => 'Kesken';

  @override
  String get historyFilterProblems => 'Ongelmat';

  @override
  String get historyFilterAll => 'Kaikki';

  @override
  String get historyReadFailed => 'Hintojesi lukeminen ei onnistunut.';

  @override
  String get historyDiscardMessage =>
      'Sitä ei ole vielä lähetetty. Hylkääminen poistaa sen ja kuvan tästä puhelimesta pysyvästi.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tähän puhelimeen tallennettua hintaa ei voitu lukea.',
      one: '$count tähän puhelimeen tallennettua hintaa ei voitu lukea.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Tarkistettavat ($count)';
  }

  @override
  String get historyYourPrices => 'Sinun hintasi';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelmaa',
      one: '1 ongelma',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kesken',
      one: '$count kesken',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Täällä ei ole vielä mitään.';

  @override
  String get historyLoadMore => 'Lataa lisää';

  @override
  String get historyFilterTooltip => 'Suodata tilan mukaan';

  @override
  String get historyLabelPhoto => 'Kuva lapusta';

  @override
  String get historyRetryNow => 'Yritä nyt';

  @override
  String get netBadSignIn =>
      'Kirjautuminen ei onnistunut. Yritä hetken päästä uudelleen.';

  @override
  String get netUnexpectedReply =>
      'Jokin meni vikaan. Yritä hetken päästä uudelleen.';

  @override
  String get netTimeout => 'Tämä kesti liian kauan. Yritä uudelleen.';

  @override
  String get netUnreachable =>
      'Yhteyttä ei saatu. Tarkista kenttä ja yritä uudelleen.';

  @override
  String get netRequestFailed =>
      'Jokin meni vikaan. Yritä hetken päästä uudelleen.';

  @override
  String get netServerProblem =>
      'Jokin meni vikaan. Yritä hetken päästä uudelleen.';

  @override
  String get netPhotoMissing => 'Tämän hinnan kuva puuttuu.';

  @override
  String get netUploadFailed => 'Lähetys epäonnistui.';

  @override
  String get netCatalogFailed => 'Tuoteluettelon päivitys ei onnistunut.';

  @override
  String get netLocationOff => 'Sijainti on pois päältä.';

  @override
  String get netLocationNeeded =>
      'Sijaintilupa tarvitaan, jotta kauppa, jossa olet, löytyy.';

  @override
  String get netLocationBlocked =>
      'Sijaintilupa on estetty. Salli se sovelluksen asetuksissa.';

  @override
  String get netLocationApproximate =>
      'Vain likimääräinen sijainti on sallittu. Ota tarkka sijainti käyttöön sovelluksen asetuksissa.';

  @override
  String get netLocationNoFix =>
      'Sijaintiasi ei saatu. Siirry lähelle ikkunaa ja yritä uudelleen.';

  @override
  String get listUnnamedItem => 'Nimetön tuote';

  @override
  String get listLoading => 'Ladataan';

  @override
  String get listRetry => 'Yritä uudelleen';

  @override
  String get listNavAdd => 'Skannaa';

  @override
  String get listNavProducts => 'Tuotteet';

  @override
  String get listNavMe => 'Profiili';

  @override
  String get listNavInfo => 'Ohje';

  @override
  String get infoTitle => 'Näin se toimii';

  @override
  String get infoStepsHeading => 'Hintojen skannaus vaihe vaiheelta';

  @override
  String infoStep1(String scanTab) {
    return 'Avaa ”$scanTab”-välilehti ja valitse kauppa, jossa olet. Valitse aina kauppa, jotta hinnat tallentuvat oikealle kaupalle.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Napauta ”$scanTags” ja kuvaa hintalaput. Ota niin monta kuvaa kuin haluat ja napauta sitten ”$done”.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Tarkista hinnat. Napauta ”$verify” katsoaksesi yhtä hintaa tai ”$acceptAll”, kun kaikki hinnat näkyvät selvästi.';
  }

  @override
  String get infoTagHeading => 'Yksi hintalappu';

  @override
  String get infoTagBody =>
      'Täytä kuva lapulla, jotta hinta ja viivakoodi ovat tarkkoja. Kaupat, jotka näkyvät kauppaluettelossa viivakoodisymbolilla, painavat tuotteen viivakoodin (UPC) hintalappuun. Niissä lappu yksin riittää, eikä tuotetta tarvitse ottaa mukaan. Muissa kaupoissa ota tuote mukaan, jotta sen viivakoodi näkyy.';

  @override
  String get infoShelfHeading => 'Useita hintalappuja';

  @override
  String get infoShelfBody =>
      'Kuvaa koko hylly kerralla. Jokaisesta lapusta tulee oma hintansa. Astu taaksepäin, kunnes kaikki laput mahtuvat, ja pidä puhelin vakaana.';

  @override
  String get infoBarcodeHeading => 'Viivakoodin skannaus';

  @override
  String get infoBarcodeBody =>
      'Tarvitaan vain kaupoissa, joilla ei ole viivakoodisymbolia ja joiden hintalapussa ei ole tuotteen viivakoodia. Skannaa pakkauksen viivakoodi ja pidä se kehyksen sisällä.';

  @override
  String get infoTipsHeading => 'Hyvä tietää';

  @override
  String get infoTip1 =>
      'Kuvat säilyvät puhelimessasi ja lähetetään, kun yhteys on käytettävissä.';

  @override
  String get infoTip2 => 'Epäselvät hinnat jätetään sinun tarkistettavaksesi.';

  @override
  String get utilUnderMinute => 'alle 1 min';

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
  String get privacyTitle => 'Tietosuoja ja ehdot';

  @override
  String get privacyWhoHeading => 'Kuka olet';

  @override
  String get privacyWhoBody =>
      'Emme kysy nimeäsi, sähköpostiosoitettasi tai puhelinnumeroasi, eikä sovelluksessa ole tiliä, johon kirjauduttaisiin. Sovellus antaa jokaiselle asennukselle satunnaisen tunnisteen, jotta palvelin tietää, mitkä skannaukset tulivat samasta sovelluksesta. Uudelleenasennus luo uuden tunnisteen.';

  @override
  String get privacyKeepHeading => 'Mitä säilytämme';

  @override
  String get privacyKeepBody =>
      'Jokaisesta skannauksesta: viivakoodit, hinta ja tuotetiedot, kauppa, aika ja satunnainen tunnisteesi. Näistä palvelin myös ryhmittelee skannauksesi istunnoiksi, joten sillä on tieto siitä, missä kaupoissa kyseinen tunniste on skannannut ja milloin. Teknisiin lokeihin tallentuu tunniste jokaisen pyynnön yhteydessä. Kun puhelin rekisteröityy ensimmäisen kerran, palvelin tallentaa myös sen internet-osoitteen massarekisteröitymisten havaitsemiseksi. Osoite poistetaan 30 päivän kuluttua tai heti, kun poistat tietosi.';

  @override
  String get privacyNoAdsHeading => 'Ei mainoksia, ei seurantaa';

  @override
  String get privacyNoAdsBody =>
      'Mainontaa ei ole, emmekä lisää omaa analytiikkaa tai seurantaa. Sovellus ei koskaan lue sijaintiasi taustalla, ja se lakkaa lähettämästä skannauksia, kun se ei ole näkyvissä.';

  @override
  String get privacyLocationHeading => 'Sijainti';

  @override
  String get privacyLocationBody =>
      'Sijainti luetaan vain, kun käytät sovellusta: kun avaat Skannaa hintoja -näkymän, aloitat skannauksen tai valitset tai lisäät kaupan. Sitä käytetään sen kaupan löytämiseen, jossa olet. Palvelin saa sijaintisi voidakseen luetella lähellä olevat kaupat, ja kun lisäät kaupan, sijainti tallennetaan kyseisen kaupan sijainniksi. Skannaukset tallennetaan kaupan, ei sinun sijaintisi, kanssa. Puhelin muistaa lähellä olevat kaupat, paikan, josta niitä hait, sekä viimeksi valitsemasi kaupan ja silloisen sijaintisi.';

  @override
  String get privacyPhotosHeading => 'Kuvat';

  @override
  String get privacyPhotosBody =>
      'Kuva lähetetään vain, jos tuotetta ei vielä tunneta tai et ole vahvistanut hintaa. Palvelin poistaa siitä piilotiedot, kuten kuvauspaikan ja -ajan, ja poistaa kuvan, kun hintalappu on käsitelty. Tunneittain tehtävä siivous poistaa yli tunnin vanhat kuvat. Lähettämistä odottava kuva pysyy puhelimessa, kunnes se on lähetetty tai hylkäät sen. Jotta voit verrata hintaa siihen, puhelin säilyttää myös kopion, kunnes hinta on vahvistettu, hylätty tai kirjattu, enintään 7 päivää. Hintalapun tietojen lukemiseksi palvelin voi lähettää kuvan ulkoiselle tekoälypalvelulle, jolla on omat säilytyssääntönsä. Kuvaa hintalappuja ja tuotteita, älä ihmisiä.';

  @override
  String get privacyCompaniesHeading => 'Muut yritykset';

  @override
  String get privacyCompaniesBody =>
      'Viivakoodit ja teksti luetaan puhelimessasi Googlen ML Kitillä. Google kerää siitä diagnostiikka- ja käyttötietoja, kuten puhelimesi mallin ja sen, kuinka hyvin se toimi, ja saattaa lähettää ne, kun sovellus on suljettu. Kun lisäät kaupan, käytetään puhelimesi omaa osoitehakua, jota ylläpitää puhelimen valmistaja tai Google. Yhdysvalloissa Walmart-myymälässä puhelimesi voi avata tuotteen sivun osoitteessa walmart.com löytääkseen sen viivakoodin. Walmart näkee tällöin puhelimesi internetosoitteen, kuten selatessasi sivustoa.';

  @override
  String get privacyDeletingHeading => 'Tietojesi poistaminen';

  @override
  String get privacyDeletingBody =>
      'Profiilinäkymän ”Poista tietoni” poistaa skannauksesi, istuntosi ja satunnaisen tunnisteesi palvelimelta ja tästä puhelimesta. Lisäämäsi kaupat ja tuotenimet säilyvät ilman mitään tietoa siitä, kuka ne lisäsi.';

  @override
  String get privacyContactHeading => 'Yhteystiedot';

  @override
  String get privacyContactBody =>
      'Kysymykset tästä tekstistä tai palvelimella säilytettävistä tiedoista: cdavis@nullref.io. Emme voi etsiä skannauksiasi nimen perusteella, koska palvelin ei tiedä nimeäsi. Poista ne toiminnolla ”Poista tietoni”.';

  @override
  String get privacyTermsHeading => 'Käyttöehdot';

  @override
  String get privacyTermsBody =>
      'Lähettämiäsi hintoja voidaan näyttää muille ja käyttää hintatilastoissa ilman tunnistettasi. Lähetä vain se, minkä olet itse nähnyt, ja noudata sen kaupan sääntöjä, jossa olet. Voimme hylätä merkintöjä tai estää sovelluksen, joka lähettää vääriä tai väärinkäyttäviä merkintöjä. Hinnat tulevat ostajilta ja voivat olla virheellisiä tai vanhentuneita, joten älä luota niihin.';

  @override
  String get privacyStoreDataHeading => 'Kauppatiedot';

  @override
  String get privacyStoreDataBody =>
      'Kauppojen nimet ja sijainnit sisältävät tietoja OpenStreetMapista, © OpenStreetMapin tekijät, sekä Overture Mapsista.';

  @override
  String get meDeleteTitle => 'Poistetaanko tietosi?';

  @override
  String get meDeleteMessage =>
      'Skannauksesi, istuntosi, tasosi ja tunnisteesi poistetaan palvelimelta, ja tässä puhelimessa odottavat skannaukset hylätään. Tätä ei voi perua.';

  @override
  String get meDeleteConfirm => 'Poista';

  @override
  String get meDeleted => 'Tietosi on poistettu.';

  @override
  String get meChangeIdTitle => 'Vaihdetaanko laitteen tunnus?';

  @override
  String get meChangeIdMessage =>
      'Tämä vastaa uuden tilin luomista. Saat uuden tunnuksen, ja skannauksesi, istuntosi ja tasosi jäävät vanhalle tunnukselle, jota et voi saada takaisin. Tämän voi tehdä kerran päivässä.';

  @override
  String get meChangeIdConfirm => 'Vaihda tunnus';

  @override
  String get meIdChanged => 'Sinulla on nyt uusi laitetunnus.';

  @override
  String get meIdChangeLimited =>
      'Tunnuksen voi vaihtaa kerran päivässä. Yritä myöhemmin uudelleen.';

  @override
  String meNothingDeleted(String reason) {
    return 'Mitään ei poistettu. $reason';
  }

  @override
  String get meAppBuild => 'Sovelluksen versio';

  @override
  String get meAppBuildCopied => 'Sovelluksen versio kopioitu.';

  @override
  String get meServerBuild => 'Palvelimen versio';

  @override
  String get meServerBuildUnknown => 'ei tiedossa';

  @override
  String get meServerBuildCopied => 'Palvelimen versio kopioitu.';

  @override
  String get meScansSent => 'Lähetetyt';

  @override
  String get meToCheck => 'Tarkistettavat';

  @override
  String get meAccepted => 'Hyväksytyt';

  @override
  String get meBeingProcessed => 'Käsittelyssä';

  @override
  String get meDeleteData => 'Poista tietoni';

  @override
  String get meHistory => 'Historia';

  @override
  String get meAllowUploads => 'Salli kuvien lähetys';

  @override
  String get meAllowUploadsDetail =>
      'Pois: vain kameralla otetut kuvat voi lähettää. Päällä: voit valita kuvia myös galleriasta.';

  @override
  String get meAdvanced => 'Lisäasetukset';

  @override
  String get meSentCaptures => 'Lähetetyt kuvaukset';

  @override
  String get meDetails => 'Tiedot';

  @override
  String get meAnonymous => 'Nimetön osallistuja';

  @override
  String get meNoName => 'Nimeä tai sähköpostia ei tallenneta.';

  @override
  String get meSignedUp => 'Aloitettu';

  @override
  String get meDifferentProducts => 'Eri tuotteita';

  @override
  String get meDifferentStores => 'Eri kauppoja';

  @override
  String get meScansPerSession => 'Skannauksia per käynti';

  @override
  String get meTimeScanning => 'Skannausaika';

  @override
  String get meWaiting => 'Odottaa puhelimessa';

  @override
  String get meDeviceId => 'Laitteen tunniste';

  @override
  String get sessionTitle => 'Skannausistunnot';

  @override
  String get lookTitle => 'Ulkoasu';

  @override
  String get lookTheme => 'Teema';

  @override
  String get lookLight => 'Vaalea';

  @override
  String get lookDark => 'Tumma';

  @override
  String get lookPhone => 'Puhelin';

  @override
  String get lookPhoneNote =>
      '”Puhelin” noudattaa puhelimen vaaleaa tai tummaa asetusta.';

  @override
  String get storeSentLater => 'Kauppa lähetetään ensimmäisen hintasi mukana.';

  @override
  String get storeRequired => 'Pakollinen';

  @override
  String get storeAddTitle => 'Lisää kauppa';

  @override
  String get storeReadingAddress => 'Haetaan osoitetta';

  @override
  String get storeName => 'Kaupan nimi';

  @override
  String get storeChain => 'Ketju (valinnainen)';

  @override
  String get storeCity => 'Paikkakunta';

  @override
  String get storeState => 'Maakunta (valinnainen)';

  @override
  String get storeRegion => 'Alue (valinnainen)';

  @override
  String get storeCountry => 'Maakoodi';

  @override
  String get storeCountryHelp => 'Kaksi kirjainta, esim. EE tai US';

  @override
  String get storeCountryError => 'Kaksi kirjainta';

  @override
  String get storeAddButton => 'Lisää kauppa';

  @override
  String get storePositionFailed => 'Sijaintiasi ei saatu.';

  @override
  String get storeLoadFailed => 'Kauppojen lataus ei onnistunut.';

  @override
  String storeSeenBefore(String city) {
    return '$city · nähty täällä aiemmin';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · lisätty tällä puhelimella';
  }

  @override
  String get storeWithin => 'Säde';

  @override
  String get storeOpenSettings => 'Avaa asetukset';

  @override
  String get storeFinding => 'Etsitään lähikauppoja';

  @override
  String storeNoNameMatch(String distance) {
    return 'Sen nimistä kauppaa ei ole $distance:n säteellä.';
  }

  @override
  String storeNoneKnown(String distance) {
    return '$distance:n säteellä ei tunneta yhtään kauppaa.';
  }

  @override
  String get storeNoneRemembered =>
      'Aiemmilta käynneiltä ei ole kauppaa tässä lähellä.';

  @override
  String get productReadFailed => 'Tuotteiden lukeminen ei onnistunut.';

  @override
  String get productScan => 'Skannaa tuote';

  @override
  String get productUnknown =>
      'Kukaan ei ole vielä kirjannut tätä tuotetta. Lisää ensimmäinen hinta skannaamalla sen hintalappu Skannaa-välilehdellä.';

  @override
  String get productLookupFailed =>
      'Tuotteen haku ei onnistunut. Tarkista yhteys.';

  @override
  String get productLookingUp => 'Haetaan...';

  @override
  String get productTitle => 'Tuotteet';

  @override
  String get productTrends => 'Trendit';

  @override
  String get productSearch => 'Tuotteen nimi tai UPC';

  @override
  String get productNoneFound => 'Tuotteita ei löytynyt.';

  @override
  String get productLoadMore => 'Lataa lisää';

  @override
  String get productListUpdating => 'Päivitetään puhelimen tuoteluetteloa...';

  @override
  String get productListMissing =>
      'Tuoteluettelo ei ole vielä tässä puhelimessa.';

  @override
  String get productListProgress => 'Päivitetään tuoteluetteloa';

  @override
  String productListFailed(String error) {
    return 'Tuoteluettelon päivitys ei onnistunut. $error';
  }

  @override
  String get trendReadPricesFailed => 'Hintojen lukeminen ei onnistunut.';

  @override
  String get trendReadFailed => 'Hintatrendin lukeminen ei onnistunut.';

  @override
  String get trendTitle => 'Hinnat';

  @override
  String get trendNoPrices =>
      'Tälle tuotteelle ei ole vielä hintoja. Lisää ensimmäinen skannaamalla sen hintalappu Skannaa-välilehdellä.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · tyypillinen hinta';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency / $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Vaihteluväli $low–$high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hintaa',
      one: '1 hinta',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores kaupasta',
      one: '1 kaupasta',
    );
    return '$_temp0 $_temp1, uusin $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toistaiseksi vain $count hintaa, joten suhtaudu varauksella.',
      one: 'Toistaiseksi vain yksi hinta, joten se ei ehkä ole tyypillinen.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nämä hinnat ovat $days päivää vanhoja.',
      one: 'Nämä hinnat ovat 1 päivän vanhoja.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hintaa',
      one: '1 hinta',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Alueittain, per $unit';
  }

  @override
  String get trendWholeCountry => 'Koko maa';

  @override
  String get trendNoPricesHere => 'Täällä ei ole vielä hintoja.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Trendiin tarvitaan hintoja kahdelta eri kuukaudelta. Toistaiseksi on vain yksi: $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Mediaanihinta per $unit kuukausittain, $first – $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hintaa',
      one: '1 hinta',
    );
    return '$_temp0 · pakkaus $size $unit';
  }

  @override
  String get trendPackSmaller => 'Pakkaus pieneni.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: kehitys, per $unit';
  }

  @override
  String get trendMineFailed => 'Hintojesi lukeminen ei onnistunut.';

  @override
  String get trendNothingToCompare =>
      'Ei vielä verrattavaa. Tuote näkyy täällä, kun sillä on hintoja kahdelta eri kuukaudelta.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Keskimmäinen yksikköhinnan muutos $count skannaamassasi tuotteessa',
      one: 'Skannaamasi 1 tuotteen yksikköhinnan muutos',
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
      other: '$count skannausta',
      one: '1 skannaus',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puhelimessa olevaa skannausta ei ole vielä laskettu.',
      one: '$count puhelimessa olevaa skannausta ei ole vielä laskettu.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Ei vielä skannausistuntoja.';

  @override
  String get sessionLoadMore => 'Lataa lisää';

  @override
  String get sentFilterTooltip => 'Suodata tilan mukaan';

  @override
  String get sentFilterAll => 'Kaikki';

  @override
  String get sentLegend => 'Selite';

  @override
  String get sentNothing => 'Mitään ei ole vielä lähetetty.';

  @override
  String get sentLoadMore => 'Lataa lisää';

  @override
  String get scanTitle => 'Skannaa viivakoodi';

  @override
  String get scanBadRead => 'Viivakoodia ei luettu oikein. Yritä edelleen.';

  @override
  String get scanShopCode => 'Tuo on kaupan oma koodi, ei tuotteen viivakoodi.';

  @override
  String get scanHold => 'Pidä viivakoodi kehyksen sisällä.';

  @override
  String get scanSkip => 'Ohita';

  @override
  String get scanNoCamera =>
      'Kamera ei ole käytettävissä. Salli kameran käyttö sovelluksen asetuksissa.';

  @override
  String get scanTorch => 'Taskulamppu';

  @override
  String get awardNoLevel => 'Ei vielä tasoa';

  @override
  String get awardProgressLabel => 'Edistyminen seuraavalle tasolle';

  @override
  String get awardTop => 'Olet saavuttanut ylimmän tason.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skannausta',
      one: '1 skannaus',
    );
    return '$scans/$_temp0. Vielä $remaining, niin saavutat tason $level.';
  }

  @override
  String get awardEarned => 'Ansaittu';

  @override
  String get awardNotEarned => 'Ei vielä ansaittu';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skannausta',
      one: '1 skannaus',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Ikkunaostelija';

  @override
  String get awardBargainHunter => 'Tarjoushaukka';

  @override
  String get awardPriceSleuth => 'Hintaetsivä';

  @override
  String get awardMarketWatcher => 'Markkinavahti';

  @override
  String get awardInflationOracle => 'Inflaatio-oraakkeli';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viikon putki',
      one: '1 viikon putki',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Edistyminen viikkotavoitteeseen';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Viikkotavoite saavutettu: $count skannausta.',
      one: 'Viikkotavoite saavutettu: 1 skannaus.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skannausta',
      one: '1 skannaus',
    );
    return '$done/$_temp0 tällä viikolla.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Testiversio, palvelin: $server';
  }

  @override
  String get meServerLocal => 'Paikallinen';

  @override
  String get meServerProduction => 'Tuotanto';

  @override
  String get meServerAddressInvalid =>
      'Tämän version palvelinosoite ei kelpaa.';

  @override
  String get meServerAddressInsecure =>
      'Tämä versio vaatii suojatun (https) palvelinosoitteen.';

  @override
  String get serverPhotoPurged =>
      'Kuva poistettiin ennen kuin se ehdittiin lukea. Anna tiedot ja lähetä uudelleen.';

  @override
  String get serverGaveUp =>
      'Hintaa ei voitu lukea. Korjaa se ja lähetä uudelleen.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Lapun viivakoodi kuuluu toiselle tuotteelle.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Tässä ketjussa lapun viivakoodi on jo toisella tuotteella.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Tässä kaupassa lapun viivakoodi on jo toisella tuotteella.';

  @override
  String get serverNoBarcode => 'Viivakoodia ei skannattu eikä luettu kuvasta.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Lapun ($tag) ja tuotteen ($product) viivakoodit ovat erilaiset. Kumpi on oikea?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code ei ole kelvollinen viivakoodi.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code ei ole tuotteen viivakoodi. Skannaa tuotteessa oleva.';
  }

  @override
  String get serverNoPrice => 'Hintaa ei annettu eikä luettu lapusta.';

  @override
  String get serverPriceNotPositive => 'Hinnan täytyy olla suurempi kuin 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Kirjoitettu hinta $typed eroaa lapun hinnasta $label.';
  }

  @override
  String get serverNoCurrency => 'Valuuttaa ei annettu eikä luettu lapusta.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency ei ole tunnettu valuuttakoodi.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Valuutta on $currency, mutta tämän kaupan hinnat ovat valuutassa $local.';
  }

  @override
  String get serverNeedsName => 'Uusi tuote tarvitsee nimen.';

  @override
  String get serverNeedsSize => 'Uusi tuote tarvitsee koon.';

  @override
  String get serverSizeNotPositive => 'Koon täytyy olla suurempi kuin 0.';

  @override
  String get serverNeedsUnit => 'Uusi tuote tarvitsee yksikön.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kilolta',
      'litre': 'litralta',
      'piece': 'kappaleelta',
      'other': 'yksiköltä',
    });
    return 'Tämä poikkeaa paljon tavallisesta hinnasta, joka on noin $median $currency $_temp0. Tarkista se ja lähetä uudelleen, jos se on oikein.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'kiloa kohti',
      'litre': 'litraa kohti',
      'piece': 'kappaletta kohti',
      'other': 'yksikköä kohti',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kiloina',
      'litre': 'litroina',
      'piece': 'kappaleina',
      'other': 'muina yksikköinä',
    });
    return 'Lapun yksikköhinta on ilmoitettu $_temp0, mutta koko on mitattu $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kiloa kohti',
      'litre': 'litraa kohti',
      'piece': 'kappaletta kohti',
      'other': 'yksikköä kohti',
    });
    return 'Hinta jaettuna koolla on $actual $_temp0, mutta lapussa lukee $printed.';
  }

  @override
  String get meLanguage => 'Kieli';

  @override
  String get camWhere => 'Missä olet?';

  @override
  String get camStripStore => 'Kauppa';

  @override
  String get camStripPhoto => 'Kuva';

  @override
  String get camStripCheck => 'Tarkista';

  @override
  String get meAutoVerify => 'Automaattinen vahvistus';

  @override
  String get meAutoVerifyDetail =>
      'Pois: tarkistat jokaisen hinnan ennen tallennusta. Päällä: selvästi luetut hinnat tallennetaan kysymättä; epäselvät odottavat edelleen sinua.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hintaa tallennettu',
      one: '$count hinta tallennettu',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Päivitys vaaditaan';

  @override
  String get updateBody =>
      'Tämä sovellusversio on liian vanha uusimpien hintojen kanssa. Päivitä sovellus.';

  @override
  String get updateButton => 'Päivitä';

  @override
  String get updateCheckAgain => 'Tarkista uudelleen';

  @override
  String get updateOffer => 'Sovelluksesta on uudempi versio.';

  @override
  String get updateLater => 'Myöhemmin';

  @override
  String get meSimulateOldApp => 'Näytä päivitysnäyttö';

  @override
  String get trendsFailed => 'Trendien lataaminen epäonnistui.';

  @override
  String get trendsIndexTitle => 'Paljonko hinnat ovat nousseet?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Vertailtuja kuukausia: $months';
  }

  @override
  String get trendsYear => '12 kk';

  @override
  String get trendsEverything => 'Kaikki';

  @override
  String get trendsAllProducts => 'Kaikki tuotteet';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Ensimmäinen kuukausi on 100. Kosketa viivaa nähdäksesi kuukauden.';

  @override
  String get trendsMoversTitle => 'Vuoden suurimmat muutokset';

  @override
  String get trendsRose => 'Eniten kallistuneet';

  @override
  String get trendsFell => 'Eniten halventuneet';

  @override
  String get trendsNoFallers => 'Yksikään hinta ei ole laskenut.';

  @override
  String get trendsShrinkTitle => 'Pienentyneet pakkaukset';

  @override
  String trendsShrinkCount(int count) {
    return 'Tänä vuonna pienentyneet tuotteet: $count';
  }

  @override
  String get trendsShrinkNone => 'Pienentyneitä pakkauksia ei löytynyt.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Hyllyhinta $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change / $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Kauppoja: $count';
  }

  @override
  String get trendsShowAll => 'Näytä kaikki';

  @override
  String get trendsChainsTitle => 'Mitkä ketjut ovat halvimpia?';

  @override
  String get trendsChainsHint =>
      'Verrattuna samojen tuotteiden tavalliseen hintaan, viimeiset 6 kk.';

  @override
  String trendsCheaper(String size) {
    return '$size halvempi';
  }

  @override
  String trendsDearer(String size) {
    return '$size kalliimpi';
  }

  @override
  String get trendsTypical => 'Tavallinen';

  @override
  String get trendsSalesTitle => 'Kuinka usein on tarjouksessa?';

  @override
  String get trendsNotEnough =>
      'Hintoja ei ole vielä tarpeeksi. Auta lisäämällä hintoja.';

  @override
  String get trendsMine => 'Omat skannaukset';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Hintoja: $prices · Tuotteita: $products · Kauppoja: $stores';
  }

  @override
  String get catDairy => 'Maitotuotteet';

  @override
  String get catBakery => 'Leipomo';

  @override
  String get catMeat => 'Liha ja kala';

  @override
  String get catPantry => 'Kuivatuotteet';

  @override
  String get catFrozen => 'Pakasteet';

  @override
  String get catDrinks => 'Juomat';

  @override
  String get catSnacks => 'Välipalat';

  @override
  String get catHousehold => 'Kotitalous';

  @override
  String get catPersonal => 'Hygienia';

  @override
  String get catBaby => 'Vauvat ja lemmikit';

  @override
  String get catOther => 'Muut';

  @override
  String get meDistanceUnits => 'Etäisyysyksikkö';

  @override
  String get meKilometres => 'Kilometrit';

  @override
  String get meMiles => 'Mailit';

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
    return 'Kaikki valmista. $saved.';
  }

  @override
  String get checkBackToScan => 'Takaisin skannaukseen';

  @override
  String get goalTitle => 'Tavoitteemme';

  @override
  String get goalOpenHeading =>
      'Avoin tieto siitä, mitä asiat todella maksavat';

  @override
  String get goalOpenBody =>
      'Price Scoutin tarkoitus on koota yhdessä tietokanta todellisista hyllyhinnoista, joita kerää kaltaisesi ihmiset, yksi hintalappu kerrallaan. Se on riippumaton kaikista hallituksista ja yrityksistä.';

  @override
  String get goalIndependentBody =>
      'Viralliset inflaatioluvut tulevat hallituksilta ja suurilta järjestöiltä, ja ne voivat olla hitaita, keskiarvoistettuja tai vaikeasti tarkistettavia. Mielestämme jokaisen pitäisi voida nähdä, mitä hinnoille todella tapahtuu.';

  @override
  String get goalHowHeading => 'Näin se toimii';

  @override
  String get goalHowBody =>
      'Jokainen skannaamasi hinta lisää pienen palan yhteiseen kuvaan. Ajan myötä palat näyttävät, miten saman tuotteen hinta muuttuu kaupasta toiseen ja kuukaudesta toiseen.';

  @override
  String get goalAheadHeading => 'Mihin olemme menossa';

  @override
  String get goalAheadWorld => 'Kerätä hintoja kaikkialta maailmasta.';

  @override
  String get goalAheadCompare =>
      'Vertailla saman yrityksen tuotteita eri alueilla ja maissa.';

  @override
  String get goalAheadMonitor =>
      'Seurata inflaatiota ja kutistusinflaatiota ajan mittaan työkaluilla, joita kuka tahansa voi käyttää.';

  @override
  String get goalClosing =>
      'Haluamme kerätä sinusta mahdollisimman vähän tietoa. Tietosuojasta näet tarkalleen, mitä säilytämme.';

  @override
  String get storeTagBarcode => 'Hintalapuissa on tuotteen viivakoodi';

  @override
  String get detailTitle => 'Tuotteen tiedot';

  @override
  String get detailBrand => 'Merkki';

  @override
  String get detailBarcode => 'Viivakoodi';

  @override
  String get detailShopCode => 'Kaupan koodi';

  @override
  String get detailGrade => 'Luokka';

  @override
  String get detailLowest => 'Alin';

  @override
  String get detailHighest => 'Ylin';

  @override
  String get detailLatest => 'Uusin hinta';

  @override
  String get detailStores => 'Kaupat';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Noin $price $currency / $size';
  }

  @override
  String get detailRegularOnly =>
      'Normaalihinnat viimeisten 180 päivän ajalta. Tarjous- ja korttihintoja ei lasketa.';

  @override
  String detailSince(String change, String month) {
    return '$change alkaen: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Viimeisimmät tallennetut hintasi käytiin läpi: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Yksikköhinta hintalapussa: $price';
  }

  @override
  String get storeWhichOne => 'Missä kaupassa olet?';

  @override
  String get storeNoneOfThese => 'Ei mikään näistä';

  @override
  String get offlineBanner =>
      'Ei yhteyttä. Skannaukset tallennetaan ja lähetetään myöhemmin.';

  @override
  String offlineWaiting(int count) {
    return 'Odottaa lähetystä: $count';
  }

  @override
  String get meDebugging => 'Virheenkorjaus';

  @override
  String get meDebuggingDetail =>
      'Lisätyökaluja sovelluksen ongelmien selvittämiseen.';

  @override
  String get fixSavePhoto => 'Tallenna kuva puhelimeen';

  @override
  String get fixPhotoSaved =>
      'Kuva tallennettiin kansioon Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Kuvaa ei voitu tallentaa.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency / $size';
  }

  @override
  String get messagesTitle => 'Viestit';

  @override
  String get messagesIntro =>
      'Kirjoita meille ongelmasta tai ideasta. Vastauksemme näkyvät tässä. Sovellus hakee vastauksia käynnistyessään ja kerran tunnissa, kun se on auki.';

  @override
  String get messagesEmpty => 'Ei vielä viestejä.';

  @override
  String get messagesHint => 'Viestisi';

  @override
  String get messagesSend => 'Lähetä';

  @override
  String get messagesYou => 'Sinä';

  @override
  String get messagesNew => 'Uusi';

  @override
  String get messagesLimited =>
      'Olet lähettänyt tänään paljon viestejä. Odota vastausta.';

  @override
  String get messagesSendFailed =>
      'Viestiä ei lähetetty. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get privacyMessagesHeading => 'Viestit meille';

  @override
  String get privacyMessagesBody =>
      'Jos kirjoitat meille Profiili-näytöltä, tallennamme viestisi ja vastauksemme satunnaisen tunnuksesi kanssa, jotta voimme vastata sinulle. Älä kirjoita viestiin nimeäsi, yhteystietojasi tai mitään yksityistä. Vain me voimme lukea ne; niitä ei koskaan näytetä muille. Säilytämme ne, kunnes poistat tietosi.';
}
