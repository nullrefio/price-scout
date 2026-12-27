// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get commonCancel => 'Otkaži';

  @override
  String get commonDiscard => 'Odbaci';

  @override
  String get commonKeep => 'Zadrži';

  @override
  String get commonDone => 'Gotovo';

  @override
  String get commonTryAgain => 'Pokušaj ponovo';

  @override
  String get commonVerify => 'Potvrdi';

  @override
  String get commonEdit => 'Uredi';

  @override
  String get commonChange => 'Promeni';

  @override
  String get commonGotIt => 'Razumem';

  @override
  String get commonTakePhoto => 'Skeniraj cenu';

  @override
  String get fixNoTagNumber => 'Sa cenovnika nije pročitan broj barkoda.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Broj $code na cenovniku nije potpun barkod, pa se ne koristi.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Broj $code na cenovniku je interni broj prodavnice, a ne barkod proizvoda.';
  }

  @override
  String get fixCouldNotDiscard => 'Nije moguće odbaciti.';

  @override
  String get fixCouldNotRead => 'Nije moguće učitati ovu cenu.';

  @override
  String get fixScanTitle => 'Skenirajte barkod proizvoda';

  @override
  String fixUseShelfCode(String code) {
    return 'Isto kao na cenovniku: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Barkodovi na cenovniku i na proizvodu se razlikuju. Koji je ispravan?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Cenovnik: $tag\nProizvod: $product';
  }

  @override
  String get fixUseTagCode => 'Koristi kod sa cenovnika';

  @override
  String get fixUseProductCode => 'Koristi kod sa proizvoda';

  @override
  String get fixDecodedFromPhoto => 'Pročitano sa fotografije';

  @override
  String get fixReadFromDigits => 'Pročitano iz odštampanih cifara';

  @override
  String get fixFromTag => 'Sa cenovnika';

  @override
  String get fixCopiedFromShelf => 'Prepisano sa cenovnika';

  @override
  String get fixScannedFromProduct => 'Skenirano sa proizvoda';

  @override
  String get fixScanToVerify =>
      'Skenirajte barkod proizvoda da biste potvrdili cenu.';

  @override
  String get fixAlreadySent => 'Ova cena je već poslata.';

  @override
  String get fixCouldNotSave => 'Nije moguće sačuvati.';

  @override
  String get fixTitleVerify => 'Potvrda cene';

  @override
  String get fixTitleEditBarcodes => 'Uređivanje barkodova';

  @override
  String fixNextOf(int total, int position) {
    return 'Sledeće od $total: $position';
  }

  @override
  String get fixSaveChanges => 'Sačuvaj izmene';

  @override
  String get fixPhotoLabel => 'Fotografija cenovnika';

  @override
  String get fixPhotoError => 'Fotografija se ne može prikazati.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polja za proveru',
      few: '$count polja za proveru',
      one: '$count polje za proveru',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Ova cena više ne može da se menja.';

  @override
  String fixPhotoTaken(String time) {
    return 'Fotografisano $time';
  }

  @override
  String get fixShelfCodeLabel => 'Barkod na cenovniku';

  @override
  String get fixProductBarcodeLabel => 'Barkod na proizvodu';

  @override
  String get fixBarcodesMatch =>
      'Barkodovi na cenovniku i pakovanju se poklapaju';

  @override
  String get fixNoProductCode =>
      'Barkod proizvoda nije pročitan. Skenirajte onaj na proizvodu.';

  @override
  String get fixScanProductButton => 'Skeniraj barkod proizvoda';

  @override
  String get fixCardLabelPhoto => 'Fotografija etikete';

  @override
  String get chipWaiting => 'Čeka slanje';

  @override
  String get chipUploading => 'Šalje se';

  @override
  String get chipUploadRefused => 'Slanje odbijeno';

  @override
  String get modelStatusUnknown => 'Nepoznato';

  @override
  String get modelStatusPending => 'Obrađuje se';

  @override
  String get modelStatusAccepted => 'Prihvaćeno';

  @override
  String get modelStatusNeedsReview => 'Nedostaju podaci';

  @override
  String get modelStatusRejected => 'Odbijeno';

  @override
  String get modelStatusAwaitingVerification => 'Spremno za potvrdu';

  @override
  String get modelPriceTypeUnknown => 'Nepoznata';

  @override
  String get modelPriceTypeRegular => 'Redovna';

  @override
  String get modelPriceTypePromotion => 'Akcija';

  @override
  String get modelPriceTypeLoyalty => 'Kartica lojalnosti';

  @override
  String tagSale(String now, String regular) {
    return 'Akcija: $now (redovno $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Datum na cenovniku: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Ponuda: $count za $total (po $each). Jedan komad zasebno može biti skuplji.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Cena važi do $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Na cenovniku piše: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Možda ovaj barkod: $code';
  }

  @override
  String get tagUseThisCode => 'Koristi ovaj barkod';

  @override
  String get tagDiffers => 'Ovaj barkod se razlikuje od broja na cenovniku.';

  @override
  String tagProbably(String name) {
    return 'Verovatno: $name';
  }

  @override
  String get tagUseThis => 'Koristi ovo';

  @override
  String get entryMarkConfident => 'Pročitano sa fotografije';

  @override
  String get entryMarkCheck => 'Proverite';

  @override
  String get entryMarkNotRead => 'Nije pročitano';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Proverite. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Nije pročitano. $note';
  }

  @override
  String get entryAddDeposit => 'Dodaj kauciju';

  @override
  String get entryDeposit => 'Kaucija';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Na kasi: $total $currency';
  }

  @override
  String get entryPrice => 'Cena';

  @override
  String get entryCurrency => 'Valuta';

  @override
  String get entryUnitPrice => 'Jedinična cena sa cenovnika (opciono)';

  @override
  String get entryProductName => 'Naziv proizvoda';

  @override
  String get entryRequired => 'Obavezno';

  @override
  String get entryEnglishName => 'Naziv na engleskom';

  @override
  String get entryEnglishNameOptional => 'Naziv na engleskom (opciono)';

  @override
  String get entryBrand => 'Marka (opciono)';

  @override
  String get entrySize => 'Veličina';

  @override
  String get entryUnit => 'Jedinica';

  @override
  String get entryBadBarcode =>
      'Neispravan barkod. Proverite cifre ili obrišite polje.';

  @override
  String get entryShopCode =>
      'Ovo je interni kod prodavnice, a ne barkod proizvoda. Skenirajte onaj na proizvodu.';

  @override
  String get entryUnknownCurrency => 'Nepoznat kod';

  @override
  String get entryEnterPrice => 'Unesite cenu';

  @override
  String entryNoDecimals(String currency) {
    return '$currency nema decimale. Unesite samo cifre.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Unesite cenu sa najviše $decimals decimala',
      few: 'Unesite cenu sa najviše $decimals decimale',
      one: 'Unesite cenu sa najviše $decimals decimalom',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Unesite kauciju kako je odštampana';

  @override
  String get entryEnterSize => 'Unesite veličinu';

  @override
  String get entryDigitsOnly => 'Unesite samo cifre, bez oznaka za hiljade';

  @override
  String get entryPickUnit => 'Izaberite jedinicu';

  @override
  String get entryUnitPriceAsPrinted =>
      'Unesite jediničnu cenu kako je odštampana';

  @override
  String get camStepStore => 'Izaberite prodavnicu';

  @override
  String get camStepPhotograph => 'Skenirajte cenovnike';

  @override
  String get camStepCheck => 'Proverite cene';

  @override
  String get camChooseFromGallery => 'Izaberi iz galerije';

  @override
  String get camCheckLink => 'Proveri →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nije moglo biti poslato',
      few: '$count nisu mogle biti poslate',
      one: '$count nije mogla biti poslata',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Nije moguće otvoriti galeriju.';

  @override
  String get camNotAPicture => 'Ovaj fajl se ne može učitati kao slika.';

  @override
  String get camCameraUnavailable =>
      'Kamera se ne može koristiti. Proverite dozvolu u podešavanjima.';

  @override
  String get camPhotoFailed => 'Fotografisanje nije uspelo.';

  @override
  String get camSaveFailed =>
      'Nije moguće sačuvati na telefonu. Proverite slobodan prostor.';

  @override
  String get camAlreadySent => 'Ta je već poslata.';

  @override
  String get camHintPoint => 'Usmerite na cenovnike i dodirnite Skeniraj cenu.';

  @override
  String get camHintShelf =>
      'Jedan cenovnik ili cela polica, radi i jedno i drugo.';

  @override
  String get camHintDone =>
      'Kad završite, dodirnite Gotovo, pa proverite cene.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotografija',
      few: '$count fotografije',
      one: '$count fotografija',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerija';

  @override
  String get camUndoLast => 'Poništi zadnje';

  @override
  String get checkTitle => 'Provera cena';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cena za proveru',
      few: '$count cene za proveru',
      one: '$count cena za proveru',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count se još šalje.',
      few: '$count se još šalju.',
      one: '$count se još šalje.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Potvrda nije uspela, povucite nadole i pokušajte ponovo:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Potvrda nije uspela:\n$names';
  }

  @override
  String get checkNoPrice => 'Nema cene';

  @override
  String get checkNeedsBarcode => 'Treba barkod proizvoda';

  @override
  String get checkBarcodesDiffer => 'Barkodovi se razlikuju';

  @override
  String get checkNeedsLook => 'Pogledajte';

  @override
  String checkProcessingHeading(int count) {
    return 'Još nije spremno ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Fotografisano u $time';
  }

  @override
  String get checkPhotoSending => 'Šalje se. Cenu ćete proveriti kasnije.';

  @override
  String get checkPhotoProcessing =>
      'Obrađuje se. Cenu ćete proveriti kasnije.';

  @override
  String get checkNothing =>
      'Još nema šta da se proveri. Fotografije se čitaju posle slanja; povucite nadole da osvežite.';

  @override
  String checkNeedHeading(int count) {
    return 'Za pregled ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Neslaganje cene ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Ne poklapa se sa cenom po jedinici na etiketi';

  @override
  String get checkDismissAll => 'Odbaci sve';

  @override
  String checkDismissTitle(int count) {
    return 'Odbaciti sve ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Ništa od ovoga nije zabeleženo. Odbacivanjem se ove cene i njihove fotografije trajno brišu.';

  @override
  String checkDismissFailed(String names) {
    return 'Odbacivanje nije uspelo:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Spremno ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Pogledaj: $count';
  }

  @override
  String get checkAcceptAll => 'Prihvati sve';

  @override
  String checkAcceptAllCount(int count) {
    return 'Prihvati sve ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Svaku prvo treba pogledati: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Prihvaćeno: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count za pregled',
      few: '$count za pregled',
      one: '$count za pregled',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neuspešnih',
      few: '$count neuspešne',
      one: '$count neuspešna',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prihvatiti $count cena?',
      few: 'Prihvatiti $count cene?',
      one: 'Prihvatiti $count cenu?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ostaje na listi: $why.',
      few: '$count ostaju na listi: $why.',
      one: '$count ostaje na listi: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Prihvati $count';
  }

  @override
  String get checkDiscardTitle => 'Odbaciti ovu cenu?';

  @override
  String get checkDiscardMessage =>
      'Nije zabeležena. Odbacivanjem se trajno uklanjaju ona i njena fotografija.';

  @override
  String get checkFlagNotReady => 'nije spremno';

  @override
  String get checkFlagProductBarcode => 'treba barkod proizvoda';

  @override
  String get checkFlagBarcodesDiffer => 'barkodovi se razlikuju';

  @override
  String get checkFlagNoPrice => 'nema cene';

  @override
  String get checkFlagNoCurrency => 'nema valute';

  @override
  String get checkFlagNoName => 'nema naziva';

  @override
  String get checkFlagNoSize => 'nema veličine';

  @override
  String get checkFlagPrice => 'proveriti cenu';

  @override
  String get checkFlagCurrency => 'proveriti valutu';

  @override
  String get checkFlagDeposit => 'proveriti kauciju';

  @override
  String get checkFlagSize => 'proveriti veličinu';

  @override
  String get checkFlagUnit => 'proveriti jedinicu';

  @override
  String get checkFlagName => 'proveriti naziv';

  @override
  String get checkFlagSaleDate => 'proveriti datum akcije';

  @override
  String get checkFlagReview => 'proverite';

  @override
  String get historyTitle => 'Istorija';

  @override
  String get historyFilterToCheck => 'Za proveru';

  @override
  String get historyFilterInProgress => 'U toku';

  @override
  String get historyFilterProblems => 'Problemi';

  @override
  String get historyFilterAll => 'Sve';

  @override
  String get historyReadFailed => 'Nije moguće učitati vaše cene.';

  @override
  String get historyDiscardMessage =>
      'Još nije poslata. Odbacivanjem se trajno uklanja sa ovog telefona zajedno s fotografijom.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sačuvanih cena na ovom telefonu ne može da se pročita.',
      few: '$count sačuvane cene na ovom telefonu ne mogu da se pročitaju.',
      one: '$count sačuvana cena na ovom telefonu ne može da se pročita.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Za proveru ($count)';
  }

  @override
  String get historyYourPrices => 'Vaše cene';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problema',
      few: '$count problema',
      one: '$count problem',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count u toku',
      few: '$count u toku',
      one: '$count u toku',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Ovde još nema ničega.';

  @override
  String get historyLoadMore => 'Učitaj još';

  @override
  String get historyFilterTooltip => 'Filtriraj po statusu';

  @override
  String get historyLabelPhoto => 'Fotografija etikete';

  @override
  String get historyRetryNow => 'Pokušaj odmah';

  @override
  String get netBadSignIn => 'Prijava nije uspela. Pokušajte ponovo za minut.';

  @override
  String get netUnexpectedReply =>
      'Nešto je pošlo naopako. Pokušajte ponovo za minut.';

  @override
  String get netTimeout => 'Trajalo je predugo. Pokušajte ponovo.';

  @override
  String get netUnreachable =>
      'Nije moguće povezati se. Proverite signal i pokušajte ponovo.';

  @override
  String get netRequestFailed =>
      'Nešto je pošlo naopako. Pokušajte ponovo za minut.';

  @override
  String get netServerProblem =>
      'Nešto je pošlo naopako. Pokušajte ponovo za minut.';

  @override
  String get netPhotoMissing => 'Nedostaje fotografija za ovu cenu.';

  @override
  String get netUploadFailed => 'Slanje nije uspelo.';

  @override
  String get netCatalogFailed => 'Nije moguće ažurirati listu proizvoda.';

  @override
  String get netLocationOff => 'Lokacija je isključena.';

  @override
  String get netLocationNeeded =>
      'Potrebna je dozvola za lokaciju da bi se našla prodavnica u kojoj ste.';

  @override
  String get netLocationBlocked =>
      'Dozvola za lokaciju je blokirana. Dozvolite je u podešavanjima aplikacije.';

  @override
  String get netLocationApproximate =>
      'Dozvoljena je samo približna lokacija. Uključite preciznu lokaciju u podešavanjima aplikacije.';

  @override
  String get netLocationNoFix =>
      'Nije moguće odrediti vaš položaj. Priđite prozoru i pokušajte ponovo.';

  @override
  String get listUnnamedItem => 'Stavka bez naziva';

  @override
  String get listLoading => 'Učitavanje';

  @override
  String get listRetry => 'Ponovi';

  @override
  String get listNavAdd => 'Skeniraj';

  @override
  String get listNavProducts => 'Proizvodi';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Kako radi';

  @override
  String get infoStepsHeading => 'Skeniranje cena korak po korak';

  @override
  String infoStep1(String scanTab) {
    return 'Otvorite karticu „$scanTab“ i izaberite prodavnicu u kojoj se nalazite. Uvek izaberite prodavnicu da bi cene otišle na pravo mesto.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Dodirnite „$scanTags“ i fotografišite cenovnike. Napravite koliko god fotografija želite, pa dodirnite „$done“.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Proverite cene. Dodirnite „$verify“ da pogledate jednu cenu, ili „$acceptAll“ kada su sve cene jasno čitljive.';
  }

  @override
  String get infoTagHeading => 'Jedan cenovnik';

  @override
  String get infoTagBody =>
      'Ispunite kadar cenovnikom da cena i bar-kod budu oštri. Prodavnice prikazane na listi sa simbolom bar-koda štampaju bar-kod proizvoda (UPC) na cenovniku. Za njih cenovnik sam ima sve potrebno i ne morate da uključite proizvod. Za ostale prodavnice uključite i proizvod da se vidi njegov bar-kod.';

  @override
  String get infoShelfHeading => 'Više cenovnika';

  @override
  String get infoShelfBody =>
      'Fotografišite celu policu odjednom. Svaki cenovnik postaje zasebna cena. Odmaknite se dok ne stanu svi cenovnici i držite telefon mirno.';

  @override
  String get infoBarcodeHeading => 'Skeniranje bar-koda';

  @override
  String get infoBarcodeBody =>
      'Potrebno samo u prodavnicama bez simbola bar-koda, gde cenovnik nema bar-kod proizvoda. Skenirajte onaj na pakovanju i držite ga unutar okvira.';

  @override
  String get infoTipsHeading => 'Dobro je znati';

  @override
  String get infoTip1 =>
      'Fotografije se čuvaju na telefonu i šalju kada postoji veza.';

  @override
  String get infoTip2 => 'Nejasne cene ostaju vama na pregled.';

  @override
  String get utilUnderMinute => 'manje od 1 min';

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
  String get privacyTitle => 'Privatnost i uslovi';

  @override
  String get privacyWhoHeading => 'Ko ste vi';

  @override
  String get privacyWhoBody =>
      'Ne tražimo vaše ime, e-adresu ni broj telefona i nema naloga za prijavu. Aplikacija svakoj instalaciji daje nasumičan ID kako bi server znao koja skeniranja potiču iz iste aplikacije. Ponovnom instalacijom nastaje novi.';

  @override
  String get privacyKeepHeading => 'Šta čuvamo';

  @override
  String get privacyKeepBody =>
      'Za svako skeniranje: barkodove, cenu i podatke o proizvodu, prodavnicu, vreme i vaš nasumičan ID. Od njih server takođe grupiše vaša skeniranja u sesije, pa zna u kojim prodavnicama i kada je taj ID skenirao. Tehnički dnevnici beleže ID uz svaki zahtev. Kada se telefon prvi put registruje, server beleži i njegovu internet adresu, kako bi uočio masovne registracije. Adresa se briše posle 30 dana, ili odmah kada obrišete svoje podatke.';

  @override
  String get privacyNoAdsHeading => 'Bez reklama, bez praćenja';

  @override
  String get privacyNoAdsBody =>
      'Nema oglašavanja i ne dodajemo sopstvenu analitiku ni praćenje. Aplikacija nikada ne čita vašu lokaciju u pozadini i prestaje da šalje skeniranja kad nije na ekranu.';

  @override
  String get privacyLocationHeading => 'Lokacija';

  @override
  String get privacyLocationBody =>
      'Lokacija se čita samo dok koristite aplikaciju: kada otvorite ekran „Skeniranje cena“, započnete skeniranje ili birate ili dodajete prodavnicu. Koristi se za pronalaženje prodavnice u kojoj ste. Server dobija vaš položaj da bi prikazao obližnje prodavnice, a kada dodate prodavnicu, on se čuva kao njena lokacija. Skeniranja se čuvaju uz prodavnicu, a ne uz vaš položaj. Telefon pamti obližnje prodavnice, gde ste ih tražili i poslednju izabranu prodavnicu s vašim tadašnjim položajem.';

  @override
  String get privacyPhotosHeading => 'Fotografije';

  @override
  String get privacyPhotosBody =>
      'Fotografija se šalje samo kada proizvod još nije poznat ili niste potvrdili cenu. Server uklanja skrivene podatke, poput toga gde i kada je snimljena, i briše je kada obradi etiketu. Čišćenje na svakih sat vremena briše svaku fotografiju stariju od sat vremena. Fotografija koja čeka slanje ostaje na telefonu dok se ne pošalje ili je ne odbacite. Da biste mogli da proverite cenu, telefon čuva i kopiju dok cena ne bude proverena, odbačena ili zabeležena, najduže 7 dana. Da bi pročitao podatke sa etikete, server može poslati fotografiju spoljnoj AI usluzi, koja ima sopstvena pravila čuvanja. Fotografišite etikete i proizvode, a ne ljude.';

  @override
  String get privacyCompaniesHeading => 'Druge kompanije';

  @override
  String get privacyCompaniesBody =>
      'Barkodovi i tekst čitaju se na vašem telefonu pomoću Google ML Kit. Google iz njega prikuplja dijagnostičke podatke i podatke o korišćenju, poput modela telefona i njegovih performansi, i može ih slati i kada je aplikacija zatvorena. Kada dodajete prodavnicu, koristi se pretraga adresa vašeg telefona, koju vodi njegov proizvođač ili Google. U prodavnici Walmart u SAD telefon može otvoriti stranicu artikla na walmart.com da bi pronašao njegov bar-kod. Walmart tada vidi internet adresu vašeg telefona, kao kada pregledate njihov sajt.';

  @override
  String get privacyDeletingHeading => 'Brisanje vaših podataka';

  @override
  String get privacyDeletingBody =>
      '„Obriši moje podatke“ na ekranu profila uklanja vaša skeniranja, sesije i nasumičan ID sa servera i ovog telefona. Prodavnice i nazivi proizvoda koje ste dodali ostaju, bez podatka o tome ko ih je dodao.';

  @override
  String get privacyContactHeading => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Pitanja o ovom tekstu ili o podacima na serveru: cdavis@nullref.io. Vaša skeniranja ne možemo potražiti po imenu jer server ne zna vaše ime. Za njihovo uklanjanje koristite „Obriši moje podatke“.';

  @override
  String get privacyTermsHeading => 'Uslovi korišćenja';

  @override
  String get privacyTermsBody =>
      'Cene koje pošaljete mogu se prikazati drugima i koristiti u statistici cena, bez vašeg ID-ja. Šaljite samo ono što ste sami videli i poštujte pravila prodavnice u kojoj ste. Možemo odbiti unose ili blokirati aplikaciju koja šalje lažne ili zlonamerne. Cene potiču od kupaca i mogu biti pogrešne ili zastarele, zato se ne oslanjajte na njih.';

  @override
  String get privacyStoreDataHeading => 'Podaci o prodavnicama';

  @override
  String get privacyStoreDataBody =>
      'Nazivi i lokacije prodavnica sadrže podatke iz OpenStreetMap, © saradnici OpenStreetMap, i iz Overture Maps.';

  @override
  String get meDeleteTitle => 'Obrisati vaše podatke?';

  @override
  String get meDeleteMessage =>
      'Vaša skeniranja, sesije, nivoi i ID uklanjaju se sa servera, a skeniranja koja čekaju na ovom telefonu se odbacuju. Ovo se ne može poništiti.';

  @override
  String get meDeleteConfirm => 'Obriši';

  @override
  String get meDeleted => 'Vaši podaci su obrisani.';

  @override
  String get meChangeIdTitle => 'Promeniti ID uređaja?';

  @override
  String get meChangeIdMessage =>
      'To je isto kao da napravite novi nalog. Dobijate novi ID, a vaša skeniranja, sesije i nivoi ostaju uz stari ID, koji ne možete vratiti. To možete uraditi jednom dnevno.';

  @override
  String get meChangeIdConfirm => 'Promeni ID';

  @override
  String get meIdChanged => 'Sada imate novi ID uređaja.';

  @override
  String get meIdChangeLimited =>
      'ID možete promeniti jednom dnevno. Pokušajte kasnije.';

  @override
  String meNothingDeleted(String reason) {
    return 'Ništa nije obrisano. $reason';
  }

  @override
  String get meAppBuild => 'Verzija aplikacije';

  @override
  String get meAppBuildCopied => 'Verzija aplikacije je kopirana.';

  @override
  String get meServerBuild => 'Verzija servera';

  @override
  String get meServerBuildUnknown => 'nepoznato';

  @override
  String get meServerBuildCopied => 'Verzija servera je kopirana.';

  @override
  String get meScansSent => 'Poslata skeniranja';

  @override
  String get meToCheck => 'Za proveru';

  @override
  String get meAccepted => 'Prihvaćeno';

  @override
  String get meBeingProcessed => 'U obradi';

  @override
  String get meDeleteData => 'Obriši moje podatke';

  @override
  String get meHistory => 'Istorija';

  @override
  String get meAllowUploads => 'Dozvoli slanje fotografija';

  @override
  String get meAllowUploadsDetail =>
      'Isključeno: mogu se poslati samo fotografije snimljene kamerom. Uključeno: možete izabrati i fotografije iz galerije.';

  @override
  String get meAdvanced => 'Napredno';

  @override
  String get meSentCaptures => 'Poslati unosi';

  @override
  String get meDetails => 'Detalji';

  @override
  String get meAnonymous => 'Anonimni saradnik';

  @override
  String get meNoName => 'Ime i e-adresa se ne čuvaju.';

  @override
  String get meSignedUp => 'Registracija';

  @override
  String get meDifferentProducts => 'Različiti proizvodi';

  @override
  String get meDifferentStores => 'Različite prodavnice';

  @override
  String get meScansPerSession => 'Skeniranja po sesiji';

  @override
  String get meTimeScanning => 'Vreme skeniranja';

  @override
  String get meWaiting => 'Čeka na ovom telefonu';

  @override
  String get meDeviceId => 'ID uređaja';

  @override
  String get sessionTitle => 'Sesije skeniranja';

  @override
  String get lookTitle => 'Izgled';

  @override
  String get lookTheme => 'Tema';

  @override
  String get lookLight => 'Svetla';

  @override
  String get lookDark => 'Tamna';

  @override
  String get lookPhone => 'Telefon';

  @override
  String get lookPhoneNote =>
      '„Telefon“ prati svetlo ili tamno podešavanje telefona.';

  @override
  String get storeSentLater =>
      'Prodavnica će biti poslata s vašom prvom cenom.';

  @override
  String get storeRequired => 'Obavezno';

  @override
  String get storeAddTitle => 'Dodavanje prodavnice';

  @override
  String get storeReadingAddress => 'Čitanje adrese';

  @override
  String get storeName => 'Naziv prodavnice';

  @override
  String get storeChain => 'Lanac (opciono)';

  @override
  String get storeCity => 'Grad ili mesto';

  @override
  String get storeState => 'Država ili okrug (opciono)';

  @override
  String get storeRegion => 'Region (opciono)';

  @override
  String get storeCountry => 'Kod zemlje';

  @override
  String get storeCountryHelp => 'Dva slova, npr. EE ili US';

  @override
  String get storeCountryError => 'Dva slova';

  @override
  String get storeAddButton => 'Dodaj prodavnicu';

  @override
  String get storePositionFailed => 'Nije moguće odrediti vaš položaj.';

  @override
  String get storeLoadFailed => 'Nije moguće učitati prodavnice.';

  @override
  String storeSeenBefore(String city) {
    return '$city · već ste bili ovde';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · dodato na ovom telefonu';
  }

  @override
  String get storeWithin => 'U krugu od';

  @override
  String get storeOpenSettings => 'Otvori podešavanja';

  @override
  String get storeFinding => 'Traže se prodavnice u blizini';

  @override
  String storeNoNameMatch(String distance) {
    return 'Nema prodavnice s tim nazivom u krugu od $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Nema poznate prodavnice u krugu od $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'U blizini nema prodavnice iz ranijih poseta.';

  @override
  String get productReadFailed => 'Nije moguće učitati proizvode.';

  @override
  String get productScan => 'Skeniraj proizvod';

  @override
  String get productUnknown =>
      'Ovaj proizvod još niko nije zabeležio. Skenirajte njegov cenovnik na kartici Skeniraj da dodate prvu cenu.';

  @override
  String get productLookupFailed =>
      'Nije moguće potražiti proizvod. Proverite signal.';

  @override
  String get productLookingUp => 'Traženje...';

  @override
  String get productTitle => 'Proizvodi';

  @override
  String get productTrends => 'Trendovi';

  @override
  String get productSearch => 'Naziv proizvoda ili UPC';

  @override
  String get productNoneFound => 'Nema pronađenih proizvoda.';

  @override
  String get productLoadMore => 'Učitaj još';

  @override
  String get productListUpdating => 'Ažurira se lista proizvoda na telefonu...';

  @override
  String get productListMissing => 'Lista proizvoda još nije na ovom telefonu.';

  @override
  String get productListProgress => 'Ažuriranje liste proizvoda';

  @override
  String productListFailed(String error) {
    return 'Nije moguće ažurirati listu proizvoda. $error';
  }

  @override
  String get trendReadPricesFailed => 'Nije moguće učitati cene.';

  @override
  String get trendReadFailed => 'Nije moguće učitati kretanje cena.';

  @override
  String get trendTitle => 'Cene';

  @override
  String get trendNoPrices =>
      'Za ovaj proizvod još nema zabeleženih cena. Skenirajte njegov cenovnik na kartici Skeniraj da dodate prvu.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · uobičajena cena';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency po $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Raspon od $low do $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cena',
      few: '$count cene',
      one: '$count cena',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores prodavnica',
      few: '$stores prodavnice',
      one: '$stores prodavnice',
    );
    return '$_temp0 iz $_temp1, poslednja $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zasad samo $count cena, pa budite oprezni.',
      few: 'Zasad samo $count cene, pa budite oprezni.',
      one: 'Zasad samo $count cena, pa možda nije tipična.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ove cene su stare $days dana.',
      few: 'Ove cene su stare $days dana.',
      one: 'Ove cene su stare $days dan.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cena',
      few: '$count cene',
      one: '$count cena',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Po regionima, po $unit';
  }

  @override
  String get trendWholeCountry => 'Cela zemlja';

  @override
  String get trendNoPricesHere => 'Ovde još nema cena.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Za trend su potrebne cene iz dva različita meseca. Zasad postoji samo $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Medijalna cena po $unit po mesecima, od $first do $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cena',
      few: '$count cene',
      one: '$count cena',
    );
    return '$_temp0 · pakovanje $size $unit';
  }

  @override
  String get trendPackSmaller => 'Pakovanje se smanjilo.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area tokom vremena, po $unit';
  }

  @override
  String get trendMineFailed => 'Nije moguće učitati vaše cene.';

  @override
  String get trendNothingToCompare =>
      'Još nema šta da se uporedi. Proizvod se pojavljuje ovde kada ima cene iz dva različita meseca.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Srednja promena jedinične cene za $count skeniranih proizvoda',
      few: 'Srednja promena jedinične cene za $count skenirana proizvoda',
      one: 'Srednja promena jedinične cene za $count skenirani proizvod',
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
    return '$first do $latest $currency po $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first do $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skeniranja',
      few: '$count skeniranja',
      one: '$count skeniranje',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skeniranja na ovom telefonu još nije uračunato.',
      few: '$count skeniranja na ovom telefonu još nisu uračunata.',
      one: '$count skeniranje na ovom telefonu još nije uračunato.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Još nema sesija skeniranja.';

  @override
  String get sessionLoadMore => 'Učitaj još';

  @override
  String get sentFilterTooltip => 'Filtriraj po statusu';

  @override
  String get sentFilterAll => 'Sve';

  @override
  String get sentLegend => 'Legenda';

  @override
  String get sentNothing => 'Još ništa nije poslato.';

  @override
  String get sentLoadMore => 'Učitaj još';

  @override
  String get scanTitle => 'Skenirajte barkod';

  @override
  String get scanBadRead => 'Barkod nije pravilno pročitan. Pokušavajte dalje.';

  @override
  String get scanShopCode =>
      'To je interni kod prodavnice, a ne barkod proizvoda.';

  @override
  String get scanHold => 'Držite barkod unutar okvira.';

  @override
  String get scanSkip => 'Preskoči';

  @override
  String get scanNoCamera =>
      'Kamera nije dostupna. Dozvolite pristup u podešavanjima aplikacije.';

  @override
  String get scanTorch => 'Lampa';

  @override
  String get awardNoLevel => 'Još nema nivoa';

  @override
  String get awardProgressLabel => 'Napredak do sledećeg nivoa';

  @override
  String get awardTop => 'Dostigli ste najviši nivo.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target skeniranja',
      few: '$target skeniranja',
      one: '$target skeniranja',
    );
    return '$scans od $_temp0. Još $remaining do nivoa $level.';
  }

  @override
  String get awardEarned => 'Osvojeno';

  @override
  String get awardNotEarned => 'Još nije osvojeno';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skeniranja',
      few: '$count skeniranja',
      one: '$count skeniranje',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Posmatrač izloga';

  @override
  String get awardBargainHunter => 'Lovac na popuste';

  @override
  String get awardPriceSleuth => 'Detektiv za cene';

  @override
  String get awardMarketWatcher => 'Posmatrač tržišta';

  @override
  String get awardInflationOracle => 'Prorok inflacije';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Niz od $count nedelja',
      few: 'Niz od $count nedelje',
      one: 'Niz od $count nedelje',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Napredak do nedeljnog cilja';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nedeljni cilj ispunjen: $count skeniranja.',
      few: 'Nedeljni cilj ispunjen: $count skeniranja.',
      one: 'Nedeljni cilj ispunjen: $count skeniranje.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal skeniranja',
      few: '$goal skeniranja',
      one: '$goal skeniranja',
    );
    return '$done od $_temp0 ove nedelje.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Test verzija: server $server';
  }

  @override
  String get meServerLocal => 'Lokalni';

  @override
  String get meServerProduction => 'Produkcioni';

  @override
  String get meServerAddressInvalid =>
      'Adresa servera u ovoj verziji nije ispravna.';

  @override
  String get meServerAddressInsecure =>
      'Ovoj verziji je potrebna bezbedna (https) adresa servera.';

  @override
  String get serverPhotoPurged =>
      'Fotografija je uklonjena pre nego što je pročitana. Unesite podatke i pošaljite ponovo.';

  @override
  String get serverGaveUp =>
      'Ova cena nije mogla da se pročita. Ispravite je i pošaljite ponovo.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Barkod na cenovniku pripada drugom proizvodu.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'U ovom lancu barkod sa cenovnika već se koristi za drugi proizvod.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'U ovoj prodavnici barkod sa cenovnika već se koristi za drugi proizvod.';

  @override
  String get serverNoBarcode =>
      'Nijedan barkod nije skeniran niti pročitan sa fotografije.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Barkod na cenovniku ($tag) i na proizvodu ($product) se razlikuju. Koji je ispravan?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code nije ispravan barkod.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code nije barkod proizvoda. Skenirajte onaj na proizvodu.';
  }

  @override
  String get serverNoPrice => 'Cena nije uneta niti pročitana sa cenovnika.';

  @override
  String get serverPriceNotPositive => 'Cena mora biti veća od 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Uneta cena $typed razlikuje se od cene na cenovniku, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Valuta nije uneta niti pročitana sa cenovnika.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency nije poznat kod valute.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Valuta je $currency, ali su cene u ovoj prodavnici u $local.';
  }

  @override
  String get serverNeedsName => 'Novom proizvodu treba naziv.';

  @override
  String get serverNeedsSize => 'Novom proizvodu treba veličina.';

  @override
  String get serverSizeNotPositive => 'Veličina mora biti veća od 0.';

  @override
  String get serverNeedsUnit => 'Novom proizvodu treba jedinica.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'po kilogramu',
      'litre': 'po litru',
      'piece': 'po komadu',
      'other': 'po jedinici',
    });
    return 'Ovo je daleko od uobičajene cene od oko $median $currency $_temp0. Proverite je i pošaljite ponovo ako je tačna.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'po kilogramu',
      'litre': 'po litru',
      'piece': 'po komadu',
      'other': 'po jedinici',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'po kilogramu',
      'litre': 'po litru',
      'piece': 'po komadu',
      'other': 'po jedinici',
    });
    return 'Jedinična cena na cenovniku je $_temp0, a veličina se meri $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'po kilogramu',
      'litre': 'po litru',
      'piece': 'po komadu',
      'other': 'po jedinici',
    });
    return 'Cena podeljena veličinom je $actual $_temp0, a na cenovniku piše $printed.';
  }

  @override
  String get meLanguage => 'Jezik';

  @override
  String get camWhere => 'Gde ste?';

  @override
  String get camStripStore => 'Radnja';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Provera';

  @override
  String get meAutoVerify => 'Automatska potvrda';

  @override
  String get meAutoVerifyDetail =>
      'Isključeno: proveravate svaku cenu pre čuvanja. Uključeno: jasno pročitane cene čuvaju se bez pitanja; sve nejasno i dalje čeka vas.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sačuvano je $count cena',
      few: 'Sačuvane su $count cene',
      one: 'Sačuvana je $count cena',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Potrebno je ažuriranje';

  @override
  String get updateBody =>
      'Ova verzija aplikacije je prestara za najnovije cene. Ažurirajte je.';

  @override
  String get updateButton => 'Ažuriraj';

  @override
  String get updateCheckAgain => 'Proveri ponovo';

  @override
  String get updateOffer => 'Dostupna je novija verzija aplikacije.';

  @override
  String get updateLater => 'Kasnije';

  @override
  String get meSimulateOldApp => 'Prikaži ekran za ažuriranje';

  @override
  String get trendsFailed => 'Nije moguće učitati trendove.';

  @override
  String get trendsIndexTitle => 'Koliko su cene porasle?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Upoređenih meseci: $months';
  }

  @override
  String get trendsYear => '12 meseci';

  @override
  String get trendsEverything => 'Sve';

  @override
  String get trendsAllProducts => 'Svi proizvodi';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Prvi mesec je 100. Dodirnite liniju da vidite mesec.';

  @override
  String get trendsMoversTitle => 'Najveće promene za godinu dana';

  @override
  String get trendsRose => 'Najbrže poskupljuju';

  @override
  String get trendsFell => 'Najbrže pojeftinjuju';

  @override
  String get trendsNoFallers => 'Nijedna cena nije pala.';

  @override
  String get trendsShrinkTitle => 'Manja pakovanja';

  @override
  String trendsShrinkCount(int count) {
    return 'Proizvodi koji su se ove godine smanjili: $count';
  }

  @override
  String get trendsShrinkNone => 'Nisu pronađena manja pakovanja.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Cena na polici $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change po $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Prodavnice: $count';
  }

  @override
  String get trendsShowAll => 'Prikaži sve';

  @override
  String get trendsChainsTitle => 'Koji lanci su jeftiniji?';

  @override
  String get trendsChainsHint =>
      'U poređenju sa uobičajenom cenom istih proizvoda, poslednjih 6 meseci.';

  @override
  String trendsCheaper(String size) {
    return '$size jeftinije';
  }

  @override
  String trendsDearer(String size) {
    return '$size skuplje';
  }

  @override
  String get trendsTypical => 'Uobičajeno';

  @override
  String get trendsSalesTitle => 'Koliko često je na popustu?';

  @override
  String get trendsNotEnough =>
      'Još nema dovoljno cena za ovaj grafikon. Dodajte još.';

  @override
  String get trendsMine => 'Moja skeniranja';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Cene: $prices · Proizvodi: $products · Prodavnice: $stores';
  }

  @override
  String get catDairy => 'Mlečni proizvodi';

  @override
  String get catBakery => 'Pekarski proizvodi';

  @override
  String get catMeat => 'Meso i riba';

  @override
  String get catPantry => 'Osnovne namirnice';

  @override
  String get catFrozen => 'Smrznuto';

  @override
  String get catDrinks => 'Pića';

  @override
  String get catSnacks => 'Grickalice';

  @override
  String get catHousehold => 'Domaćinstvo';

  @override
  String get catPersonal => 'Lična nega';

  @override
  String get catBaby => 'Bebe i ljubimci';

  @override
  String get catOther => 'Ostalo';

  @override
  String get meDistanceUnits => 'Jedinice udaljenosti';

  @override
  String get meKilometres => 'Kilometri';

  @override
  String get meMiles => 'Milje';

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
    return 'Sve je gotovo. $saved.';
  }

  @override
  String get checkBackToScan => 'Nazad na skeniranje';

  @override
  String get goalTitle => 'Naš cilj';

  @override
  String get goalOpenHeading =>
      'Otvorena evidencija o tome koliko stvari zaista koštaju';

  @override
  String get goalOpenBody =>
      'Price Scout postoji da zajedničkim snagama napravi evidenciju stvarnih cena sa polica, koje prikupljaju ljudi poput vas, etiketu po etiketu. Nezavisan je od bilo koje vlade ili kompanije.';

  @override
  String get goalIndependentBody =>
      'Zvanični podaci o inflaciji dolaze od vlada i velikih organizacija i mogu da kasne, budu uprosečeni ili teško proverljivi. Smatramo da svako treba da vidi šta se sa cenama zaista dešava.';

  @override
  String get goalHowHeading => 'Kako radi';

  @override
  String get goalHowBody =>
      'Svaka skenirana cena dodaje mali deo zajedničkoj slici. Vremenom ti delovi pokazuju kako se menja cena istog proizvoda, od prodavnice do prodavnice i iz meseca u mesec.';

  @override
  String get goalAheadHeading => 'Kuda idemo';

  @override
  String get goalAheadWorld => 'Prikupljati cene iz celog sveta.';

  @override
  String get goalAheadCompare =>
      'Porediti proizvode iste kompanije među regionima i zemljama.';

  @override
  String get goalAheadMonitor =>
      'Pratiti inflaciju i skriveno smanjivanje pakovanja kroz vreme, alatima koje svako može da koristi.';

  @override
  String get goalClosing =>
      'Želimo da o vama prikupljamo što manje podataka. U odeljku o privatnosti piše tačno šta čuvamo.';

  @override
  String get storeTagBarcode => 'Na cenovnicima je barkod proizvoda';

  @override
  String get detailTitle => 'Detalji o proizvodu';

  @override
  String get detailBrand => 'Brend';

  @override
  String get detailBarcode => 'Bar-kod';

  @override
  String get detailShopCode => 'Šifra prodavnice';

  @override
  String get detailGrade => 'Klasa';

  @override
  String get detailLowest => 'Najniža';

  @override
  String get detailHighest => 'Najviša';

  @override
  String get detailLatest => 'Poslednja cena';

  @override
  String get detailStores => 'Prodavnice';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Oko $price $currency za $size';
  }

  @override
  String get detailRegularOnly =>
      'Redovne cene iz poslednjih 180 dana. Akcijske cene i cene sa karticom se ne računaju.';

  @override
  String detailSince(String change, String month) {
    return '$change od: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Pregledane su vaše poslednje sačuvane cene: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Jedinična cena na etiketi: $price';
  }

  @override
  String get storeWhichOne => 'U kojoj ste prodavnici?';

  @override
  String get storeNoneOfThese => 'Nijedna od ovih';

  @override
  String get offlineBanner =>
      'Nema veze. Skeniranja se čuvaju i šalju kasnije.';

  @override
  String offlineWaiting(int count) {
    return 'Čeka na slanje: $count';
  }

  @override
  String get meDebugging => 'Otklanjanje grešaka';

  @override
  String get meDebuggingDetail =>
      'Dodatne alatke za ispitivanje problema sa aplikacijom.';

  @override
  String get fixSavePhoto => 'Sačuvaj fotografiju na telefon';

  @override
  String get fixPhotoSaved => 'Fotografija je sačuvana u Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Fotografija nije mogla da se sačuva.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency za $size';
  }

  @override
  String get messagesTitle => 'Poruke';

  @override
  String get messagesIntro =>
      'Napišite nam o problemu ili ideji. Naši odgovori se pojavljuju ovde. Aplikacija traži odgovore pri pokretanju i jednom na sat dok je otvorena.';

  @override
  String get messagesEmpty => 'Još nema poruka.';

  @override
  String get messagesHint => 'Vaša poruka';

  @override
  String get messagesSend => 'Pošalji';

  @override
  String get messagesYou => 'Vi';

  @override
  String get messagesNew => 'Novo';

  @override
  String get messagesLimited =>
      'Danas ste poslali mnogo poruka. Sačekajte odgovor.';

  @override
  String get messagesSendFailed =>
      'Poruka nije poslata. Proverite vezu i pokušajte ponovo.';

  @override
  String get privacyMessagesHeading => 'Poruke nama';

  @override
  String get privacyMessagesBody =>
      'Ako nam pišete sa ekrana Profil, čuvamo vašu poruku i naš odgovor zajedno sa vašim nasumičnim ID-jem, da bismo mogli da vam odgovorimo. Ne unosite u poruku svoje ime, kontakt podatke ni išta privatno. Samo mi možemo da ih čitamo; nikada se ne prikazuju drugim ljudima. Čuvamo ih dok ne obrišete svoje podatke.';
}
