// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get commonCancel => 'Tühista';

  @override
  String get commonDiscard => 'Loobu';

  @override
  String get commonKeep => 'Jäta alles';

  @override
  String get commonDone => 'Valmis';

  @override
  String get commonTryAgain => 'Proovi uuesti';

  @override
  String get commonVerify => 'Kinnita';

  @override
  String get commonEdit => 'Muuda';

  @override
  String get commonChange => 'Vaheta';

  @override
  String get commonGotIt => 'Selge';

  @override
  String get commonTakePhoto => 'Skanni hind';

  @override
  String get fixNoTagNumber => 'Hinnasildilt ei loetud triipkoodi numbrit.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Sildil olev number $code ei ole täielik triipkood, seega seda ei kasutata.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Sildil olev number $code on poe oma number, mitte toote triipkood.';
  }

  @override
  String get fixCouldNotDiscard => 'Loobumine ei õnnestunud.';

  @override
  String get fixCouldNotRead => 'Seda hinda ei saanud laadida.';

  @override
  String get fixScanTitle => 'Skanni toote triipkood';

  @override
  String fixUseShelfCode(String code) {
    return 'Sama mis sildil: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Sildi ja toote triipkoodid on erinevad. Kumb on õige?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Silt: $tag\nToode: $product';
  }

  @override
  String get fixUseTagCode => 'Kasuta sildi koodi';

  @override
  String get fixUseProductCode => 'Kasuta toote koodi';

  @override
  String get fixDecodedFromPhoto => 'Loetud fotolt';

  @override
  String get fixReadFromDigits => 'Loetud trükitud numbritelt';

  @override
  String get fixFromTag => 'Hinnasildilt';

  @override
  String get fixCopiedFromShelf => 'Kopeeritud hinnasildilt';

  @override
  String get fixScannedFromProduct => 'Skannitud tootelt';

  @override
  String get fixScanToVerify => 'Hinna kinnitamiseks skanni toote triipkood.';

  @override
  String get fixAlreadySent => 'See hind on juba saadetud.';

  @override
  String get fixCouldNotSave => 'Salvestamine ei õnnestunud.';

  @override
  String get fixTitleVerify => 'Kinnita hind';

  @override
  String get fixTitleEditBarcodes => 'Muuda triipkoode';

  @override
  String fixNextOf(int total, int position) {
    return 'Järgmine: $position/$total';
  }

  @override
  String get fixSaveChanges => 'Salvesta';

  @override
  String get fixPhotoLabel => 'Hinnasildi foto';

  @override
  String get fixPhotoError => 'Fotot ei saa näidata.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count välja kontrollida',
      one: '1 väli kontrollida',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Seda hinda ei saa enam muuta.';

  @override
  String fixPhotoTaken(String time) {
    return 'Pildistatud $time';
  }

  @override
  String get fixShelfCodeLabel => 'Triipkood sildil';

  @override
  String get fixProductBarcodeLabel => 'Triipkood tootel';

  @override
  String get fixBarcodesMatch => 'Sildi ja pakendi triipkoodid ühtivad';

  @override
  String get fixNoProductCode =>
      'Toote triipkoodi ei loetud. Skanni tootel olev kood.';

  @override
  String get fixScanProductButton => 'Skanni toote kood';

  @override
  String get fixCardLabelPhoto => 'Sildi foto';

  @override
  String get chipWaiting => 'Ootab saatmist';

  @override
  String get chipUploading => 'Saatmisel';

  @override
  String get chipUploadRefused => 'Saatmine tagasi lükatud';

  @override
  String get modelStatusUnknown => 'Teadmata';

  @override
  String get modelStatusPending => 'Töötlemisel';

  @override
  String get modelStatusAccepted => 'Kinnitatud';

  @override
  String get modelStatusNeedsReview => 'Andmed puudu';

  @override
  String get modelStatusRejected => 'Tagasi lükatud';

  @override
  String get modelStatusAwaitingVerification => 'Valmis kinnitamiseks';

  @override
  String get modelPriceTypeUnknown => 'Teadmata';

  @override
  String get modelPriceTypeRegular => 'Tavahind';

  @override
  String get modelPriceTypePromotion => 'Kampaania';

  @override
  String get modelPriceTypeLoyalty => 'Kliendikaardiga';

  @override
  String tagSale(String now, String regular) {
    return 'Soodushind: $now (tavahind $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Kuupäev sildil: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Pakkumine: $count tk hinnaga $total ($each/tk). Ühekaupa ostes võib hind olla kõrgem.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Hind kehtib kuni $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Sildil on kirjas: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Võib-olla see triipkood: $code';
  }

  @override
  String get tagUseThisCode => 'Kasuta seda triipkoodi';

  @override
  String get tagDiffers => 'See triipkood erineb sildil olevast numbrist.';

  @override
  String tagProbably(String name) {
    return 'Tõenäoliselt: $name';
  }

  @override
  String get tagUseThis => 'Kasuta seda';

  @override
  String get entryMarkConfident => 'Loetud fotolt';

  @override
  String get entryMarkCheck => 'Kontrolli';

  @override
  String get entryMarkNotRead => 'Ei loetud';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Kontrolli. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Ei loetud. $note';
  }

  @override
  String get entryAddDeposit => 'Lisa pant';

  @override
  String get entryDeposit => 'Pant';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Kassas: $total $currency';
  }

  @override
  String get entryPrice => 'Hind';

  @override
  String get entryCurrency => 'Valuuta';

  @override
  String get entryUnitPrice => 'Ühikuhind sildil (valikuline)';

  @override
  String get entryProductName => 'Toote nimi';

  @override
  String get entryRequired => 'Kohustuslik';

  @override
  String get entryEnglishName => 'Ingliskeelne nimi';

  @override
  String get entryEnglishNameOptional => 'Ingliskeelne nimi (valikuline)';

  @override
  String get entryBrand => 'Bränd (valikuline)';

  @override
  String get entrySize => 'Suurus';

  @override
  String get entryUnit => 'Ühik';

  @override
  String get entryBadBarcode =>
      'Vigane triipkood. Kontrolli numbreid või tühjenda väli.';

  @override
  String get entryShopCode =>
      'See on poe oma kood, mitte toote triipkood. Skanni tootel olev kood.';

  @override
  String get entryUnknownCurrency => 'Tundmatu kood';

  @override
  String get entryEnterPrice => 'Sisesta hind';

  @override
  String entryNoDecimals(String currency) {
    return 'Valuutal $currency pole komakohti. Sisesta ainult numbrid.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Sisesta hind kuni $decimals komakohaga',
      one: 'Sisesta hind kuni 1 komakohaga',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Sisesta pant nagu sildil';

  @override
  String get entryEnterSize => 'Sisesta suurus';

  @override
  String get entryDigitsOnly =>
      'Sisesta ainult numbrid, ilma tuhandete eraldajateta';

  @override
  String get entryPickUnit => 'Vali ühik';

  @override
  String get entryUnitPriceAsPrinted => 'Sisesta ühikuhind nagu sildil';

  @override
  String get camStepStore => 'Vali oma pood';

  @override
  String get camStepPhotograph => 'Skanni hinnasildid';

  @override
  String get camStepCheck => 'Kontrolli hinnad';

  @override
  String get camChooseFromGallery => 'Vali galeriist';

  @override
  String get camCheckLink => 'Kontrolli →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jäi saatmata',
      one: '$count jäi saatmata',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Galeriid ei õnnestunud avada.';

  @override
  String get camNotAPicture => 'Seda faili ei õnnestunud pildina lugeda.';

  @override
  String get camCameraUnavailable =>
      'Kaamerat ei saanud kasutada. Kontrolli seadetes selle luba.';

  @override
  String get camPhotoFailed => 'Pildistamine ei õnnestunud.';

  @override
  String get camSaveFailed =>
      'Telefoni salvestamine ei õnnestunud. Kontrolli vaba ruumi.';

  @override
  String get camAlreadySent => 'See on juba saadetud.';

  @override
  String get camHintPoint =>
      'Suuna kaamera hinnasiltidele ja puuduta Skanni hind.';

  @override
  String get camHintShelf => 'Üks silt või terve riiul, toimib mõlemat moodi.';

  @override
  String get camHintDone =>
      'Lõpetades puuduta Valmis ja siis kontrolli hinnad.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotot',
      one: '1 foto',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerii';

  @override
  String get camUndoLast => 'Võta tagasi';

  @override
  String get checkTitle => 'Kontrolli hindu';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hinda kontrollida',
      one: '1 hind kontrollida',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count on veel saatmisel.',
      one: '$count on veel saatmisel.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Kinnitamine ei õnnestunud, tõmba alla ja proovi uuesti:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Kinnitamine ei õnnestunud:\n$names';
  }

  @override
  String get checkNoPrice => 'Hind puudub';

  @override
  String get checkNeedsBarcode => 'Vaja toote triipkoodi';

  @override
  String get checkBarcodesDiffer => 'Triipkoodid erinevad';

  @override
  String get checkNeedsLook => 'Vajab ülevaatamist';

  @override
  String checkProcessingHeading(int count) {
    return 'Pole veel valmis ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Foto tehtud kell $time';
  }

  @override
  String get checkPhotoSending => 'Saatmisel. Hinda saad kontrollida hiljem.';

  @override
  String get checkPhotoProcessing =>
      'Töötlemisel. Hinda saad kontrollida hiljem.';

  @override
  String get checkNothing =>
      'Veel pole midagi kontrollida. Fotod loetakse pärast saatmist; tõmba uuesti vaatamiseks alla.';

  @override
  String checkNeedHeading(int count) {
    return 'Vajavad ülevaatamist ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Hinna lahknevus ($count)';
  }

  @override
  String get checkNeedsDiscrepancy => 'Ei vasta sildi ühikuhinnale';

  @override
  String get checkDismissAll => 'Loobu kõigist';

  @override
  String checkDismissTitle(int count) {
    return 'Loobu kõigist ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Midagi sellest pole salvestatud. Loobumisel kustutatakse need hinnad ja fotod jäädavalt.';

  @override
  String checkDismissFailed(String names) {
    return 'Loobumine ebaõnnestus:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Valmis ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Vaata üle ($count)';
  }

  @override
  String get checkAcceptAll => 'Kinnita kõik';

  @override
  String checkAcceptAllCount(int count) {
    return 'Kinnita kõik ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Kõik vajavad enne ülevaatamist: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Kinnitatud: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vajavad ülevaatamist',
      one: '$count vajab ülevaatamist',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ebaõnnestus',
      one: '$count ebaõnnestus',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas kinnitada $count hinda?',
      one: 'Kas kinnitada 1 hind?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jäävad loendisse: $why.',
      one: '$count jääb loendisse: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Kinnita $count';
  }

  @override
  String get checkDiscardTitle => 'Kas loobuda sellest hinnast?';

  @override
  String get checkDiscardMessage =>
      'Seda pole veel kirja pandud. Loobumine eemaldab selle ja selle foto jäädavalt.';

  @override
  String get checkFlagNotReady => 'pole valmis';

  @override
  String get checkFlagProductBarcode => 'vaja toote triipkoodi';

  @override
  String get checkFlagBarcodesDiffer => 'triipkoodid erinevad';

  @override
  String get checkFlagNoPrice => 'hind puudub';

  @override
  String get checkFlagNoCurrency => 'valuuta puudub';

  @override
  String get checkFlagNoName => 'nimi puudub';

  @override
  String get checkFlagNoSize => 'suurus puudub';

  @override
  String get checkFlagPrice => 'kontrolli hinda';

  @override
  String get checkFlagCurrency => 'kontrolli valuutat';

  @override
  String get checkFlagDeposit => 'kontrolli panti';

  @override
  String get checkFlagSize => 'kontrolli suurust';

  @override
  String get checkFlagUnit => 'kontrolli ühikut';

  @override
  String get checkFlagName => 'kontrolli nime';

  @override
  String get checkFlagSaleDate => 'kontrolli soodustuse kuupäeva';

  @override
  String get checkFlagReview => 'palun kontrolli';

  @override
  String get historyTitle => 'Ajalugu';

  @override
  String get historyFilterToCheck => 'Kontrollida';

  @override
  String get historyFilterInProgress => 'Pooleli';

  @override
  String get historyFilterProblems => 'Probleemid';

  @override
  String get historyFilterAll => 'Kõik';

  @override
  String get historyReadFailed => 'Sinu hindu ei õnnestunud lugeda.';

  @override
  String get historyDiscardMessage =>
      'Seda pole veel saadetud. Loobumisel kustutatakse see ja foto sellest telefonist jäädavalt.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sellesse telefoni salvestatud hinda ei õnnestunud lugeda.',
      one: '$count sellesse telefoni salvestatud hinda ei õnnestunud lugeda.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Kontrollida ($count)';
  }

  @override
  String get historyYourPrices => 'Sinu hinnad';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count probleemi',
      one: '1 probleem',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pooleli',
      one: '$count pooleli',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Siin pole veel midagi.';

  @override
  String get historyLoadMore => 'Laadi veel';

  @override
  String get historyFilterTooltip => 'Filtreeri oleku järgi';

  @override
  String get historyLabelPhoto => 'Sildi foto';

  @override
  String get historyRetryNow => 'Proovi kohe';

  @override
  String get netBadSignIn =>
      'Sisselogimine ei õnnestunud. Proovi minuti pärast uuesti.';

  @override
  String get netUnexpectedReply =>
      'Midagi läks valesti. Proovi minuti pärast uuesti.';

  @override
  String get netTimeout => 'See võttis liiga kaua. Proovi uuesti.';

  @override
  String get netUnreachable =>
      'Ühendust ei saadud. Kontrolli levi ja proovi uuesti.';

  @override
  String get netRequestFailed =>
      'Midagi läks valesti. Proovi minuti pärast uuesti.';

  @override
  String get netServerProblem =>
      'Midagi läks valesti. Proovi minuti pärast uuesti.';

  @override
  String get netPhotoMissing => 'Selle hinna foto puudub.';

  @override
  String get netUploadFailed => 'Saatmine ebaõnnestus.';

  @override
  String get netCatalogFailed => 'Tooteloendi uuendamine ei õnnestunud.';

  @override
  String get netLocationOff => 'Asukoht on välja lülitatud.';

  @override
  String get netLocationNeeded =>
      'Poe leidmiseks, kus sa oled, on vaja asukohaluba.';

  @override
  String get netLocationBlocked =>
      'Asukohaluba on blokeeritud. Luba see rakenduse seadetes.';

  @override
  String get netLocationApproximate =>
      'Lubatud on ainult ligikaudne asukoht. Lülita rakenduse seadetes sisse täpne asukoht.';

  @override
  String get netLocationNoFix =>
      'Sinu asukohta ei õnnestunud määrata. Mine akna lähedale ja proovi uuesti.';

  @override
  String get listUnnamedItem => 'Nimetu toode';

  @override
  String get listLoading => 'Laadimine';

  @override
  String get listRetry => 'Proovi uuesti';

  @override
  String get listNavAdd => 'Skanni';

  @override
  String get listNavProducts => 'Tooted';

  @override
  String get listNavMe => 'Profiil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Kuidas see töötab';

  @override
  String get infoStepsHeading => 'Hindade skannimine samm-sammult';

  @override
  String infoStep1(String scanTab) {
    return 'Ava vaheleht „$scanTab“ ja vali kauplus, kus oled. Vali alati kauplus, et hinnad jõuaksid õigesse kohta.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Puuduta „$scanTags“ ja pildista hinnasildid. Tee nii palju fotosid, kui soovid, ning puuduta siis „$done“.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Kontrolli hindu. Puuduta „$verify“, et ühte hinda vaadata, või „$acceptAll“, kui kõik hinnad on selgelt loetavad.';
  }

  @override
  String get infoTagHeading => 'Üks hinnasilt';

  @override
  String get infoTagBody =>
      'Täida kaader sildiga, et hind ja vöötkood oleksid teravad. Kauplused, mis on poodide nimekirjas vöötkoodi sümboliga, trükivad toote vöötkoodi (UPC) hinnasildile. Nende puhul on sildil kõik vajalik ja toodet pole vaja kaadrisse võtta. Teiste kaupluste puhul võta ka toode kaadrisse, et selle vöötkood oleks näha.';

  @override
  String get infoShelfHeading => 'Mitu hinnasilti';

  @override
  String get infoShelfBody =>
      'Pildista terve riiul korraga. Iga silt saab oma hinna. Astu tagasi, kuni kõik sildid mahuvad, ja hoia telefoni kindlalt.';

  @override
  String get infoBarcodeHeading => 'Vöötkoodi skannimine';

  @override
  String get infoBarcodeBody =>
      'Vajalik ainult kauplustes, millel pole vöötkoodi sümbolit ja kus hinnasildil pole toote vöötkoodi. Skanni pakendil olev vöötkood ja hoia see raami sees.';

  @override
  String get infoTipsHeading => 'Hea teada';

  @override
  String get infoTip1 =>
      'Fotod jäävad sinu telefoni ja saadetakse, kui ühendus on olemas.';

  @override
  String get infoTip2 => 'Ebaselged hinnad jäetakse sulle vaatamiseks.';

  @override
  String get utilUnderMinute => 'alla 1 min';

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
  String get privacyTitle => 'Privaatsus ja tingimused';

  @override
  String get privacyWhoHeading => 'Kes sa oled';

  @override
  String get privacyWhoBody =>
      'Me ei küsi sinu nime, e-posti aadressi ega telefoninumbrit ning puudub konto, kuhu sisse logida. Rakendus annab igale paigaldusele juhusliku ID, et server teaks, millised skannimised tulid samast rakendusest. Uuesti paigaldamine loob uue ID.';

  @override
  String get privacyKeepHeading => 'Mida me säilitame';

  @override
  String get privacyKeepBody =>
      'Iga skannimise kohta: triipkoodid, hinna ja toote andmed, pood, aeg ja sinu juhuslik ID. Nende põhjal rühmitab server sinu skannimised ka seanssideks, nii et serveris on teave selle kohta, millistes poodides ja millal see ID on skanninud. Tehnilised logid salvestavad ID koos iga päringuga. Kui telefon esimest korda registreerub, salvestab server ka selle internetiaadressi, et märgata masskasutajate loomist. Aadress kustutatakse 30 päeva pärast või kohe, kui sa oma andmed kustutad.';

  @override
  String get privacyNoAdsHeading => 'Reklaame ja jälgimist pole';

  @override
  String get privacyNoAdsBody =>
      'Reklaami ei ole ning me ei lisa omalt poolt analüütikat ega jälgimist. Rakendus ei loe kunagi sinu asukohta taustal ja lõpetab skannimiste saatmise, kui see pole nähtaval.';

  @override
  String get privacyLocationHeading => 'Asukoht';

  @override
  String get privacyLocationBody =>
      'Asukohta loetakse ainult siis, kui kasutad rakendust: kui avad hindade skannimise kuva, alustad skannimist või valid või lisad poe. Seda kasutatakse selle poe leidmiseks, kus sa oled. Server saab sinu asukoha, et loetleda lähedal asuvad poed, ja kui lisad poe, salvestatakse see selle poe asukohana. Skannimised salvestatakse koos poega, mitte sinu asukohaga. Telefon jätab meelde lähedal asuvad poed, koha, kust neid otsisid, ning viimati valitud poe koos sinu tolleaegse asukohaga.';

  @override
  String get privacyPhotosHeading => 'Fotod';

  @override
  String get privacyPhotosBody =>
      'Foto saadetakse ainult siis, kui toode pole veel teada või te pole hinda kinnitanud. Server eemaldab sellest peidetud andmed, näiteks pildistamise koha ja aja, ning kustutab foto, kui silt on töödeldud. Kord tunnis tehtav puhastus kustutab kõik üle tunni vanused fotod. Saatmist ootav foto jääb telefoni, kuni see on saadetud või te selle ära viskate. Et saaksite hinda kontrollida, hoiab telefon ka koopiat, kuni hind on kontrollitud, kõrvale jäetud või kirja pandud, kuid mitte üle 7 päeva. Sildi andmete lugemiseks võib server saata foto välisele tehisaru teenusele, millel on oma säilitamise reeglid. Pildistage hinnasilte ja tooteid, mitte inimesi.';

  @override
  String get privacyCompaniesHeading => 'Teised ettevõtted';

  @override
  String get privacyCompaniesBody =>
      'Triipkoodid ja tekst loetakse sinu telefonis Google\'i ML Kiti abil. Google kogub sellest diagnostika- ja kasutusandmeid, näiteks sinu telefoni mudeli ja selle, kui hästi see toimis, ning võib need saata siis, kui rakendus on suletud. Poe lisamisel kasutatakse sinu telefoni enda aadressiotsingut, mida haldab telefoni tootja või Google. USA Walmarti poes võib teie telefon avada kauba lehe saidil walmart.com, et leida selle ribakood. Walmart näeb siis teie telefoni internetiaadressi, nagu nende saiti sirvides.';

  @override
  String get privacyDeletingHeading => 'Sinu andmete kustutamine';

  @override
  String get privacyDeletingBody =>
      'Profiilikuval olev „Kustuta minu andmed“ eemaldab sinu skannimised, seansid ja juhusliku ID serverist ja sellest telefonist. Sinu lisatud poed ja tootenimed jäävad alles ilma mingi teabeta selle kohta, kes need lisas.';

  @override
  String get privacyContactHeading => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Küsimused selle teksti või serveris hoitavate andmete kohta: cdavis@nullref.io. Me ei saa sinu skannimisi nime järgi otsida, sest server ei tea sinu nime. Nende eemaldamiseks kasuta valikut „Kustuta minu andmed“.';

  @override
  String get privacyTermsHeading => 'Kasutustingimused';

  @override
  String get privacyTermsBody =>
      'Sinu saadetud hindu võidakse näidata teistele ja kasutada hinnastatistikas ilma sinu ID-ta. Saada ainult seda, mida nägid ise, ja järgi selle poe reegleid, kus oled. Võime keelduda kannetest või blokeerida rakenduse, mis saadab valesid või kuritahtlikke kandeid. Hinnad pärinevad ostjatelt ning võivad olla valed või aegunud, seega ära neile tugine.';

  @override
  String get privacyStoreDataHeading => 'Poodide andmed';

  @override
  String get privacyStoreDataBody =>
      'Poodide nimed ja asukohad sisaldavad andmeid OpenStreetMapist, © OpenStreetMapi kaasautorid, ning Overture Mapsist.';

  @override
  String get meDeleteTitle => 'Kas kustutada sinu andmed?';

  @override
  String get meDeleteMessage =>
      'Sinu skannimised, seansid, tasemed ja ID eemaldatakse serverist ning selles telefonis ootavatest skannimistest loobutakse. Seda ei saa tagasi võtta.';

  @override
  String get meDeleteConfirm => 'Kustuta';

  @override
  String get meDeleted => 'Sinu andmed on kustutatud.';

  @override
  String get meChangeIdTitle => 'Kas vahetada seadme ID?';

  @override
  String get meChangeIdMessage =>
      'See on sama, mis uue konto loomine. Saad uue ID, aga sinu skannid, seansid ja tasemed jäävad vana ID juurde, mida sa tagasi ei saa. Seda saab teha kord päevas.';

  @override
  String get meChangeIdConfirm => 'Vaheta ID';

  @override
  String get meIdChanged => 'Sul on nüüd uus seadme ID.';

  @override
  String get meIdChangeLimited =>
      'ID-d saab vahetada kord päevas. Proovi hiljem uuesti.';

  @override
  String meNothingDeleted(String reason) {
    return 'Midagi ei kustutatud. $reason';
  }

  @override
  String get meAppBuild => 'Rakenduse versioon';

  @override
  String get meAppBuildCopied => 'Rakenduse versioon kopeeritud.';

  @override
  String get meServerBuild => 'Serveri versioon';

  @override
  String get meServerBuildUnknown => 'teadmata';

  @override
  String get meServerBuildCopied => 'Serveri versioon kopeeritud.';

  @override
  String get meScansSent => 'Saadetud';

  @override
  String get meToCheck => 'Kontrollida';

  @override
  String get meAccepted => 'Kinnitatud';

  @override
  String get meBeingProcessed => 'Töötlemisel';

  @override
  String get meDeleteData => 'Kustuta minu andmed';

  @override
  String get meHistory => 'Ajalugu';

  @override
  String get meAllowUploads => 'Luba fotode saatmine';

  @override
  String get meAllowUploadsDetail =>
      'Väljas: saata saab ainult kaameraga tehtud fotosid. Sees: saad valida fotosid ka galeriist.';

  @override
  String get meAdvanced => 'Täpsemalt';

  @override
  String get meSentCaptures => 'Saadetud jäädvustused';

  @override
  String get meDetails => 'Üksikasjad';

  @override
  String get meAnonymous => 'Anonüümne kaastööline';

  @override
  String get meNoName => 'Nime ega e-posti ei salvestata.';

  @override
  String get meSignedUp => 'Liitunud';

  @override
  String get meDifferentProducts => 'Eri tooteid';

  @override
  String get meDifferentStores => 'Eri poode';

  @override
  String get meScansPerSession => 'Skannimisi külastuse kohta';

  @override
  String get meTimeScanning => 'Skannimise aeg';

  @override
  String get meWaiting => 'Ootel selles telefonis';

  @override
  String get meDeviceId => 'Seadme ID';

  @override
  String get sessionTitle => 'Skannimisseansid';

  @override
  String get lookTitle => 'Välimus';

  @override
  String get lookTheme => 'Teema';

  @override
  String get lookLight => 'Hele';

  @override
  String get lookDark => 'Tume';

  @override
  String get lookPhone => 'Telefon';

  @override
  String get lookPhoneNote =>
      '„Telefon“ järgib telefoni heledat või tumedat seadet.';

  @override
  String get storeSentLater => 'Pood saadetakse koos sinu esimese hinnaga.';

  @override
  String get storeRequired => 'Kohustuslik';

  @override
  String get storeAddTitle => 'Lisa pood';

  @override
  String get storeReadingAddress => 'Aadressi otsimine';

  @override
  String get storeName => 'Poe nimi';

  @override
  String get storeChain => 'Kett (valikuline)';

  @override
  String get storeCity => 'Linn või asula';

  @override
  String get storeState => 'Maakond (valikuline)';

  @override
  String get storeRegion => 'Piirkond (valikuline)';

  @override
  String get storeCountry => 'Riigikood';

  @override
  String get storeCountryHelp => 'Kaks tähte, näiteks EE või US';

  @override
  String get storeCountryError => 'Kaks tähte';

  @override
  String get storeAddButton => 'Lisa pood';

  @override
  String get storePositionFailed => 'Sinu asukohta ei õnnestunud määrata.';

  @override
  String get storeLoadFailed => 'Poode ei õnnestunud laadida.';

  @override
  String storeSeenBefore(String city) {
    return '$city · siin varem nähtud';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · lisatud selles telefonis';
  }

  @override
  String get storeWithin => 'Raadius';

  @override
  String get storeOpenSettings => 'Ava seaded';

  @override
  String get storeFinding => 'Lähedaste poodide otsimine';

  @override
  String storeNoNameMatch(String distance) {
    return '$distance raadiuses pole sellise nimega poodi.';
  }

  @override
  String storeNoneKnown(String distance) {
    return '$distance raadiuses pole ühtegi teadaolevat poodi.';
  }

  @override
  String get storeNoneRemembered =>
      'Siin lähedal pole ühtegi varasematel külastustel nähtud poodi.';

  @override
  String get productReadFailed => 'Tooteid ei õnnestunud lugeda.';

  @override
  String get productScan => 'Skanni toode';

  @override
  String get productUnknown =>
      'Keegi pole seda toodet veel kirja pannud. Esimese hinna lisamiseks skanni selle hinnasilt vahekaardil Skanni.';

  @override
  String get productLookupFailed =>
      'Toodet ei õnnestunud otsida. Kontrolli ühendust.';

  @override
  String get productLookingUp => 'Otsin...';

  @override
  String get productTitle => 'Tooted';

  @override
  String get productTrends => 'Trendid';

  @override
  String get productSearch => 'Toote nimi või UPC';

  @override
  String get productNoneFound => 'Tooteid ei leitud.';

  @override
  String get productLoadMore => 'Laadi veel';

  @override
  String get productListUpdating => 'Telefonis oleva tooteloendi uuendamine...';

  @override
  String get productListMissing => 'Tooteloend pole veel selles telefonis.';

  @override
  String get productListProgress => 'Tooteloendi uuendamine';

  @override
  String productListFailed(String error) {
    return 'Tooteloendi uuendamine ei õnnestunud. $error';
  }

  @override
  String get trendReadPricesFailed => 'Hindu ei õnnestunud lugeda.';

  @override
  String get trendReadFailed => 'Hinnatrendi ei õnnestunud lugeda.';

  @override
  String get trendTitle => 'Hinnad';

  @override
  String get trendNoPrices =>
      'Sellel tootel pole veel hindu. Esimese lisamiseks skanni selle hinnasilt vahekaardil Skanni.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · tüüpiline hind';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency / $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Vahemik $low–$high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hinda',
      one: '1 hind',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores poest',
      one: '1 poest',
    );
    return '$_temp0 $_temp1, uusim $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Seni on ainult $count hinda, nii et suhtu sellesse ettevaatlikult.',
      one: 'Seni on ainult üks hind, nii et see ei pruugi olla tüüpiline.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Need hinnad on $days päeva vanused.',
      one: 'Need hinnad on 1 päeva vanused.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hinda',
      one: '1 hind',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Piirkonniti, $unit kohta';
  }

  @override
  String get trendWholeCountry => 'Kogu riik';

  @override
  String get trendNoPricesHere => 'Siin pole veel hindu.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Trendi jaoks on vaja hindu kahest eri kuust. Seni on ainult üks: $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Mediaanhind $unit kohta kuude kaupa, $first – $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hinda',
      one: '1 hind',
    );
    return '$_temp0 · pakend $size $unit';
  }

  @override
  String get trendPackSmaller => 'Pakend läks väiksemaks.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: muutus ajas, $unit kohta';
  }

  @override
  String get trendMineFailed => 'Sinu hindu ei õnnestunud lugeda.';

  @override
  String get trendNothingToCompare =>
      'Veel pole midagi võrrelda. Toode ilmub siia, kui sellel on hindu kahest eri kuust.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ühikuhinna keskmine (mediaan) muutus $count sinu skannitud toote puhul',
      one: 'Sinu skannitud 1 toote ühikuhinna muutus',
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
      other: '$count skannimist',
      one: '1 skannimine',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selles telefonis olevat skannimist pole veel arvestatud.',
      one: '$count selles telefonis olevat skannimist pole veel arvestatud.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Skannimisseansse veel pole.';

  @override
  String get sessionLoadMore => 'Laadi veel';

  @override
  String get sentFilterTooltip => 'Filtreeri oleku järgi';

  @override
  String get sentFilterAll => 'Kõik';

  @override
  String get sentLegend => 'Legend';

  @override
  String get sentNothing => 'Midagi pole veel saadetud.';

  @override
  String get sentLoadMore => 'Laadi veel';

  @override
  String get scanTitle => 'Skanni triipkood';

  @override
  String get scanBadRead => 'Triipkoodi ei loetud õigesti. Proovi edasi.';

  @override
  String get scanShopCode => 'See on poe oma kood, mitte toote triipkood.';

  @override
  String get scanHold => 'Hoia triipkoodi raami sees.';

  @override
  String get scanSkip => 'Jäta vahele';

  @override
  String get scanNoCamera =>
      'Kaamera pole saadaval. Luba rakenduse seadetes juurdepääs kaamerale.';

  @override
  String get scanTorch => 'Taskulamp';

  @override
  String get awardNoLevel => 'Taset veel pole';

  @override
  String get awardProgressLabel => 'Edenemine järgmise tasemeni';

  @override
  String get awardTop => 'Oled jõudnud kõrgeimale tasemele.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skannimist',
      one: '1 skannimine',
    );
    return '$scans/$_temp0. Järgmine tase: $level, puudu veel $remaining.';
  }

  @override
  String get awardEarned => 'Saavutatud';

  @override
  String get awardNotEarned => 'Veel saavutamata';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skannimist',
      one: '1 skannimine',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Vaateakna uudistaja';

  @override
  String get awardBargainHunter => 'Soodusjahtija';

  @override
  String get awardPriceSleuth => 'Hinnadetektiiv';

  @override
  String get awardMarketWatcher => 'Turuvaatleja';

  @override
  String get awardInflationOracle => 'Inflatsiooni oraakel';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nädalat järjest',
      one: '1 nädal järjest',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Edenemine nädala eesmärgini';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nädala eesmärk täidetud: $count skannimist.',
      one: 'Nädala eesmärk täidetud: 1 skannimine.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skannimist',
      one: '1 skannimine',
    );
    return '$done/$_temp0 sel nädalal.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Testversioon, server: $server';
  }

  @override
  String get meServerLocal => 'Kohalik';

  @override
  String get meServerProduction => 'Toodangukeskkond';

  @override
  String get meServerAddressInvalid =>
      'Selle versiooni serveriaadress ei kehti.';

  @override
  String get meServerAddressInsecure =>
      'See versioon vajab turvalist (https) serveriaadressi.';

  @override
  String get serverPhotoPurged =>
      'Foto eemaldati enne, kui seda jõuti lugeda. Sisesta andmed ja saada uuesti.';

  @override
  String get serverGaveUp =>
      'Seda hinda ei õnnestunud lugeda. Paranda ja saada uuesti.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Sildil olev triipkood kuulub teisele tootele.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Selles ketis on sildi triipkood juba teise toote kasutuses.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Selles poes on sildi triipkood juba teise toote kasutuses.';

  @override
  String get serverNoBarcode => 'Triipkoodi ei skannitud ega loetud fotolt.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Sildi ($tag) ja toote ($product) triipkoodid on erinevad. Kumb on õige?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code ei ole kehtiv triipkood.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code ei ole toote triipkood. Skanni tootel olev kood.';
  }

  @override
  String get serverNoPrice => 'Hinda ei sisestatud ega loetud sildilt.';

  @override
  String get serverPriceNotPositive => 'Hind peab olema suurem kui 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Sisestatud hind $typed erineb sildil olevast hinnast $label.';
  }

  @override
  String get serverNoCurrency => 'Valuutat ei sisestatud ega loetud sildilt.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency ei ole tuntud valuutakood.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Valuuta on $currency, kuid selle poe hinnad on valuutas $local.';
  }

  @override
  String get serverNeedsName => 'Uus toode vajab nime.';

  @override
  String get serverNeedsSize => 'Uus toode vajab suurust.';

  @override
  String get serverSizeNotPositive => 'Suurus peab olema suurem kui 0.';

  @override
  String get serverNeedsUnit => 'Uus toode vajab ühikut.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kilogrammi kohta',
      'litre': 'liitri kohta',
      'piece': 'tüki kohta',
      'other': 'ühiku kohta',
    });
    return 'See erineb tunduvalt tavapärasest hinnast, mis on umbes $median $currency $_temp0. Kontrolli üle ja saada uuesti, kui see on õige.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'kilogrammi kohta',
      'litre': 'liitri kohta',
      'piece': 'tüki kohta',
      'other': 'ühiku kohta',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kilogrammides',
      'litre': 'liitrites',
      'piece': 'tükkides',
      'other': 'muudes ühikutes',
    });
    return 'Sildi ühikuhind on antud $_temp0, kuid suurus on mõõdetud $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'kilogrammi kohta',
      'litre': 'liitri kohta',
      'piece': 'tüki kohta',
      'other': 'ühiku kohta',
    });
    return 'Hind jagatud suurusega on $actual $_temp0, kuid sildil on $printed.';
  }

  @override
  String get meLanguage => 'Keel';

  @override
  String get camWhere => 'Kus sa oled?';

  @override
  String get camStripStore => 'Pood';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Kontroll';

  @override
  String get meAutoVerify => 'Automaatne kinnitamine';

  @override
  String get meAutoVerifyDetail =>
      'Väljas: kontrollid iga hinda enne salvestamist. Sees: selgelt loetud hinnad salvestatakse küsimata; kõik ebaselge ootab endiselt sind.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hinda salvestatud',
      one: '$count hind salvestatud',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Vajalik on uuendus';

  @override
  String get updateBody =>
      'See rakenduse versioon on uusimate hindade jaoks liiga vana. Palun uuenda.';

  @override
  String get updateButton => 'Uuenda';

  @override
  String get updateCheckAgain => 'Kontrolli uuesti';

  @override
  String get updateOffer => 'Saadaval on rakenduse uuem versioon.';

  @override
  String get updateLater => 'Hiljem';

  @override
  String get meSimulateOldApp => 'Näita uuenduskuva';

  @override
  String get trendsFailed => 'Suundumusi ei saanud laadida.';

  @override
  String get trendsIndexTitle => 'Kui palju on hinnad tõusnud?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Võrreldud kuid: $months';
  }

  @override
  String get trendsYear => '12 kuud';

  @override
  String get trendsEverything => 'Kõik';

  @override
  String get trendsAllProducts => 'Kõik tooted';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Esimene kuu on 100. Kuu nägemiseks puudutage joont.';

  @override
  String get trendsMoversTitle => 'Aasta suurimad muutused';

  @override
  String get trendsRose => 'Kiireimad tõusjad';

  @override
  String get trendsFell => 'Kiireimad langejad';

  @override
  String get trendsNoFallers => 'Ükski hind pole langenud.';

  @override
  String get trendsShrinkTitle => 'Väiksemad pakendid';

  @override
  String trendsShrinkCount(int count) {
    return 'Sel aastal vähenenud tooteid: $count';
  }

  @override
  String get trendsShrinkNone => 'Väiksemaid pakendeid ei leitud.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Riiulihind $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change / $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Poode: $count';
  }

  @override
  String get trendsShowAll => 'Näita kõiki';

  @override
  String get trendsChainsTitle => 'Millised ketid on odavamad?';

  @override
  String get trendsChainsHint =>
      'Võrreldes samade toodete tavahinnaga, viimased 6 kuud.';

  @override
  String trendsCheaper(String size) {
    return '$size odavam';
  }

  @override
  String trendsDearer(String size) {
    return '$size kallim';
  }

  @override
  String get trendsTypical => 'Tavaline';

  @override
  String get trendsSalesTitle => 'Kui tihti on allahindlus?';

  @override
  String get trendsNotEnough =>
      'Selle graafiku jaoks pole veel piisavalt hindu. Aidake neid lisades.';

  @override
  String get trendsMine => 'Minu skannimised';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Hindu: $prices · Tooteid: $products · Poode: $stores';
  }

  @override
  String get catDairy => 'Piimatooted';

  @override
  String get catBakery => 'Pagaritooted';

  @override
  String get catMeat => 'Liha ja kala';

  @override
  String get catPantry => 'Kuivained';

  @override
  String get catFrozen => 'Külmutatud';

  @override
  String get catDrinks => 'Joogid';

  @override
  String get catSnacks => 'Näksid';

  @override
  String get catHousehold => 'Majapidamine';

  @override
  String get catPersonal => 'Hügieen';

  @override
  String get catBaby => 'Beebi ja lemmik';

  @override
  String get catOther => 'Muu';

  @override
  String get meDistanceUnits => 'Kauguse ühik';

  @override
  String get meKilometres => 'Kilomeetrid';

  @override
  String get meMiles => 'Miilid';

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
    return 'Kõik tehtud. $saved.';
  }

  @override
  String get checkBackToScan => 'Tagasi skannima';

  @override
  String get goalTitle => 'Meie eesmärk';

  @override
  String get goalOpenHeading =>
      'Avatud ülevaade sellest, mis asjad tegelikult maksavad';

  @override
  String get goalOpenBody =>
      'Price Scout on loodud selleks, et koguda ühiselt päris riiulihindu, mida koguvad sinusugused inimesed, üks hinnasilt korraga. See ei sõltu ühestki valitsusest ega ettevõttest.';

  @override
  String get goalIndependentBody =>
      'Ametlikud inflatsiooninäitajad tulevad valitsustelt ja suurtelt organisatsioonidelt ning need võivad hilineda, olla keskmistatud või raskesti kontrollitavad. Meie arvates peaks igaüks nägema, mida hinnad tegelikult teevad.';

  @override
  String get goalHowHeading => 'Kuidas see toimib';

  @override
  String get goalHowBody =>
      'Iga skannitud hind lisab ühisesse pilti väikese tüki. Aja jooksul näitavad need tükid, kuidas sama toote hind muutub poest poodi ja kuust kuusse.';

  @override
  String get goalAheadHeading => 'Kuhu me liigume';

  @override
  String get goalAheadWorld => 'Koguda hindu üle kogu maailma.';

  @override
  String get goalAheadCompare =>
      'Võrrelda sama ettevõtte tooteid piirkondade ja riikide vahel.';

  @override
  String get goalAheadMonitor =>
      'Jälgida inflatsiooni ja kahanemisinflatsiooni aja jooksul tööriistadega, mida saab kasutada igaüks.';

  @override
  String get goalClosing =>
      'Tahame koguda sinu kohta võimalikult vähe andmeid. Privaatsuse alt näed täpselt, mida me säilitame.';

  @override
  String get storeTagBarcode => 'Hinnasiltidel on toote triipkood';

  @override
  String get detailTitle => 'Toote andmed';

  @override
  String get detailBrand => 'Bränd';

  @override
  String get detailBarcode => 'Triipkood';

  @override
  String get detailShopCode => 'Poe kood';

  @override
  String get detailGrade => 'Klass';

  @override
  String get detailLowest => 'Madalaim';

  @override
  String get detailHighest => 'Kõrgeim';

  @override
  String get detailLatest => 'Viimane hind';

  @override
  String get detailStores => 'Poed';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Umbes $price $currency koguse $size eest';
  }

  @override
  String get detailRegularOnly =>
      'Viimase 180 päeva tavahinnad. Soodus- ja kliendikaardi hindu ei arvestata.';

  @override
  String detailSince(String change, String month) {
    return '$change alates: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Vaadati läbi sinu viimased salvestatud hinnad: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Ühikuhind sildil: $price';
  }

  @override
  String get storeWhichOne => 'Millises poes te olete?';

  @override
  String get storeNoneOfThese => 'Mitte ükski neist';

  @override
  String get offlineBanner =>
      'Ühendust pole. Skaneeringud salvestatakse ja saadetakse hiljem.';

  @override
  String offlineWaiting(int count) {
    return 'Saatmise ootel: $count';
  }

  @override
  String get meDebugging => 'Silumine';

  @override
  String get meDebuggingDetail =>
      'Lisatööriistad rakenduse probleemide uurimiseks.';

  @override
  String get fixSavePhoto => 'Salvesta foto telefoni';

  @override
  String get fixPhotoSaved => 'Foto salvestati kausta Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Fotot ei saanud salvestada.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency koguse $size eest';
  }

  @override
  String get messagesTitle => 'Sõnumid';

  @override
  String get messagesIntro =>
      'Kirjuta meile probleemist või ideest. Meie vastused ilmuvad siia. Rakendus otsib vastuseid käivitumisel ja kord tunnis, kuni see on avatud.';

  @override
  String get messagesEmpty => 'Sõnumeid veel pole.';

  @override
  String get messagesHint => 'Sinu sõnum';

  @override
  String get messagesSend => 'Saada';

  @override
  String get messagesYou => 'Sina';

  @override
  String get messagesNew => 'Uus';

  @override
  String get messagesLimited =>
      'Oled täna saatnud palju sõnumeid. Palun oota vastust.';

  @override
  String get messagesSendFailed =>
      'Sõnumit ei saadetud. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get privacyMessagesHeading => 'Sõnumid meile';

  @override
  String get privacyMessagesBody =>
      'Kui kirjutad meile profiiliekraanilt, hoiame sinu sõnumit ja meie vastust koos sinu juhusliku ID-ga, et saaksime sulle vastata. Ära pane sõnumisse oma nime, kontaktandmeid ega midagi privaatset. Neid saame lugeda ainult meie; neid ei näidata kunagi teistele. Hoiame neid, kuni kustutad oma andmed.';
}
