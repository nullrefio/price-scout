// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get commonCancel => 'Ακύρωση';

  @override
  String get commonDiscard => 'Απόρριψη';

  @override
  String get commonKeep => 'Διατήρηση';

  @override
  String get commonDone => 'Τέλος';

  @override
  String get commonTryAgain => 'Ξανά';

  @override
  String get commonVerify => 'Επιβεβαίωση';

  @override
  String get commonEdit => 'Διόρθωση';

  @override
  String get commonChange => 'Αλλαγή';

  @override
  String get commonGotIt => 'Εντάξει';

  @override
  String get commonTakePhoto => 'Σάρωση τιμής';

  @override
  String get fixNoTagNumber =>
      'Δεν διαβάστηκε αριθμός barcode από την ετικέτα.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Ο αριθμός $code στην ετικέτα δεν είναι πλήρες barcode, γι’ αυτό δεν χρησιμοποιείται.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Ο αριθμός $code στην ετικέτα είναι του καταστήματος, όχι barcode προϊόντος.';
  }

  @override
  String get fixCouldNotDiscard => 'Δεν ήταν δυνατή η απόρριψη.';

  @override
  String get fixCouldNotRead => 'Δεν ήταν δυνατή η φόρτωση αυτής της τιμής.';

  @override
  String get fixScanTitle => 'Σαρώστε το barcode του προϊόντος';

  @override
  String fixUseShelfCode(String code) {
    return 'Ίδιος με της ετικέτας: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Τα barcode στην ετικέτα και στο προϊόν διαφέρουν. Ποιο είναι το σωστό;';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Ετικέτα: $tag\nΠροϊόν: $product';
  }

  @override
  String get fixUseTagCode => 'Κωδικός ετικέτας';

  @override
  String get fixUseProductCode => 'Κωδικός προϊόντος';

  @override
  String get fixDecodedFromPhoto => 'Διαβάστηκε από τη φωτογραφία';

  @override
  String get fixReadFromDigits => 'Διαβάστηκε από τα τυπωμένα ψηφία';

  @override
  String get fixFromTag => 'Από την ετικέτα';

  @override
  String get fixCopiedFromShelf => 'Αντιγράφηκε από την ετικέτα';

  @override
  String get fixScannedFromProduct => 'Σαρώθηκε από το προϊόν';

  @override
  String get fixScanToVerify =>
      'Σαρώστε το barcode του προϊόντος για να επιβεβαιώσετε την τιμή.';

  @override
  String get fixAlreadySent => 'Αυτή η τιμή έχει ήδη σταλεί.';

  @override
  String get fixCouldNotSave => 'Δεν ήταν δυνατή η αποθήκευση.';

  @override
  String get fixTitleVerify => 'Επιβεβαίωση τιμής';

  @override
  String get fixTitleEditBarcodes => 'Διόρθωση barcode';

  @override
  String fixNextOf(int total, int position) {
    return 'Επόμενη: $position από $total';
  }

  @override
  String get fixSaveChanges => 'Αποθήκευση';

  @override
  String get fixPhotoLabel => 'Φωτογραφία ετικέτας ραφιού';

  @override
  String get fixPhotoError => 'Η φωτογραφία δεν μπορεί να εμφανιστεί.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πεδία για έλεγχο',
      one: '1 πεδίο για έλεγχο',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Αυτή η τιμή δεν μπορεί πια να αλλάξει.';

  @override
  String fixPhotoTaken(String time) {
    return 'Λήψη φωτογραφίας: $time';
  }

  @override
  String get fixShelfCodeLabel => 'Barcode στην ετικέτα';

  @override
  String get fixProductBarcodeLabel => 'Barcode στο προϊόν';

  @override
  String get fixBarcodesMatch =>
      'Τα barcode ετικέτας και συσκευασίας ταιριάζουν';

  @override
  String get fixNoProductCode =>
      'Δεν διαβάστηκε barcode προϊόντος. Σαρώστε αυτό που είναι πάνω στο προϊόν.';

  @override
  String get fixScanProductButton => 'Σάρωση προϊόντος';

  @override
  String get fixCardLabelPhoto => 'Φωτό ετικέτας';

  @override
  String get chipWaiting => 'Αναμονή αποστολής';

  @override
  String get chipUploading => 'Αποστέλλεται';

  @override
  String get chipUploadRefused => 'Η αποστολή απορρίφθηκε';

  @override
  String get modelStatusUnknown => 'Άγνωστη';

  @override
  String get modelStatusPending => 'Σε επεξεργασία';

  @override
  String get modelStatusAccepted => 'Έγινε δεκτή';

  @override
  String get modelStatusNeedsReview => 'Λείπουν στοιχεία';

  @override
  String get modelStatusRejected => 'Απορρίφθηκε';

  @override
  String get modelStatusAwaitingVerification => 'Έτοιμη για επιβεβαίωση';

  @override
  String get modelPriceTypeUnknown => 'Άγνωστη';

  @override
  String get modelPriceTypeRegular => 'Κανονική';

  @override
  String get modelPriceTypePromotion => 'Προσφορά';

  @override
  String get modelPriceTypeLoyalty => 'Με κάρτα μέλους';

  @override
  String tagSale(String now, String regular) {
    return 'Προσφορά: $now (κανονικά $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Ημερομηνία στην ετικέτα: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Προσφορά: $count τεμ. με $total ($each το ένα). Η τιμή για ένα μόνο του μπορεί να είναι υψηλότερη.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Η τιμή ισχύει έως $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Η ετικέτα γράφει: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Ίσως αυτό το barcode: $code';
  }

  @override
  String get tagUseThisCode => 'Χρήση αυτού του barcode';

  @override
  String get tagDiffers =>
      'Αυτό το barcode διαφέρει από τον αριθμό στην ετικέτα.';

  @override
  String tagProbably(String name) {
    return 'Πιθανόν: $name';
  }

  @override
  String get tagUseThis => 'Χρήση';

  @override
  String get entryMarkConfident => 'Διαβάστηκε από τη φωτογραφία';

  @override
  String get entryMarkCheck => 'Ελέγξτε';

  @override
  String get entryMarkNotRead => 'Δεν διαβάστηκε';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Ελέγξτε. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Δεν διαβάστηκε. $note';
  }

  @override
  String get entryAddDeposit => 'Προσθήκη εγγύησης';

  @override
  String get entryDeposit => 'Εγγύηση';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Στο ταμείο: $total $currency';
  }

  @override
  String get entryPrice => 'Τιμή';

  @override
  String get entryCurrency => 'Νόμισμα';

  @override
  String get entryUnitPrice => 'Τιμή μονάδας στην ετικέτα (προαιρετικό)';

  @override
  String get entryProductName => 'Όνομα προϊόντος';

  @override
  String get entryRequired => 'Υποχρεωτικό';

  @override
  String get entryEnglishName => 'Αγγλικό όνομα';

  @override
  String get entryEnglishNameOptional => 'Αγγλικό όνομα (προαιρετικό)';

  @override
  String get entryBrand => 'Μάρκα (προαιρετικό)';

  @override
  String get entrySize => 'Μέγεθος';

  @override
  String get entryUnit => 'Μονάδα';

  @override
  String get entryBadBarcode =>
      'Μη έγκυρο barcode. Ελέγξτε τα ψηφία ή αδειάστε το πεδίο.';

  @override
  String get entryShopCode =>
      'Αυτός είναι εσωτερικός κωδικός του καταστήματος, όχι barcode προϊόντος. Σαρώστε αυτό που είναι πάνω στο προϊόν.';

  @override
  String get entryUnknownCurrency => 'Άγνωστος κωδικός';

  @override
  String get entryEnterPrice => 'Συμπληρώστε την τιμή';

  @override
  String entryNoDecimals(String currency) {
    return 'Το $currency δεν έχει δεκαδικά. Πληκτρολογήστε μόνο ψηφία.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Πληκτρολογήστε τιμή με έως $decimals δεκαδικά',
      one: 'Πληκτρολογήστε τιμή με έως 1 δεκαδικό',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Γράψτε την εγγύηση όπως είναι τυπωμένη';

  @override
  String get entryEnterSize => 'Συμπληρώστε το μέγεθος';

  @override
  String get entryDigitsOnly => 'Μόνο ψηφία, χωρίς διαχωριστικά χιλιάδων';

  @override
  String get entryPickUnit => 'Επιλέξτε μονάδα';

  @override
  String get entryUnitPriceAsPrinted =>
      'Γράψτε την τιμή μονάδας όπως είναι τυπωμένη';

  @override
  String get camStepStore => 'Επιλέξτε κατάστημα';

  @override
  String get camStepPhotograph => 'Σαρώστε τις ετικέτες';

  @override
  String get camStepCheck => 'Ελέγξτε τις τιμές';

  @override
  String get camChooseFromGallery => 'Επιλογή από τη συλλογή';

  @override
  String get camCheckLink => 'Έλεγχος →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count δεν στάλθηκαν',
      one: '$count δεν στάλθηκε',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Δεν ήταν δυνατό το άνοιγμα της συλλογής.';

  @override
  String get camNotAPicture => 'Το αρχείο δεν μπόρεσε να διαβαστεί ως εικόνα.';

  @override
  String get camCameraUnavailable =>
      'Δεν ήταν δυνατή η χρήση της κάμερας. Ελέγξτε την άδειά της στις ρυθμίσεις.';

  @override
  String get camPhotoFailed => 'Δεν ήταν δυνατή η λήψη της φωτογραφίας.';

  @override
  String get camSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση στο τηλέφωνο. Ελέγξτε τον ελεύθερο χώρο.';

  @override
  String get camAlreadySent => 'Αυτή έχει ήδη σταλεί.';

  @override
  String get camHintPoint =>
      'Στοχεύστε τις ετικέτες τιμών και πατήστε Σάρωση τιμής.';

  @override
  String get camHintShelf =>
      'Μία ετικέτα ή ολόκληρο ράφι, γίνεται και με τους δύο τρόπους.';

  @override
  String get camHintDone =>
      'Πατήστε Τέλος όταν τελειώσετε και μετά ελέγξτε τις τιμές.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count φωτογραφίες',
      one: '1 φωτογραφία',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Συλλογή';

  @override
  String get camUndoLast => 'Αναίρεση';

  @override
  String get checkTitle => 'Έλεγχος τιμών';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count τιμές για έλεγχο',
      one: '1 τιμή για έλεγχο',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ακόμη αποστέλλονται.',
      one: '$count ακόμη αποστέλλεται.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Η επιβεβαίωση απέτυχε, τραβήξτε προς τα κάτω και δοκιμάστε ξανά:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Η επιβεβαίωση απέτυχε:\n$names';
  }

  @override
  String get checkNoPrice => 'Χωρίς τιμή';

  @override
  String get checkNeedsBarcode => 'Χρειάζεται barcode προϊόντος';

  @override
  String get checkBarcodesDiffer => 'Τα barcode διαφέρουν';

  @override
  String get checkNeedsLook => 'Θέλει έλεγχο';

  @override
  String checkProcessingHeading(int count) {
    return 'Όχι ακόμη έτοιμα ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Λήψη φωτογραφίας: $time';
  }

  @override
  String get checkPhotoSending =>
      'Αποστέλλεται. Θα ελέγξετε την τιμή αργότερα.';

  @override
  String get checkPhotoProcessing =>
      'Σε επεξεργασία. Θα ελέγξετε την τιμή αργότερα.';

  @override
  String get checkNothing =>
      'Δεν υπάρχει ακόμη κάτι για έλεγχο. Οι φωτογραφίες διαβάζονται μετά την αποστολή τους. Τραβήξτε προς τα κάτω για ανανέωση.';

  @override
  String checkNeedHeading(int count) {
    return 'Θέλουν έλεγχο ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Απόκλιση τιμής ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Δεν ταιριάζει με την τιμή μονάδας της ετικέτας';

  @override
  String get checkDismissAll => 'Απόρριψη όλων';

  @override
  String checkDismissTitle(int count) {
    return 'Απόρριψη όλων ($count);';
  }

  @override
  String get checkDismissMessage =>
      'Τίποτα από αυτά δεν έχει καταχωριστεί. Η απόρριψη διαγράφει οριστικά αυτές τις τιμές και τις φωτογραφίες τους.';

  @override
  String checkDismissFailed(String names) {
    return 'Δεν ήταν δυνατή η απόρριψη:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Έτοιμες ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Δείτε $count';
  }

  @override
  String get checkAcceptAll => 'Αποδοχή όλων';

  @override
  String checkAcceptAllCount(int count) {
    return 'Αποδοχή όλων ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Κάθε μία θέλει πρώτα έλεγχο: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Δεκτές: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count θέλουν έλεγχο',
      one: '$count θέλει έλεγχο',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count απέτυχαν',
      one: '$count απέτυχε',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αποδοχή $count τιμών;',
      one: 'Αποδοχή 1 τιμής;',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μένουν στη λίστα: $why.',
      one: '$count μένει στη λίστα: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Αποδοχή $count';
  }

  @override
  String get checkDiscardTitle => 'Απόρριψη αυτής της τιμής;';

  @override
  String get checkDiscardMessage =>
      'Δεν έχει καταγραφεί. Με την απόρριψη αφαιρούνται οριστικά η τιμή και η φωτογραφία της.';

  @override
  String get checkFlagNotReady => 'δεν είναι έτοιμη';

  @override
  String get checkFlagProductBarcode => 'χρειάζεται barcode προϊόντος';

  @override
  String get checkFlagBarcodesDiffer => 'τα barcode διαφέρουν';

  @override
  String get checkFlagNoPrice => 'χωρίς τιμή';

  @override
  String get checkFlagNoCurrency => 'χωρίς νόμισμα';

  @override
  String get checkFlagNoName => 'χωρίς όνομα';

  @override
  String get checkFlagNoSize => 'χωρίς μέγεθος';

  @override
  String get checkFlagPrice => 'έλεγχος τιμής';

  @override
  String get checkFlagCurrency => 'έλεγχος νομίσματος';

  @override
  String get checkFlagDeposit => 'έλεγχος εγγύησης';

  @override
  String get checkFlagSize => 'έλεγχος μεγέθους';

  @override
  String get checkFlagUnit => 'έλεγχος μονάδας';

  @override
  String get checkFlagName => 'έλεγχος ονόματος';

  @override
  String get checkFlagSaleDate => 'έλεγχος ημερομηνίας προσφοράς';

  @override
  String get checkFlagReview => 'ελέγξτε';

  @override
  String get historyTitle => 'Ιστορικό';

  @override
  String get historyFilterToCheck => 'Για έλεγχο';

  @override
  String get historyFilterInProgress => 'Σε εξέλιξη';

  @override
  String get historyFilterProblems => 'Προβλήματα';

  @override
  String get historyFilterAll => 'Όλες';

  @override
  String get historyReadFailed => 'Δεν ήταν δυνατή η ανάγνωση των τιμών σας.';

  @override
  String get historyDiscardMessage =>
      'Δεν έχει σταλεί ακόμη. Η απόρριψη τη διαγράφει μαζί με τη φωτογραφία οριστικά από αυτό το τηλέφωνο.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count αποθηκευμένες τιμές σε αυτό το τηλέφωνο δεν μπόρεσαν να διαβαστούν.',
      one:
          '$count αποθηκευμένη τιμή σε αυτό το τηλέφωνο δεν μπόρεσε να διαβαστεί.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Για έλεγχο ($count)';
  }

  @override
  String get historyYourPrices => 'Οι τιμές σας';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count προβλήματα',
      one: '1 πρόβλημα',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σε εξέλιξη',
      one: '$count σε εξέλιξη',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Δεν υπάρχει ακόμη τίποτα εδώ.';

  @override
  String get historyLoadMore => 'Περισσότερα';

  @override
  String get historyFilterTooltip => 'Φίλτρο κατάστασης';

  @override
  String get historyLabelPhoto => 'Φωτό ετικέτας';

  @override
  String get historyRetryNow => 'Ξανά τώρα';

  @override
  String get netBadSignIn => 'Η σύνδεση απέτυχε. Δοκιμάστε ξανά σε ένα λεπτό.';

  @override
  String get netUnexpectedReply =>
      'Κάτι πήγε στραβά. Δοκιμάστε ξανά σε ένα λεπτό.';

  @override
  String get netTimeout => 'Πήρε πολλή ώρα. Δοκιμάστε ξανά.';

  @override
  String get netUnreachable =>
      'Δεν έγινε σύνδεση. Ελέγξτε το σήμα και δοκιμάστε ξανά.';

  @override
  String get netRequestFailed =>
      'Κάτι πήγε στραβά. Δοκιμάστε ξανά σε ένα λεπτό.';

  @override
  String get netServerProblem =>
      'Κάτι πήγε στραβά. Δοκιμάστε ξανά σε ένα λεπτό.';

  @override
  String get netPhotoMissing => 'Λείπει η φωτογραφία αυτής της τιμής.';

  @override
  String get netUploadFailed => 'Η αποστολή απέτυχε.';

  @override
  String get netCatalogFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της λίστας προϊόντων.';

  @override
  String get netLocationOff => 'Η τοποθεσία είναι απενεργοποιημένη.';

  @override
  String get netLocationNeeded =>
      'Χρειάζεται άδεια τοποθεσίας για να βρεθεί το κατάστημα όπου βρίσκεστε.';

  @override
  String get netLocationBlocked =>
      'Η άδεια τοποθεσίας είναι αποκλεισμένη. Επιτρέψτε την στις ρυθμίσεις της εφαρμογής.';

  @override
  String get netLocationApproximate =>
      'Επιτρέπεται μόνο η κατά προσέγγιση τοποθεσία. Ενεργοποιήστε την ακριβή τοποθεσία στις ρυθμίσεις της εφαρμογής.';

  @override
  String get netLocationNoFix =>
      'Δεν ήταν δυνατός ο εντοπισμός της θέσης σας. Πλησιάστε σε παράθυρο και δοκιμάστε ξανά.';

  @override
  String get listUnnamedItem => 'Είδος χωρίς όνομα';

  @override
  String get listLoading => 'Φόρτωση';

  @override
  String get listRetry => 'Ξανά';

  @override
  String get listNavAdd => 'Σάρωση';

  @override
  String get listNavProducts => 'Προϊόντα';

  @override
  String get listNavMe => 'Προφίλ';

  @override
  String get listNavInfo => 'Πληροφορίες';

  @override
  String get infoTitle => 'Πώς λειτουργεί';

  @override
  String get infoStepsHeading => 'Σάρωση τιμών βήμα βήμα';

  @override
  String infoStep1(String scanTab) {
    return 'Ανοίξτε την καρτέλα «$scanTab» και επιλέξτε το κατάστημα όπου βρίσκεστε. Επιλέγετε πάντα το κατάστημα, ώστε οι τιμές να καταχωρούνται στο σωστό μέρος.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Πατήστε «$scanTags» και φωτογραφίστε τις ετικέτες τιμών. Βγάλτε όσες φωτογραφίες θέλετε και μετά πατήστε «$done».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Ελέγξτε τις τιμές. Πατήστε «$verify» για να δείτε μία τιμή ή «$acceptAll» όταν όλες οι τιμές διαβάζονται καθαρά.';
  }

  @override
  String get infoTagHeading => 'Μία ετικέτα τιμής';

  @override
  String get infoTagBody =>
      'Γεμίστε το κάδρο με την ετικέτα, ώστε η τιμή και ο γραμμωτός κώδικας να είναι καθαρά. Τα καταστήματα που εμφανίζονται στη λίστα με το σύμβολο γραμμωτού κώδικα τυπώνουν τον γραμμωτό κώδικα (UPC) του προϊόντος στην ετικέτα τιμής. Σε αυτά η ετικέτα από μόνη της έχει όλα όσα χρειάζονται και δεν χρειάζεται να συμπεριλάβετε το προϊόν. Στα υπόλοιπα συμπεριλάβετε και το προϊόν ώστε να φαίνεται ο δικός του κώδικας.';

  @override
  String get infoShelfHeading => 'Πολλές ετικέτες τιμών';

  @override
  String get infoShelfBody =>
      'Φωτογραφίστε ολόκληρο το ράφι μονομιάς. Κάθε ετικέτα γίνεται ξεχωριστή τιμή. Απομακρυνθείτε μέχρι να χωρούν όλες οι ετικέτες και κρατήστε σταθερό το κινητό.';

  @override
  String get infoBarcodeHeading => 'Σάρωση γραμμωτού κώδικα';

  @override
  String get infoBarcodeBody =>
      'Χρειάζεται μόνο σε καταστήματα χωρίς το σύμβολο γραμμωτού κώδικα, όπου η ετικέτα δεν έχει τον κώδικα του προϊόντος. Σαρώστε αυτόν της συσκευασίας και κρατήστε τον μέσα στο πλαίσιο.';

  @override
  String get infoTipsHeading => 'Καλό είναι να ξέρετε';

  @override
  String get infoTip1 =>
      'Οι φωτογραφίες μένουν στο κινητό σας και στέλνονται όταν υπάρχει σύνδεση.';

  @override
  String get infoTip2 => 'Οι ασαφείς τιμές αφήνονται σε εσάς για έλεγχο.';

  @override
  String get utilUnderMinute => 'κάτω από 1 λ.';

  @override
  String utilMinutes(int minutes) {
    return '$minutes λ.';
  }

  @override
  String utilHours(int hours) {
    return '$hours ώ.';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours ώ. $minutes λ.';
  }

  @override
  String get privacyTitle => 'Απόρρητο και όροι';

  @override
  String get privacyWhoHeading => 'Ποιοι είστε';

  @override
  String get privacyWhoBody =>
      'Δεν ζητάμε το όνομα, το email ή τον αριθμό τηλεφώνου σας και δεν υπάρχει λογαριασμός για σύνδεση. Η εφαρμογή δίνει σε κάθε εγκατάσταση ένα τυχαίο αναγνωριστικό, ώστε ο διακομιστής να γνωρίζει ποιες σαρώσεις προήλθαν από την ίδια εφαρμογή. Η επανεγκατάσταση δημιουργεί νέο.';

  @override
  String get privacyKeepHeading => 'Τι διατηρούμε';

  @override
  String get privacyKeepBody =>
      'Για κάθε σάρωση: τα barcode, την τιμή και τα στοιχεία του προϊόντος, το κατάστημα, την ώρα και το τυχαίο αναγνωριστικό σας. Από αυτά ο διακομιστής ομαδοποιεί επίσης τις σαρώσεις σας σε συνεδρίες, επομένως διατηρεί σε ποια καταστήματα σάρωσε αυτό το αναγνωριστικό και πότε. Τα τεχνικά αρχεία καταγραφής καταγράφουν το αναγνωριστικό με κάθε αίτημα. Όταν ένα τηλέφωνο εγγράφεται για πρώτη φορά, ο διακομιστής καταγράφει και τη διεύθυνση διαδικτύου του, για να εντοπίζει μαζικές εγγραφές. Η διεύθυνση διαγράφεται μετά από 30 ημέρες, ή αμέσως όταν διαγράψεις τα δεδομένα σου.';

  @override
  String get privacyNoAdsHeading => 'Χωρίς διαφημίσεις, χωρίς παρακολούθηση';

  @override
  String get privacyNoAdsBody =>
      'Δεν υπάρχει διαφήμιση και δεν προσθέτουμε δικά μας εργαλεία ανάλυσης ή παρακολούθησης. Η εφαρμογή δεν διαβάζει ποτέ την τοποθεσία σας στο παρασκήνιο και σταματά να στέλνει σαρώσεις όσο δεν είναι ορατή.';

  @override
  String get privacyLocationHeading => 'Τοποθεσία';

  @override
  String get privacyLocationBody =>
      'Η τοποθεσία διαβάζεται μόνο ενώ χρησιμοποιείτε την εφαρμογή: όταν ανοίγετε την οθόνη σάρωσης τιμών, ξεκινάτε μια σάρωση ή επιλέγετε ή προσθέτετε ένα κατάστημα. Χρησιμοποιείται για να βρεθεί το κατάστημα όπου βρίσκεστε. Ο διακομιστής λαμβάνει τη θέση σας για να εμφανίσει τα κοντινά καταστήματα και, όταν προσθέτετε ένα κατάστημα, αποθηκεύεται ως η τοποθεσία του καταστήματος αυτού. Οι σαρώσεις αποθηκεύονται με το κατάστημα, όχι με τη θέση σας. Το τηλέφωνο θυμάται τα κοντινά καταστήματα, πού τα αναζητήσατε, καθώς και το κατάστημα που επιλέξατε τελευταία, μαζί με τη θέση σας εκείνη τη στιγμή.';

  @override
  String get privacyPhotosHeading => 'Φωτογραφίες';

  @override
  String get privacyPhotosBody =>
      'Μια φωτογραφία στέλνεται μόνο όταν το προϊόν δεν είναι ήδη γνωστό ή δεν έχετε επιβεβαιώσει τιμή. Ο διακομιστής αφαιρεί τα κρυφά στοιχεία της, όπως πού και πότε τραβήχτηκε, και τη διαγράφει μόλις επεξεργαστεί την ετικέτα. Ένας ωριαίος καθαρισμός διαγράφει κάθε φωτογραφία παλαιότερη της μίας ώρας. Μια φωτογραφία που περιμένει αποστολή μένει στο τηλέφωνο μέχρι να σταλεί ή να την απορρίψετε. Για να μπορείτε να ελέγξετε μια τιμή, το τηλέφωνο κρατά και ένα αντίγραφο μέχρι η τιμή να επαληθευτεί, να απορριφθεί ή να καταγραφεί, και όχι πάνω από 7 ημέρες. Για να διαβαστούν τα στοιχεία της ετικέτας, ο διακομιστής μπορεί να στείλει τη φωτογραφία σε εξωτερική υπηρεσία AI, που έχει δικούς της κανόνες διατήρησης. Φωτογραφίζετε ετικέτες και προϊόντα, όχι ανθρώπους.';

  @override
  String get privacyCompaniesHeading => 'Άλλες εταιρείες';

  @override
  String get privacyCompaniesBody =>
      'Τα barcode και το κείμενο διαβάζονται στο τηλέφωνό σας με το ML Kit της Google. Η Google συλλέγει από αυτό διαγνωστικά δεδομένα και δεδομένα χρήσης, όπως το μοντέλο του τηλεφώνου σας και το πόσο καλά απέδωσε, και μπορεί να τα στείλει όταν η εφαρμογή είναι κλειστή. Όταν προσθέτετε ένα κατάστημα, χρησιμοποιείται η αναζήτηση διευθύνσεων του ίδιου του τηλεφώνου σας, που παρέχεται από τον κατασκευαστή του ή την Google. Σε κατάστημα Walmart στις ΗΠΑ, το τηλέφωνό σας μπορεί να ανοίξει τη σελίδα ενός είδους στο walmart.com για να βρει τον γραμμωτό κώδικά του. Η Walmart βλέπει τότε τη διεύθυνση διαδικτύου του τηλεφώνου σας, όπως όταν περιηγείστε στον ιστότοπό της.';

  @override
  String get privacyDeletingHeading => 'Διαγραφή των δεδομένων σας';

  @override
  String get privacyDeletingBody =>
      'Η επιλογή «Διαγραφή δεδομένων μου» στην οθόνη προφίλ αφαιρεί τις σαρώσεις, τις συνεδρίες και το τυχαίο αναγνωριστικό σας από τον διακομιστή και από αυτό το τηλέφωνο. Τα καταστήματα και τα ονόματα προϊόντων που προσθέσατε παραμένουν, χωρίς τίποτα που να δείχνει ποιος τα πρόσθεσε.';

  @override
  String get privacyContactHeading => 'Επικοινωνία';

  @override
  String get privacyContactBody =>
      'Ερωτήσεις για αυτό το κείμενο ή για δεδομένα που διατηρούνται στον διακομιστή: cdavis@nullref.io. Δεν μπορούμε να αναζητήσουμε τις σαρώσεις σας με το όνομα, επειδή ο διακομιστής δεν γνωρίζει το όνομά σας. Χρησιμοποιήστε την επιλογή «Διαγραφή δεδομένων μου» για να τις αφαιρέσετε.';

  @override
  String get privacyTermsHeading => 'Όροι χρήσης';

  @override
  String get privacyTermsBody =>
      'Οι τιμές που στέλνετε μπορεί να εμφανίζονται σε άλλους και να χρησιμοποιούνται σε στατιστικά τιμών, χωρίς το αναγνωριστικό σας. Στέλνετε μόνο ό,τι είδατε οι ίδιοι και τηρείτε τους κανόνες του καταστήματος όπου βρίσκεστε. Μπορούμε να απορρίψουμε καταχωρίσεις ή να αποκλείσουμε μια εφαρμογή που στέλνει ψευδείς ή καταχρηστικές. Οι τιμές προέρχονται από καταναλωτές και μπορεί να είναι λανθασμένες ή παλιές, γι\' αυτό μη βασίζεστε σε αυτές.';

  @override
  String get privacyStoreDataHeading => 'Δεδομένα καταστημάτων';

  @override
  String get privacyStoreDataBody =>
      'Τα ονόματα και οι τοποθεσίες των καταστημάτων περιλαμβάνουν δεδομένα από το OpenStreetMap, © συνεισφέροντες του OpenStreetMap, και από τα Overture Maps.';

  @override
  String get meDeleteTitle => 'Διαγραφή των δεδομένων σας;';

  @override
  String get meDeleteMessage =>
      'Οι σαρώσεις, οι συνεδρίες, τα επίπεδα και το αναγνωριστικό σας αφαιρούνται από τον διακομιστή, και οι σαρώσεις που περιμένουν σε αυτό το τηλέφωνο απορρίπτονται. Αυτό δεν αναιρείται.';

  @override
  String get meDeleteConfirm => 'Διαγραφή';

  @override
  String get meDeleted => 'Τα δεδομένα σας διαγράφηκαν.';

  @override
  String get meChangeIdTitle => 'Αλλαγή αναγνωριστικού συσκευής;';

  @override
  String get meChangeIdMessage =>
      'Αυτό ισοδυναμεί με δημιουργία νέου λογαριασμού. Παίρνετε νέο αναγνωριστικό και οι σαρώσεις, οι συνεδρίες και τα επίπεδά σας μένουν με το παλιό, το οποίο δεν μπορείτε να ανακτήσετε. Μπορείτε να το κάνετε μία φορά την ημέρα.';

  @override
  String get meChangeIdConfirm => 'Αλλαγή αναγνωριστικού';

  @override
  String get meIdChanged => 'Έχετε πλέον νέο αναγνωριστικό συσκευής.';

  @override
  String get meIdChangeLimited =>
      'Το αναγνωριστικό αλλάζει μία φορά την ημέρα. Δοκιμάστε αργότερα.';

  @override
  String meNothingDeleted(String reason) {
    return 'Δεν διαγράφηκε τίποτα. $reason';
  }

  @override
  String get meAppBuild => 'Έκδοση εφαρμογής';

  @override
  String get meAppBuildCopied => 'Η έκδοση εφαρμογής αντιγράφηκε.';

  @override
  String get meServerBuild => 'Έκδοση διακομιστή';

  @override
  String get meServerBuildUnknown => 'άγνωστη';

  @override
  String get meServerBuildCopied => 'Η έκδοση διακομιστή αντιγράφηκε.';

  @override
  String get meScansSent => 'Απεσταλμένες';

  @override
  String get meToCheck => 'Για έλεγχο';

  @override
  String get meAccepted => 'Δεκτές';

  @override
  String get meBeingProcessed => 'Σε επεξεργασία';

  @override
  String get meDeleteData => 'Διαγραφή δεδομένων μου';

  @override
  String get meHistory => 'Ιστορικό';

  @override
  String get meAllowUploads => 'Να επιτρέπεται αποστολή φωτό';

  @override
  String get meAllowUploadsDetail =>
      'Ανενεργό: στέλνονται μόνο φωτογραφίες από την κάμερα. Ενεργό: μπορείτε να επιλέγετε και φωτογραφίες από τη συλλογή.';

  @override
  String get meAdvanced => 'Για προχωρημένους';

  @override
  String get meSentCaptures => 'Απεσταλμένες λήψεις';

  @override
  String get meDetails => 'Λεπτομέρειες';

  @override
  String get meAnonymous => 'Ανώνυμος συνεισφέρων';

  @override
  String get meNoName => 'Δεν αποθηκεύεται όνομα ή email.';

  @override
  String get meSignedUp => 'Εγγραφή';

  @override
  String get meDifferentProducts => 'Διαφορετικά προϊόντα';

  @override
  String get meDifferentStores => 'Διαφορετικά καταστήματα';

  @override
  String get meScansPerSession => 'Σαρώσεις ανά επίσκεψη';

  @override
  String get meTimeScanning => 'Χρόνος σάρωσης';

  @override
  String get meWaiting => 'Σε αναμονή στο τηλέφωνο';

  @override
  String get meDeviceId => 'Αναγνωριστικό συσκευής';

  @override
  String get sessionTitle => 'Συνεδρίες σάρωσης';

  @override
  String get lookTitle => 'Εμφάνιση';

  @override
  String get lookTheme => 'Θέμα';

  @override
  String get lookLight => 'Φωτεινό';

  @override
  String get lookDark => 'Σκούρο';

  @override
  String get lookPhone => 'Τηλέφωνο';

  @override
  String get lookPhoneNote =>
      'Το «Τηλέφωνο» ακολουθεί τη φωτεινή ή σκούρα ρύθμιση του τηλεφώνου.';

  @override
  String get storeSentLater => 'Το κατάστημα θα σταλεί με την πρώτη σας τιμή.';

  @override
  String get storeRequired => 'Υποχρεωτικό';

  @override
  String get storeAddTitle => 'Προσθήκη καταστήματος';

  @override
  String get storeReadingAddress => 'Ανάγνωση διεύθυνσης';

  @override
  String get storeName => 'Όνομα καταστήματος';

  @override
  String get storeChain => 'Αλυσίδα (προαιρετικό)';

  @override
  String get storeCity => 'Πόλη ή κωμόπολη';

  @override
  String get storeState => 'Νομός (προαιρετικό)';

  @override
  String get storeRegion => 'Περιφέρεια (προαιρετικό)';

  @override
  String get storeCountry => 'Κωδικός χώρας';

  @override
  String get storeCountryHelp => 'Δύο γράμματα, όπως EE ή US';

  @override
  String get storeCountryError => 'Δύο γράμματα';

  @override
  String get storeAddButton => 'Προσθήκη';

  @override
  String get storePositionFailed =>
      'Δεν ήταν δυνατός ο εντοπισμός της θέσης σας.';

  @override
  String get storeLoadFailed => 'Δεν ήταν δυνατή η φόρτωση των καταστημάτων.';

  @override
  String storeSeenBefore(String city) {
    return '$city · έχει εμφανιστεί εδώ ξανά';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · προστέθηκε σε αυτό το τηλέφωνο';
  }

  @override
  String get storeWithin => 'Ακτίνα';

  @override
  String get storeOpenSettings => 'Ρυθμίσεις';

  @override
  String get storeFinding => 'Αναζήτηση κοντινών καταστημάτων';

  @override
  String storeNoNameMatch(String distance) {
    return 'Δεν υπάρχει κατάστημα με αυτό το όνομα σε ακτίνα $distance';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Δεν υπάρχει γνωστό κατάστημα σε ακτίνα $distance';
  }

  @override
  String get storeNoneRemembered =>
      'Κανένα κατάστημα από προηγούμενες επισκέψεις δεν είναι εδώ κοντά.';

  @override
  String get productReadFailed => 'Δεν ήταν δυνατή η ανάγνωση των προϊόντων.';

  @override
  String get productScan => 'Σάρωση προϊόντος';

  @override
  String get productUnknown =>
      'Κανείς δεν έχει καταγράψει ακόμη αυτό το προϊόν. Σαρώστε την ετικέτα ραφιού του στην καρτέλα Σάρωση για να βάλετε την πρώτη τιμή.';

  @override
  String get productLookupFailed =>
      'Δεν ήταν δυνατή η αναζήτηση του προϊόντος. Ελέγξτε το σήμα σας.';

  @override
  String get productLookingUp => 'Αναζήτηση...';

  @override
  String get productTitle => 'Προϊόντα';

  @override
  String get productTrends => 'Τάσεις';

  @override
  String get productSearch => 'Όνομα προϊόντος ή UPC';

  @override
  String get productNoneFound => 'Δεν βρέθηκαν προϊόντα.';

  @override
  String get productLoadMore => 'Περισσότερα';

  @override
  String get productListUpdating =>
      'Ενημέρωση της λίστας προϊόντων στο τηλέφωνο...';

  @override
  String get productListMissing =>
      'Η λίστα προϊόντων δεν υπάρχει ακόμη στο τηλέφωνο.';

  @override
  String get productListProgress => 'Ενημέρωση της λίστας προϊόντων';

  @override
  String productListFailed(String error) {
    return 'Δεν ήταν δυνατή η ενημέρωση της λίστας προϊόντων. $error';
  }

  @override
  String get trendReadPricesFailed => 'Δεν ήταν δυνατή η ανάγνωση των τιμών.';

  @override
  String get trendReadFailed => 'Δεν ήταν δυνατή η ανάγνωση της τάσης τιμών.';

  @override
  String get trendTitle => 'Τιμές';

  @override
  String get trendNoPrices =>
      'Δεν έχουν καταγραφεί ακόμη τιμές για αυτό το προϊόν. Σαρώστε την ετικέτα ραφιού του στην καρτέλα Σάρωση για να βάλετε την πρώτη.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · τυπική τιμή';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency ανά $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Εύρος $low έως $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count τιμές',
      one: '1 τιμή',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores καταστήματα',
      one: '1 κατάστημα',
    );
    return '$_temp0 από $_temp1, πιο πρόσφατη $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Μόνο $count τιμές ως τώρα, οπότε δείτε το με επιφύλαξη.',
      one: 'Μόνο μία τιμή ως τώρα, οπότε ίσως δεν είναι τυπική.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Οι τιμές αυτές είναι $days ημερών.',
      one: 'Οι τιμές αυτές είναι 1 ημέρας.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count τιμές',
      one: '1 τιμή',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Ανά περιοχή, ανά $unit';
  }

  @override
  String get trendWholeCountry => 'Όλη η χώρα';

  @override
  String get trendNoPricesHere => 'Δεν υπάρχουν ακόμη τιμές εδώ.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Για τάση χρειάζονται τιμές από δύο διαφορετικούς μήνες. Ως τώρα υπάρχει μόνο ένας: $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Διάμεση τιμή ανά $unit κατά μήνα, από $first έως $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count τιμές',
      one: '1 τιμή',
    );
    return '$_temp0 · συσκευασία $size $unit';
  }

  @override
  String get trendPackSmaller => 'Η συσκευασία μίκρυνε.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: διαχρονικά, ανά $unit';
  }

  @override
  String get trendMineFailed => 'Δεν ήταν δυνατή η ανάγνωση των τιμών σας.';

  @override
  String get trendNothingToCompare =>
      'Δεν υπάρχει ακόμη κάτι για σύγκριση. Ένα προϊόν εμφανίζεται εδώ όταν έχει τιμές από δύο διαφορετικούς μήνες.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Διάμεση μεταβολή της τιμής μονάδας σε $count προϊόντα που σαρώσατε',
      one: 'Μεταβολή της τιμής μονάδας του 1 προϊόντος που σαρώσατε',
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
    return '$first → $latest $currency ανά $unit';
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
      other: '$count σαρώσεις',
      one: '1 σάρωση',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σαρώσεις σε αυτό το τηλέφωνο δεν έχουν μετρηθεί ακόμη.',
      one: '$count σάρωση σε αυτό το τηλέφωνο δεν έχει μετρηθεί ακόμη.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Δεν υπάρχουν ακόμη συνεδρίες σάρωσης.';

  @override
  String get sessionLoadMore => 'Περισσότερα';

  @override
  String get sentFilterTooltip => 'Φίλτρο κατάστασης';

  @override
  String get sentFilterAll => 'Όλες';

  @override
  String get sentLegend => 'Υπόμνημα';

  @override
  String get sentNothing => 'Δεν έχει σταλεί τίποτα ακόμη.';

  @override
  String get sentLoadMore => 'Περισσότερα';

  @override
  String get scanTitle => 'Σαρώστε το barcode';

  @override
  String get scanBadRead =>
      'Το barcode δεν διαβάστηκε σωστά. Συνεχίστε να προσπαθείτε.';

  @override
  String get scanShopCode =>
      'Αυτός είναι εσωτερικός κωδικός του καταστήματος, όχι το barcode του προϊόντος.';

  @override
  String get scanHold => 'Κρατήστε το barcode μέσα στο πλαίσιο.';

  @override
  String get scanSkip => 'Παράλειψη';

  @override
  String get scanNoCamera =>
      'Η κάμερα δεν είναι διαθέσιμη. Επιτρέψτε την πρόσβαση στην κάμερα από τις ρυθμίσεις της εφαρμογής.';

  @override
  String get scanTorch => 'Φακός';

  @override
  String get awardNoLevel => 'Χωρίς επίπεδο ακόμη';

  @override
  String get awardProgressLabel => 'Πρόοδος προς το επόμενο επίπεδο';

  @override
  String get awardTop => 'Φτάσατε στο ανώτατο επίπεδο.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target σαρώσεις',
      one: '1 σάρωση',
    );
    return '$scans από $_temp0. Επόμενο επίπεδο: $level, απομένουν $remaining.';
  }

  @override
  String get awardEarned => 'Κερδήθηκε';

  @override
  String get awardNotEarned => 'Δεν κερδήθηκε ακόμη';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σαρώσεις',
      one: '1 σάρωση',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Χαζευτής βιτρίνας';

  @override
  String get awardBargainHunter => 'Κυνηγός ευκαιριών';

  @override
  String get awardPriceSleuth => 'Ντετέκτιβ τιμών';

  @override
  String get awardMarketWatcher => 'Παρατηρητής αγοράς';

  @override
  String get awardInflationOracle => 'Μάντης του πληθωρισμού';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σερί $count εβδομάδων',
      one: 'Σερί 1 εβδομάδας',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Πρόοδος προς τον εβδομαδιαίο στόχο';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ο εβδομαδιαίος στόχος επιτεύχθηκε: $count σαρώσεις.',
      one: 'Ο εβδομαδιαίος στόχος επιτεύχθηκε: 1 σάρωση.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal σαρώσεις',
      one: '1 σάρωση',
    );
    return '$done από $_temp0 αυτή την εβδομάδα.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Δοκιμαστική έκδοση, διακομιστής: $server';
  }

  @override
  String get meServerLocal => 'Τοπικός';

  @override
  String get meServerProduction => 'Παραγωγής';

  @override
  String get meServerAddressInvalid =>
      'Η διεύθυνση διακομιστή σε αυτή την έκδοση δεν είναι έγκυρη.';

  @override
  String get meServerAddressInsecure =>
      'Αυτή η έκδοση χρειάζεται ασφαλή (https) διεύθυνση διακομιστή.';

  @override
  String get serverPhotoPurged =>
      'Η φωτογραφία αφαιρέθηκε πριν διαβαστεί. Συμπληρώστε τα στοιχεία και στείλτε την ξανά.';

  @override
  String get serverGaveUp =>
      'Δεν ήταν δυνατή η ανάγνωση αυτής της τιμής. Διορθώστε τη και στείλτε την ξανά.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Το barcode της ετικέτας ανήκει σε άλλο προϊόν.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Σε αυτή την αλυσίδα το barcode της ετικέτας αντιστοιχεί ήδη σε άλλο προϊόν.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Σε αυτό το κατάστημα το barcode της ετικέτας αντιστοιχεί ήδη σε άλλο προϊόν.';

  @override
  String get serverNoBarcode =>
      'Δεν σαρώθηκε barcode ούτε διαβάστηκε από τη φωτογραφία.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Το barcode στην ετικέτα ($tag) και στο προϊόν ($product) διαφέρουν. Ποιο είναι το σωστό;';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return 'Το $code δεν είναι έγκυρο barcode.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return 'Το $code δεν είναι barcode προϊόντος. Σαρώστε αυτό που είναι στο προϊόν.';
  }

  @override
  String get serverNoPrice =>
      'Δεν καταχωρίστηκε τιμή ούτε διαβάστηκε από την ετικέτα.';

  @override
  String get serverPriceNotPositive => 'Η τιμή πρέπει να είναι πάνω από 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Η τιμή που πληκτρολογήσατε, $typed, διαφέρει από την τιμή στην ετικέτα, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Δεν καταχωρίστηκε νόμισμα ούτε διαβάστηκε από την ετικέτα.';

  @override
  String serverUnknownCurrency(String currency) {
    return 'Το $currency δεν είναι γνωστός κωδικός νομίσματος.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Το νόμισμα είναι $currency, αλλά οι τιμές σε αυτό το κατάστημα είναι σε $local.';
  }

  @override
  String get serverNeedsName => 'Ένα νέο προϊόν χρειάζεται όνομα.';

  @override
  String get serverNeedsSize => 'Ένα νέο προϊόν χρειάζεται μέγεθος.';

  @override
  String get serverSizeNotPositive => 'Το μέγεθος πρέπει να είναι πάνω από 0.';

  @override
  String get serverNeedsUnit => 'Ένα νέο προϊόν χρειάζεται μονάδα.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'ανά κιλό',
      'litre': 'ανά λίτρο',
      'piece': 'ανά τεμάχιο',
      'other': 'ανά μονάδα',
    });
    return 'Απέχει πολύ από τη συνηθισμένη τιμή των περίπου $median $currency $_temp0. Ελέγξτε την και, αν είναι σωστή, στείλτε την ξανά.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'ανά κιλό',
      'litre': 'ανά λίτρο',
      'piece': 'ανά τεμάχιο',
      'other': 'ανά μονάδα',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'σε κιλά',
      'litre': 'σε λίτρα',
      'piece': 'σε τεμάχια',
      'other': 'σε άλλη μονάδα',
    });
    return 'Η τιμή μονάδας στην ετικέτα είναι $_temp0, αλλά το μέγεθος μετριέται $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'ανά κιλό',
      'litre': 'ανά λίτρο',
      'piece': 'ανά τεμάχιο',
      'other': 'ανά μονάδα',
    });
    return 'Η τιμή διά του μεγέθους βγαίνει $actual $_temp0, αλλά η ετικέτα γράφει $printed.';
  }

  @override
  String get meLanguage => 'Γλώσσα';

  @override
  String get camWhere => 'Πού βρίσκεστε;';

  @override
  String get camStripStore => 'Κατάστημα';

  @override
  String get camStripPhoto => 'Φωτό';

  @override
  String get camStripCheck => 'Έλεγχος';

  @override
  String get meAutoVerify => 'Αυτόματη επαλήθευση';

  @override
  String get meAutoVerifyDetail =>
      'Ανενεργό: ελέγχετε κάθε τιμή πριν αποθηκευτεί. Ενεργό: οι τιμές που διαβάστηκαν καθαρά αποθηκεύονται χωρίς ερώτηση· ό,τι είναι ασαφές σας περιμένει.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αποθηκεύτηκαν $count τιμές',
      one: 'Αποθηκεύτηκε $count τιμή',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Απαιτείται ενημέρωση';

  @override
  String get updateBody =>
      'Αυτή η έκδοση της εφαρμογής είναι πολύ παλιά για τις πιο πρόσφατες τιμές. Ενημερώστε την.';

  @override
  String get updateButton => 'Ενημέρωση';

  @override
  String get updateCheckAgain => 'Έλεγχος ξανά';

  @override
  String get updateOffer => 'Υπάρχει νεότερη έκδοση της εφαρμογής.';

  @override
  String get updateLater => 'Αργότερα';

  @override
  String get meSimulateOldApp => 'Εμφάνιση οθόνης ενημέρωσης';

  @override
  String get trendsFailed => 'Δεν ήταν δυνατή η φόρτωση των τάσεων.';

  @override
  String get trendsIndexTitle => 'Πόσο ανέβηκαν οι τιμές;';

  @override
  String trendsMonthsCompared(int months) {
    return 'Μήνες σύγκρισης: $months';
  }

  @override
  String get trendsYear => '12 μήνες';

  @override
  String get trendsEverything => 'Όλα';

  @override
  String get trendsAllProducts => 'Όλα τα προϊόντα';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Ο πρώτος μήνας είναι 100. Αγγίξτε τη γραμμή για να δείτε έναν μήνα.';

  @override
  String get trendsMoversTitle => 'Μεγαλύτερες αλλαγές σε έναν χρόνο';

  @override
  String get trendsRose => 'Μεγαλύτερες αυξήσεις';

  @override
  String get trendsFell => 'Μεγαλύτερες μειώσεις';

  @override
  String get trendsNoFallers => 'Καμία τιμή δεν έπεσε.';

  @override
  String get trendsShrinkTitle => 'Μικρότερες συσκευασίες';

  @override
  String trendsShrinkCount(int count) {
    return 'Προϊόντα που μίκρυναν φέτος: $count';
  }

  @override
  String get trendsShrinkNone => 'Δεν βρέθηκαν μικρότερες συσκευασίες.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Τιμή ραφιού $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change ανά $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Καταστήματα: $count';
  }

  @override
  String get trendsShowAll => 'Εμφάνιση όλων';

  @override
  String get trendsChainsTitle => 'Ποιες αλυσίδες κοστίζουν λιγότερο;';

  @override
  String get trendsChainsHint =>
      'Σε σύγκριση με τη συνήθη τιμή των ίδιων προϊόντων, τελευταίοι 6 μήνες.';

  @override
  String trendsCheaper(String size) {
    return '$size φθηνότερα';
  }

  @override
  String trendsDearer(String size) {
    return '$size ακριβότερα';
  }

  @override
  String get trendsTypical => 'Συνηθισμένο';

  @override
  String get trendsSalesTitle => 'Πόσο συχνά υπάρχει προσφορά;';

  @override
  String get trendsNotEnough =>
      'Δεν υπάρχουν ακόμη αρκετές τιμές. Προσθέστε περισσότερες.';

  @override
  String get trendsMine => 'Οι σαρώσεις μου';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Τιμές: $prices · Προϊόντα: $products · Καταστήματα: $stores';
  }

  @override
  String get catDairy => 'Γαλακτοκομικά';

  @override
  String get catBakery => 'Αρτοποιήματα';

  @override
  String get catMeat => 'Κρέας και ψάρι';

  @override
  String get catPantry => 'Τρόφιμα ντουλαπιού';

  @override
  String get catFrozen => 'Κατεψυγμένα';

  @override
  String get catDrinks => 'Ποτά';

  @override
  String get catSnacks => 'Σνακ';

  @override
  String get catHousehold => 'Είδη σπιτιού';

  @override
  String get catPersonal => 'Προσωπική φροντίδα';

  @override
  String get catBaby => 'Μωρό και κατοικίδια';

  @override
  String get catOther => 'Άλλα';

  @override
  String get meDistanceUnits => 'Μονάδες απόστασης';

  @override
  String get meKilometres => 'Χιλιόμετρα';

  @override
  String get meMiles => 'Μίλια';

  @override
  String distanceM(String value) {
    return '$value μ.';
  }

  @override
  String distanceKm(String value) {
    return '$value χλμ.';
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
    return 'Όλα έτοιμα. $saved.';
  }

  @override
  String get checkBackToScan => 'Πίσω στη σάρωση';

  @override
  String get goalTitle => 'Ο στόχος μας';

  @override
  String get goalOpenHeading =>
      'Ένα ανοιχτό αρχείο για το πόσο κοστίζουν πραγματικά τα πράγματα';

  @override
  String get goalOpenBody =>
      'Το Price Scout υπάρχει για να δημιουργήσει συλλογικά ένα αρχείο πραγματικών τιμών ραφιού, που συλλέγονται από ανθρώπους σαν εσάς, μία ετικέτα τη φορά. Είναι ανεξάρτητο από κάθε κυβέρνηση ή εταιρεία.';

  @override
  String get goalIndependentBody =>
      'Τα επίσημα στοιχεία για τον πληθωρισμό προέρχονται από κυβερνήσεις και μεγάλους οργανισμούς και μπορεί να αργούν, να είναι μέσοι όροι ή να ελέγχονται δύσκολα. Πιστεύουμε ότι όλοι πρέπει να μπορούν να δουν τι κάνουν πραγματικά οι τιμές.';

  @override
  String get goalHowHeading => 'Πώς λειτουργεί';

  @override
  String get goalHowBody =>
      'Κάθε τιμή που σαρώνετε προσθέτει ένα μικρό κομμάτι σε μια κοινή εικόνα. Με τον καιρό τα κομμάτια δείχνουν πώς αλλάζει η τιμή του ίδιου προϊόντος, από κατάστημα σε κατάστημα και από μήνα σε μήνα.';

  @override
  String get goalAheadHeading => 'Πού πηγαίνουμε';

  @override
  String get goalAheadWorld => 'Να συλλέγουμε τιμές από όλο τον κόσμο.';

  @override
  String get goalAheadCompare =>
      'Να συγκρίνουμε τα προϊόντα της ίδιας εταιρείας μεταξύ περιοχών και χωρών.';

  @override
  String get goalAheadMonitor =>
      'Να παρακολουθούμε τον πληθωρισμό και τον συρρικνωπληθωρισμό στον χρόνο, με εργαλεία που μπορεί να χρησιμοποιήσει ο καθένας.';

  @override
  String get goalClosing =>
      'Θέλουμε να συλλέγουμε όσο το δυνατόν λιγότερα δεδομένα για εσάς. Στο Απόρρητο θα δείτε τι ακριβώς κρατάμε.';

  @override
  String get storeTagBarcode =>
      'Οι ετικέτες τιμής δείχνουν το barcode του προϊόντος';

  @override
  String get detailTitle => 'Στοιχεία προϊόντος';

  @override
  String get detailBrand => 'Μάρκα';

  @override
  String get detailBarcode => 'Barcode';

  @override
  String get detailShopCode => 'Κωδικός καταστήματος';

  @override
  String get detailGrade => 'Κατηγορία';

  @override
  String get detailLowest => 'Χαμηλότερη';

  @override
  String get detailHighest => 'Υψηλότερη';

  @override
  String get detailLatest => 'Τελευταία τιμή';

  @override
  String get detailStores => 'Καταστήματα';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Περίπου $price $currency για $size';
  }

  @override
  String get detailRegularOnly =>
      'Κανονικές τιμές των τελευταίων 180 ημερών. Οι τιμές προσφοράς και κάρτας δεν υπολογίζονται.';

  @override
  String detailSince(String change, String month) {
    return '$change από: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Ελέγχθηκαν οι τελευταίες αποθηκευμένες τιμές σας: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Τιμή μονάδας στην ετικέτα: $price';
  }

  @override
  String get storeWhichOne => 'Σε ποιο κατάστημα βρίσκεστε;';

  @override
  String get storeNoneOfThese => 'Κανένα από αυτά';

  @override
  String get offlineBanner =>
      'Δεν υπάρχει σύνδεση. Οι σαρώσεις αποθηκεύονται και στέλνονται αργότερα.';

  @override
  String offlineWaiting(int count) {
    return 'Σε αναμονή αποστολής: $count';
  }

  @override
  String get meDebugging => 'Αποσφαλμάτωση';

  @override
  String get meDebuggingDetail =>
      'Πρόσθετα εργαλεία για τη διερεύνηση προβλημάτων της εφαρμογής.';

  @override
  String get fixSavePhoto => 'Αποθήκευση φωτογραφίας στο τηλέφωνο';

  @override
  String get fixPhotoSaved =>
      'Η φωτογραφία αποθηκεύτηκε στο Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved =>
      'Δεν ήταν δυνατή η αποθήκευση της φωτογραφίας.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency για $size';
  }

  @override
  String get messagesTitle => 'Μηνύματα';

  @override
  String get messagesIntro =>
      'Γράψτε μας για ένα πρόβλημα ή μια ιδέα. Οι απαντήσεις μας εμφανίζονται εδώ. Η εφαρμογή ψάχνει για απαντήσεις κατά την εκκίνηση και μία φορά την ώρα όσο είναι ανοιχτή.';

  @override
  String get messagesEmpty => 'Δεν υπάρχουν μηνύματα ακόμη.';

  @override
  String get messagesHint => 'Το μήνυμά σας';

  @override
  String get messagesSend => 'Αποστολή';

  @override
  String get messagesYou => 'Εσείς';

  @override
  String get messagesNew => 'Νέο';

  @override
  String get messagesLimited =>
      'Στείλατε πολλά μηνύματα σήμερα. Περιμένετε μια απάντηση.';

  @override
  String get messagesSendFailed =>
      'Το μήνυμα δεν στάλθηκε. Ελέγξτε τη σύνδεση και δοκιμάστε ξανά.';

  @override
  String get privacyMessagesHeading => 'Μηνύματα προς εμάς';

  @override
  String get privacyMessagesBody =>
      'Αν μας γράψετε από την οθόνη Προφίλ, φυλάσσουμε το μήνυμά σας και την απάντησή μας μαζί με το τυχαίο ID σας, ώστε να μπορούμε να σας απαντήσουμε. Μην βάζετε σε ένα μήνυμα το όνομά σας, στοιχεία επικοινωνίας ή κάτι ιδιωτικό. Μόνο εμείς μπορούμε να τα διαβάσουμε· δεν εμφανίζονται ποτέ σε άλλους. Τα φυλάσσουμε μέχρι να διαγράψετε τα δεδομένα σας.';
}
