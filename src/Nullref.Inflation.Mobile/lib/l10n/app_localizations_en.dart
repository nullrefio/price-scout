// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDiscard => 'Discard';

  @override
  String get commonKeep => 'Keep';

  @override
  String get commonDone => 'Done';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get commonVerify => 'Verify';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonChange => 'Change';

  @override
  String get commonGotIt => 'Got it';

  @override
  String get commonTakePhoto => 'Scan price';

  @override
  String get fixNoTagNumber => 'No barcode number was read from the tag.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'The number $code on the tag is not a complete barcode, so it is not used.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'The number $code on the tag is the shop’s own, not a product barcode.';
  }

  @override
  String get fixCouldNotDiscard => 'Could not discard it.';

  @override
  String get fixCouldNotRead => 'Could not load this price.';

  @override
  String get fixScanTitle => 'Scan the product barcode';

  @override
  String fixUseShelfCode(String code) {
    return 'Same as on the tag: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'The barcodes on the tag and on the product are different. Which is right?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Tag: $tag\nProduct: $product';
  }

  @override
  String get fixUseTagCode => 'Use the tag\'s code';

  @override
  String get fixUseProductCode => 'Use the product\'s code';

  @override
  String get fixDecodedFromPhoto => 'Read from the photo';

  @override
  String get fixReadFromDigits => 'Read from the printed digits';

  @override
  String get fixFromTag => 'From the price tag';

  @override
  String get fixCopiedFromShelf => 'Copied from the price tag';

  @override
  String get fixScannedFromProduct => 'Scanned from the product';

  @override
  String get fixScanToVerify =>
      'Scan the product\'s barcode to verify this price.';

  @override
  String get fixAlreadySent => 'This price has already been sent.';

  @override
  String get fixCouldNotSave => 'Could not save.';

  @override
  String get fixTitleVerify => 'Verify price';

  @override
  String get fixTitleEditBarcodes => 'Edit barcodes';

  @override
  String fixNextOf(int total, int position) {
    return 'Next of $total: $position';
  }

  @override
  String get fixSaveChanges => 'Save changes';

  @override
  String get fixPhotoLabel => 'Shelf tag photo';

  @override
  String get fixPhotoError => 'The photo cannot be shown.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fields to check',
      one: '1 field to check',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'This price can no longer be changed.';

  @override
  String fixPhotoTaken(String time) {
    return 'Photo taken $time';
  }

  @override
  String get fixShelfCodeLabel => 'Barcode on the tag';

  @override
  String get fixProductBarcodeLabel => 'Barcode on the product';

  @override
  String get fixBarcodesMatch => 'Tag and package barcodes match';

  @override
  String get fixNoProductCode =>
      'No product barcode was read. Scan the one on the product.';

  @override
  String get fixScanProductButton => 'Scan product barcode';

  @override
  String get fixCardLabelPhoto => 'Label photo';

  @override
  String get chipWaiting => 'Waiting to upload';

  @override
  String get chipUploading => 'Uploading';

  @override
  String get chipUploadRefused => 'Upload refused';

  @override
  String get modelStatusUnknown => 'Unknown';

  @override
  String get modelStatusPending => 'Processing';

  @override
  String get modelStatusAccepted => 'Accepted';

  @override
  String get modelStatusNeedsReview => 'Needs details';

  @override
  String get modelStatusRejected => 'Rejected';

  @override
  String get modelStatusAwaitingVerification => 'Ready to verify';

  @override
  String get modelPriceTypeUnknown => 'Unknown';

  @override
  String get modelPriceTypeRegular => 'Regular';

  @override
  String get modelPriceTypePromotion => 'Promotion';

  @override
  String get modelPriceTypeLoyalty => 'Loyalty card';

  @override
  String tagSale(String now, String regular) {
    return 'Sale: $now (regular $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Date on tag: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Deal: $count for $total ($each each). The price of one on its own may be higher.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Price valid until $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Tag says: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Possibly this barcode: $code';
  }

  @override
  String get tagUseThisCode => 'Use this barcode';

  @override
  String get tagDiffers => 'This barcode differs from the number on the tag.';

  @override
  String tagProbably(String name) {
    return 'Probably: $name';
  }

  @override
  String get tagUseThis => 'Use this';

  @override
  String get entryMarkConfident => 'Read from the photo';

  @override
  String get entryMarkCheck => 'Check';

  @override
  String get entryMarkNotRead => 'Not read';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Check. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Not read. $note';
  }

  @override
  String get entryAddDeposit => 'Add deposit';

  @override
  String get entryDeposit => 'Deposit';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'At the checkout: $total $currency';
  }

  @override
  String get entryPrice => 'Price';

  @override
  String get entryCurrency => 'Currency';

  @override
  String get entryUnitPrice => 'Unit price on the label (optional)';

  @override
  String get entryProductName => 'Product name';

  @override
  String get entryRequired => 'Required';

  @override
  String get entryEnglishName => 'English name';

  @override
  String get entryEnglishNameOptional => 'English name (optional)';

  @override
  String get entryBrand => 'Brand (optional)';

  @override
  String get entrySize => 'Size';

  @override
  String get entryUnit => 'Unit';

  @override
  String get entryBadBarcode =>
      'This is not a valid UPC or EAN barcode: the length or the check digit is wrong. Check the digits, or clear the field.';

  @override
  String get entryShopCode =>
      'This is a shop\'s own number, definitely not a UPC or EAN product barcode. Scan the one on the product.';

  @override
  String get entryUnknownCurrency => 'Unknown code';

  @override
  String get entryEnterPrice => 'Enter the price';

  @override
  String entryNoDecimals(String currency) {
    return '$currency has no decimals. Type digits only.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Type a price with up to $decimals decimals',
      one: 'Type a price with up to 1 decimal',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Type the deposit as printed';

  @override
  String get entryEnterSize => 'Enter the size';

  @override
  String get entryDigitsOnly => 'Type digits only, without thousands marks';

  @override
  String get entryPickUnit => 'Pick a unit';

  @override
  String get entryUnitPriceAsPrinted => 'Type the unit price as printed';

  @override
  String get camStepStore => 'Choose your store';

  @override
  String get camStepPhotograph => 'Scan price tags';

  @override
  String get camStepCheck => 'Check the prices';

  @override
  String get camChooseFromGallery => 'Choose from gallery';

  @override
  String get camCheckLink => 'Check →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count could not be sent',
      one: '$count could not be sent',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Could not open the gallery.';

  @override
  String get camNotAPicture => 'That file could not be read as a picture.';

  @override
  String get camCameraUnavailable =>
      'Could not use the camera. Check its permission in the settings.';

  @override
  String get camPhotoFailed => 'Could not take the photo.';

  @override
  String get camSaveFailed => 'Could not save on this phone. Check free space.';

  @override
  String get camAlreadySent => 'That one has already been sent.';

  @override
  String get camHintPoint => 'Point at the price tags and tap Scan price.';

  @override
  String get camHintShelf => 'One tag or a whole shelf, it works either way.';

  @override
  String get camHintDone => 'Tap Done when finished, then check the prices.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Gallery';

  @override
  String get camUndoLast => 'Undo last';

  @override
  String get checkTitle => 'Check prices';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prices to check',
      one: '1 price to check',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count still sending.',
      one: '$count still sending.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Could not verify, pull down and try again:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Could not verify:\n$names';
  }

  @override
  String get checkNoPrice => 'No price';

  @override
  String get checkNeedsBarcode => 'Needs product barcode';

  @override
  String get checkBarcodesDiffer => 'Barcodes differ';

  @override
  String get checkNeedsLook => 'Needs a look';

  @override
  String checkProcessingHeading(int count) {
    return 'Not ready yet ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Photo taken at $time';
  }

  @override
  String get checkPhotoSending => 'Sending. You can check the price later.';

  @override
  String get checkPhotoProcessing =>
      'Processing. You can check the price later.';

  @override
  String get checkNothing =>
      'Nothing to check yet. Photos are read after they are sent; pull down to look again.';

  @override
  String checkNeedHeading(int count) {
    return 'Need a look ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Price discrepancy ($count)';
  }

  @override
  String get checkNeedsDiscrepancy => 'Does not match the tag\'s unit price';

  @override
  String get checkDismissAll => 'Dismiss all';

  @override
  String checkDismissTitle(int count) {
    return 'Dismiss all ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Nothing here has been recorded. Dismissing removes these prices and their photos for good.';

  @override
  String checkDismissFailed(String names) {
    return 'Could not dismiss:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Ready ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Look at $count';
  }

  @override
  String get checkAcceptAll => 'Accept all';

  @override
  String checkAcceptAllCount(int count) {
    return 'Accept all ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Each needs a look first: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Accepted $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count need a look',
      one: '$count needs a look',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failed',
      one: '$count failed',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accept $count prices?',
      one: 'Accept 1 price?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stay in the list: $why.',
      one: '$count stay in the list: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Accept $count';
  }

  @override
  String get checkDiscardTitle => 'Discard this price?';

  @override
  String get checkDiscardMessage =>
      'It has not been recorded. Discarding removes it and its photo for good.';

  @override
  String get checkFlagNotReady => 'not ready';

  @override
  String get checkFlagProductBarcode => 'product barcode needed';

  @override
  String get checkFlagBarcodesDiffer => 'barcodes differ';

  @override
  String get checkFlagNoPrice => 'no price';

  @override
  String get checkFlagNoCurrency => 'no currency';

  @override
  String get checkFlagNoName => 'no name';

  @override
  String get checkFlagNoSize => 'no size';

  @override
  String get checkFlagPrice => 'price to check';

  @override
  String get checkFlagCurrency => 'currency to check';

  @override
  String get checkFlagDeposit => 'deposit to check';

  @override
  String get checkFlagSize => 'size to check';

  @override
  String get checkFlagUnit => 'unit to check';

  @override
  String get checkFlagName => 'name to check';

  @override
  String get checkFlagSaleDate => 'sale date to check';

  @override
  String get checkFlagReview => 'please check';

  @override
  String get historyTitle => 'History';

  @override
  String get historyFilterToCheck => 'To check';

  @override
  String get historyFilterInProgress => 'In progress';

  @override
  String get historyFilterProblems => 'Problems';

  @override
  String get historyFilterAll => 'All';

  @override
  String get historyReadFailed => 'Could not read your prices.';

  @override
  String get historyDiscardMessage =>
      'It has not been sent yet. Discarding removes it and its photo from this phone for good.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved price(s) on this phone could not be read.',
      one: '$count saved price(s) on this phone could not be read.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'To check ($count)';
  }

  @override
  String get historyYourPrices => 'Your prices';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problems',
      one: '1 problem',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in progress',
      one: '$count in progress',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Nothing here yet.';

  @override
  String get historyLoadMore => 'Load more';

  @override
  String get historyFilterTooltip => 'Filter by status';

  @override
  String get historyLabelPhoto => 'Label photo';

  @override
  String get historyRetryNow => 'Retry now';

  @override
  String get netBadSignIn => 'Could not sign in. Try again in a minute.';

  @override
  String get netUnexpectedReply =>
      'Something went wrong. Try again in a minute.';

  @override
  String get netTimeout => 'This took too long. Try again.';

  @override
  String get netUnreachable =>
      'Could not connect. Check your signal and try again.';

  @override
  String get netRequestFailed => 'Something went wrong. Try again in a minute.';

  @override
  String get netServerProblem => 'Something went wrong. Try again in a minute.';

  @override
  String get netPhotoMissing => 'The photo for this price is missing.';

  @override
  String get netUploadFailed => 'The upload failed.';

  @override
  String get netCatalogFailed => 'Could not update the product list.';

  @override
  String get netLocationOff => 'Location is turned off.';

  @override
  String get netLocationNeeded =>
      'Location permission is needed to find the store you are in.';

  @override
  String get netLocationBlocked =>
      'Location permission is blocked. Allow it in the app settings.';

  @override
  String get netLocationApproximate =>
      'Only approximate location is allowed. Turn on precise location in the app settings.';

  @override
  String get netLocationNoFix =>
      'Could not get your position. Move near a window and try again.';

  @override
  String get listUnnamedItem => 'Unnamed item';

  @override
  String get listLoading => 'Loading';

  @override
  String get listRetry => 'Retry';

  @override
  String get listNavAdd => 'Scan';

  @override
  String get listNavProducts => 'Products';

  @override
  String get listNavMe => 'Profile';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'How it works';

  @override
  String get infoStepsHeading => 'Scanning prices, step by step';

  @override
  String infoStep1(String scanTab) {
    return 'Open the $scanTab tab and choose the store you are in. Always choose the store, so prices are filed under the right shop.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Tap “$scanTags” and photograph the price tags. Take as many photos as you like, then tap “$done”.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Check the prices. Tap “$verify” to look at one price, or “$acceptAll” when every price reads clearly.';
  }

  @override
  String get infoTagHeading => 'One price tag';

  @override
  String get infoTagBody =>
      'Fill the frame with the tag so the price and barcode are sharp. Stores shown with the barcode symbol in the store list print the product\'s barcode (UPC) on the price tag. For those stores the tag alone has everything needed, so you do not need to include the product. For other stores, include the product so its barcode shows too.';

  @override
  String get infoShelfHeading => 'Several price tags';

  @override
  String get infoShelfBody =>
      'Photograph a whole shelf at once. Every tag becomes its own price. Step back until all the tags fit, and hold the phone steady.';

  @override
  String get infoBarcodeHeading => 'Scanning a barcode';

  @override
  String get infoBarcodeBody =>
      'Only needed in stores without the barcode symbol, where the price tag has no product barcode. Scan the barcode on the package and hold it inside the frame.';

  @override
  String get infoTipsHeading => 'Good to know';

  @override
  String get infoTip1 =>
      'Photos are kept on your phone and sent when there is a connection.';

  @override
  String get infoTip2 => 'Prices that are unclear are left for you to look at.';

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
  String get privacyTitle => 'Privacy and terms';

  @override
  String get privacyWhoHeading => 'Who you are';

  @override
  String get privacyWhoBody =>
      'We do not ask for your name, email or phone number, and there is no account to sign into. The app gives each install a random ID so the server knows which scans came from the same app. Reinstalling makes a new one.';

  @override
  String get privacyKeepHeading => 'What we keep';

  @override
  String get privacyKeepBody =>
      'For each scan: the barcodes, price and product details, the store, the time and your random ID. From these the server also groups your scans into sessions, so it holds which stores that ID scanned in, and when. Technical logs record the ID with each request. When a phone first registers, the server also records its internet address, to spot mass sign-ups. The address is deleted after 30 days, or at once when you delete your data.';

  @override
  String get privacyNoAdsHeading => 'No ads, no tracking';

  @override
  String get privacyNoAdsBody =>
      'There is no advertising, and we add no analytics or tracking of our own. The app never reads your location in the background, and it stops sending scans while it is out of sight.';

  @override
  String get privacyLocationHeading => 'Location';

  @override
  String get privacyLocationBody =>
      'Location is read only while you use the app: when you open the Scan prices screen, start a scan, or choose or add a store. It is used to find the store you are in. The server gets your position to list nearby stores, and when you add a store it is saved as that store\'s location. Scans are saved with the store, not with your position. The phone remembers nearby stores, where you looked for them, and the store you last chose with your position at the time.';

  @override
  String get privacyPhotosHeading => 'Photos';

  @override
  String get privacyPhotosBody =>
      'A photo is sent only when the product is not already known or you have not confirmed a price. The server strips its hidden details, such as where and when it was taken, and deletes it once the label has been dealt with. An hourly clean-up deletes any photo older than an hour. A photo waiting to be sent stays on your phone until it is sent or you discard it. So that you can check a price against it, your phone also keeps a copy until the price is verified, discarded or recorded, and no longer than 7 days. To get the label information, the server may send the photo to an outside AI service, which has its own rules for how long it keeps it. Photograph shelf tags and products, not people.';

  @override
  String get privacyCompaniesHeading => 'Other companies';

  @override
  String get privacyCompaniesBody =>
      'Barcodes and text are read on your phone with Google\'s ML Kit. Google collects diagnostic and usage data from it, such as your phone model and how well it performed, and may send it when the app is closed. Your phone\'s own address lookup, run by its maker or Google, is used when you add a store. At a Walmart or Target in the US, your phone may open the shop\'s own website to find a product\'s barcode from the number on its price tag. The shop then sees your phone\'s internet address and what your phone says it is, as when you browse its site.';

  @override
  String get privacyDeletingHeading => 'Deleting your data';

  @override
  String get privacyDeletingBody =>
      '\'Delete my data\' on the profile screen removes your scans, sessions and random ID from the server and this phone. Stores and product names you added stay, with nothing that says who added them.';

  @override
  String get privacyContactHeading => 'Contact';

  @override
  String get privacyContactBody =>
      'Questions about this text, or about data held on the server: cdavis@nullref.io. We cannot look up your scans by name, because the server does not know your name. Use \'Delete my data\' to remove them.';

  @override
  String get privacyTermsHeading => 'Terms of use';

  @override
  String get privacyTermsBody =>
      'Prices you send may be shown to others and used in price statistics, without your ID. Send only what you saw yourself, and follow the rules of the store you are in. We may refuse entries or block an app that sends false or abusive ones. Prices come from shoppers and may be wrong or out of date, so do not rely on them.';

  @override
  String get privacyStoreDataHeading => 'Store data';

  @override
  String get privacyStoreDataBody =>
      'Store names and locations include data from OpenStreetMap, © OpenStreetMap contributors, and from Overture Maps.';

  @override
  String get meDeleteTitle => 'Delete your data?';

  @override
  String get meDeleteMessage =>
      'Your scans, sessions, levels and ID are removed from the server, and scans waiting on this phone are dropped. This cannot be undone.';

  @override
  String get meDeleteConfirm => 'Delete';

  @override
  String get meDeleted => 'Your data has been deleted.';

  @override
  String get meChangeIdTitle => 'Change your device ID?';

  @override
  String get meChangeIdMessage =>
      'This is the same as creating a new account. You get a new ID, and your scans, sessions and levels stay with the old ID, which you cannot get back. You can do this once a day.';

  @override
  String get meChangeIdConfirm => 'Change ID';

  @override
  String get meIdChanged => 'You now have a new device ID.';

  @override
  String get meIdChangeLimited =>
      'You can change your ID once a day. Try again later.';

  @override
  String meNothingDeleted(String reason) {
    return 'Nothing was deleted. $reason';
  }

  @override
  String get meAppBuild => 'App build';

  @override
  String get meAppBuildCopied => 'App build copied.';

  @override
  String get meServerBuild => 'Server build';

  @override
  String get meServerBuildUnknown => 'unknown';

  @override
  String get meServerBuildCopied => 'Server build copied.';

  @override
  String get meScansSent => 'Scans sent';

  @override
  String get meToCheck => 'To check';

  @override
  String get meAccepted => 'Accepted';

  @override
  String get meBeingProcessed => 'Being processed';

  @override
  String get meDeleteData => 'Delete my data';

  @override
  String get meHistory => 'History';

  @override
  String get meAllowUploads => 'Allow photo uploads';

  @override
  String get meAllowUploadsDetail =>
      'Off: only photos taken with the camera can be sent. On: you can also choose photos from your gallery.';

  @override
  String get meAdvanced => 'Advanced';

  @override
  String get meSentCaptures => 'Sent captures';

  @override
  String get meDetails => 'Details';

  @override
  String get meAnonymous => 'Anonymous contributor';

  @override
  String get meNoName => 'No name or email is stored.';

  @override
  String get meSignedUp => 'Signed up';

  @override
  String get meDifferentProducts => 'Different products';

  @override
  String get meDifferentStores => 'Different stores';

  @override
  String get meScansPerSession => 'Scans per session';

  @override
  String get meTimeScanning => 'Time scanning';

  @override
  String get meWaiting => 'Waiting on this phone';

  @override
  String get meDeviceId => 'Device ID';

  @override
  String get sessionTitle => 'Scan sessions';

  @override
  String get lookTitle => 'Appearance';

  @override
  String get lookTheme => 'Theme';

  @override
  String get lookLight => 'Light';

  @override
  String get lookDark => 'Dark';

  @override
  String get lookPhone => 'Phone';

  @override
  String get lookPhoneNote =>
      '\"Phone\" follows the light or dark setting of the phone.';

  @override
  String get storeSentLater => 'The store will be sent with your first price.';

  @override
  String get storeRequired => 'Required';

  @override
  String get storeAddTitle => 'Add a store';

  @override
  String get storeReadingAddress => 'Reading the address';

  @override
  String get storeName => 'Store name';

  @override
  String get storeChain => 'Chain (optional)';

  @override
  String get storeCity => 'Town or city';

  @override
  String get storeState => 'State or county (optional)';

  @override
  String get storeRegion => 'Region (optional)';

  @override
  String get storeCountry => 'Country code';

  @override
  String get storeCountryHelp => 'Two letters, such as EE or US';

  @override
  String get storeCountryError => 'Two letters';

  @override
  String get storeAddButton => 'Add store';

  @override
  String get storePositionFailed => 'Could not get your position.';

  @override
  String get storeLoadFailed => 'Could not load stores.';

  @override
  String storeSeenBefore(String city) {
    return '$city · seen here before';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · added on this phone';
  }

  @override
  String get storeWithin => 'Within';

  @override
  String get storeOpenSettings => 'Open settings';

  @override
  String get storeFinding => 'Finding stores near you';

  @override
  String storeNoNameMatch(String distance) {
    return 'No store with that name within $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'No store is known within $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'No store from earlier visits is near here.';

  @override
  String get productReadFailed => 'Could not read the products.';

  @override
  String get productScan => 'Scan a product';

  @override
  String get productUnknown =>
      'No one has recorded this product yet. Scan its price tag on the Scan tab to add the first price.';

  @override
  String get productLookupFailed =>
      'Could not look the product up. Check your signal.';

  @override
  String get productLookingUp => 'Looking up...';

  @override
  String get productTitle => 'List';

  @override
  String get productTrends => 'Trends';

  @override
  String get productSearch => 'Product name or UPC';

  @override
  String get productNoneFound => 'No products found.';

  @override
  String get productLoadMore => 'Load more';

  @override
  String get productListUpdating =>
      'Updating the product list on this phone...';

  @override
  String get productListMissing => 'The product list is not on this phone yet.';

  @override
  String get productListProgress => 'Updating the product list';

  @override
  String productListFailed(String error) {
    return 'Could not update the product list. $error';
  }

  @override
  String get trendReadPricesFailed => 'Could not read the prices.';

  @override
  String get trendReadFailed => 'Could not read the price trend.';

  @override
  String get trendTitle => 'Prices';

  @override
  String get trendNoPrices =>
      'No prices recorded for this product yet. Scan its shelf tag on the Scan tab to add the first one.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · typical price';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency per $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Range $low to $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prices',
      one: '1 price',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores stores',
      one: '1 store',
    );
    return '$_temp0 from $_temp1, latest $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Only $count prices so far, so treat this with care.',
      one: 'Only one price so far, so it may not be typical.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'These prices are $days days old.',
      one: 'These prices are 1 day old.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prices',
      one: '1 price',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'By region, per $unit';
  }

  @override
  String get trendWholeCountry => 'Whole country';

  @override
  String get trendNoPricesHere => 'No prices here yet.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'A trend needs prices from two different months. So far there is only $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Median price per $unit by month, from $first to $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prices',
      one: '1 price',
    );
    return '$_temp0 · pack $size $unit';
  }

  @override
  String get trendPackSmaller => 'The pack got smaller.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area over time, per $unit';
  }

  @override
  String get trendMineFailed => 'Could not read your prices.';

  @override
  String get trendNothingToCompare =>
      'Nothing to compare yet. A product appears here once it has prices in two different months.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Middle change in unit price over $count products you scanned',
      one: 'Change in unit price of the 1 product you scanned',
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
    return '$first to $latest $currency per $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first to $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans',
      one: '1 scan',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scan(s) still on this phone are not counted yet.',
      one: '$count scan(s) still on this phone are not counted yet.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'No scan sessions yet.';

  @override
  String get sessionLoadMore => 'Load more';

  @override
  String get sentFilterTooltip => 'Filter by status';

  @override
  String get sentFilterAll => 'All';

  @override
  String get sentLegend => 'Legend';

  @override
  String get sentNothing => 'Nothing sent yet.';

  @override
  String get sentLoadMore => 'Load more';

  @override
  String get scanTitle => 'Scan the barcode';

  @override
  String get scanBadRead => 'That barcode did not read correctly. Keep trying.';

  @override
  String get scanShopCode =>
      'That is a shop\'s own code, not the product barcode.';

  @override
  String get scanHold => 'Hold the barcode inside the frame.';

  @override
  String get scanSkip => 'Skip';

  @override
  String get scanNoCamera =>
      'The camera is not available. Allow camera access in the app settings.';

  @override
  String get scanTorch => 'Torch';

  @override
  String get awardNoLevel => 'No level yet';

  @override
  String get awardProgressLabel => 'Progress to the next level';

  @override
  String get awardTop => 'You have reached the top level.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target scans',
      one: '1 scan',
    );
    return '$scans of $_temp0. $remaining to go to $level.';
  }

  @override
  String get awardEarned => 'Earned';

  @override
  String get awardNotEarned => 'Not yet earned';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans',
      one: '1 scan',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Window Shopper';

  @override
  String get awardBargainHunter => 'Bargain Hunter';

  @override
  String get awardPriceSleuth => 'Price Sleuth';

  @override
  String get awardMarketWatcher => 'Market Watcher';

  @override
  String get awardInflationOracle => 'Inflation Oracle';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count week streak',
      one: '1 week streak',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Progress to the weekly goal';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Weekly goal met: $count scans.',
      one: 'Weekly goal met: 1 scan.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal scans',
      one: '1 scan',
    );
    return '$done of $_temp0 this week.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Debug build: $server server';
  }

  @override
  String get meServerLocal => 'Local';

  @override
  String get meServerProduction => 'Production';

  @override
  String get meServerAddressInvalid =>
      'The server address in this build is not valid.';

  @override
  String get meServerAddressInsecure =>
      'This build needs a secure (https) server address.';

  @override
  String get serverPhotoPurged =>
      'The photo was removed before it could be read. Enter the details and send it again.';

  @override
  String get serverGaveUp =>
      'This price could not be read. Correct it and send it again.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'The barcode on the tag belongs to a different product.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'At this chain, the tag’s barcode is already used for a different product.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'At this store, the tag’s barcode is already used for a different product.';

  @override
  String get serverNoBarcode =>
      'No barcode was scanned or read from the photo.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'The barcode on the tag ($tag) and on the product ($product) are different. Which is right?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code is not a valid barcode.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code is not a product barcode. Scan the one on the product.';
  }

  @override
  String get serverNoPrice => 'No price was entered or read from the label.';

  @override
  String get serverPriceNotPositive => 'The price must be above 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'The typed price $typed differs from the price on the label, $label.';
  }

  @override
  String get serverNoCurrency =>
      'No currency was entered or read from the label.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency is not a known currency code.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'The currency is $currency, but prices in this store are in $local.';
  }

  @override
  String get serverNeedsName => 'A new product needs a name.';

  @override
  String get serverNeedsSize => 'A new product needs a size.';

  @override
  String get serverSizeNotPositive => 'The size must be above 0.';

  @override
  String get serverNeedsUnit => 'A new product needs a unit.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilogram',
      'litre': 'per litre',
      'piece': 'per piece',
      'other': 'per unit',
    });
    return 'This is far from the usual price of about $median $currency $_temp0. Check it, and send it again if it is right.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'per kilogram',
      'litre': 'per litre',
      'piece': 'per piece',
      'other': 'per unit',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilogram',
      'litre': 'per litre',
      'piece': 'per piece',
      'other': 'per unit',
    });
    return 'The label\'s unit price is $_temp0, but the size is measured $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'per kilogram',
      'litre': 'per litre',
      'piece': 'per piece',
      'other': 'per unit',
    });
    return 'Price divided by size is $actual $_temp0, but the label says $printed.';
  }

  @override
  String get meLanguage => 'Language';

  @override
  String get camWhere => 'Where are you?';

  @override
  String get camStripStore => 'Store';

  @override
  String get camStripPhoto => 'Photo';

  @override
  String get camStripCheck => 'Check';

  @override
  String get meAutoVerify => 'Auto verify';

  @override
  String get meAutoVerifyDetail =>
      'Off: you check every price before it is saved. On: prices that were read clearly are saved without asking; anything unclear still waits for you.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prices saved',
      one: '$count price saved',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Update required';

  @override
  String get updateBody =>
      'This version of the app is too old to work with the latest prices. Please update.';

  @override
  String get updateButton => 'Update';

  @override
  String get updateCheckAgain => 'Check again';

  @override
  String get updateOffer => 'A newer version of the app is available.';

  @override
  String get updateLater => 'Later';

  @override
  String get meSimulateOldApp => 'Show the update screen';

  @override
  String get trendsFailed => 'Couldn\'t load the trends.';

  @override
  String get trendsIndexTitle => 'How much have prices risen?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Months compared: $months';
  }

  @override
  String get trendsYear => '12 months';

  @override
  String get trendsEverything => 'All';

  @override
  String get trendsAllProducts => 'All products';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'The first month is 100. Touch the line to see a month.';

  @override
  String get trendsMoversTitle => 'Biggest changes in a year';

  @override
  String get trendsRose => 'Rising fastest';

  @override
  String get trendsFell => 'Falling fastest';

  @override
  String get trendsNoFallers => 'No price has fallen.';

  @override
  String get trendsShrinkTitle => 'Smaller packs';

  @override
  String trendsShrinkCount(int count) {
    return 'Products that got smaller this year: $count';
  }

  @override
  String get trendsShrinkNone => 'No smaller packs found.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Shelf price $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change per $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Stores: $count';
  }

  @override
  String get trendsShowAll => 'Show all';

  @override
  String get trendsChainsTitle => 'Which chains cost less?';

  @override
  String get trendsChainsHint =>
      'Compared with the typical price of the same products, last 6 months.';

  @override
  String trendsCheaper(String size) {
    return '$size cheaper';
  }

  @override
  String trendsDearer(String size) {
    return '$size dearer';
  }

  @override
  String get trendsTypical => 'Typical';

  @override
  String get trendsSalesTitle => 'How often is it on sale?';

  @override
  String get trendsNotEnough =>
      'Not enough prices yet for this chart. Add more prices to help.';

  @override
  String get trendsMine => 'My scans';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Prices: $prices · Products: $products · Stores: $stores';
  }

  @override
  String get catDairy => 'Dairy';

  @override
  String get catBakery => 'Bakery';

  @override
  String get catMeat => 'Meat and fish';

  @override
  String get catPantry => 'Pantry';

  @override
  String get catFrozen => 'Frozen';

  @override
  String get catDrinks => 'Drinks';

  @override
  String get catSnacks => 'Snacks';

  @override
  String get catHousehold => 'Household';

  @override
  String get catPersonal => 'Personal care';

  @override
  String get catBaby => 'Baby and pet';

  @override
  String get catOther => 'Other';

  @override
  String get meDistanceUnits => 'Distance units';

  @override
  String get meKilometres => 'Kilometres';

  @override
  String get meMiles => 'Miles';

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
    return 'All done. $saved.';
  }

  @override
  String get checkBackToScan => 'Back to Scan';

  @override
  String get goalTitle => 'Our goal';

  @override
  String get goalOpenHeading => 'An open record of what things really cost';

  @override
  String get goalOpenBody =>
      'Price Scout exists to build a crowd-sourced record of real shelf prices, collected by people like you, one price tag at a time. It is independent of any government or company.';

  @override
  String get goalIndependentBody =>
      'Official inflation figures come from governments and large organisations, and they can be slow, averaged out or hard to check. We think everyone should be able to see what prices are really doing.';

  @override
  String get goalHowHeading => 'How it works';

  @override
  String get goalHowBody =>
      'Every price you scan adds a small piece to a shared picture. Over time those pieces show how the price of the same product changes, store after store and month after month.';

  @override
  String get goalAheadHeading => 'Where we are heading';

  @override
  String get goalAheadWorld => 'Collect prices from all around the world.';

  @override
  String get goalAheadCompare =>
      'Compare the same company\'s products across regions and countries.';

  @override
  String get goalAheadMonitor =>
      'Monitor inflation and shrinkflation over time, with tools that anyone can use.';

  @override
  String get goalClosing =>
      'We want to collect as little data about you as possible. See Privacy for exactly what we keep.';

  @override
  String get storeTagBarcode => 'Price tags show the product barcode';

  @override
  String get detailTitle => 'Product details';

  @override
  String get detailBrand => 'Brand';

  @override
  String get detailBarcode => 'Barcode';

  @override
  String get detailShopCode => 'Shop code';

  @override
  String get detailGrade => 'Grade';

  @override
  String get detailLowest => 'Lowest';

  @override
  String get detailHighest => 'Highest';

  @override
  String get detailLatest => 'Latest price';

  @override
  String get detailStores => 'Stores';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'About $price $currency for $size';
  }

  @override
  String get detailRegularOnly =>
      'Regular prices from the last 180 days. Sale and card prices are not counted.';

  @override
  String detailSince(String change, String month) {
    return '$change since $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Looked through your last $count saved prices.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Unit price on the label: $price';
  }

  @override
  String get storeWhichOne => 'Which store are you at?';

  @override
  String get storeNoneOfThese => 'None of these';

  @override
  String get offlineBanner => 'Cannot connect. Scans are saved and sent later.';

  @override
  String offlineWaiting(int count) {
    return 'Waiting to send: $count';
  }

  @override
  String get meDebugging => 'Debugging';

  @override
  String get meDebuggingDetail =>
      'Extra tools for looking into problems with the app.';

  @override
  String get fixSavePhoto => 'Save photo to phone';

  @override
  String get fixPhotoSaved => 'Photo saved to Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'The photo could not be saved.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency for $size';
  }

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesIntro =>
      'Write to us about a problem or an idea. Our replies appear here. The app looks for replies when it starts and once an hour while it is open.';

  @override
  String get messagesEmpty => 'No messages yet.';

  @override
  String get messagesHint => 'Your message';

  @override
  String get messagesSend => 'Send';

  @override
  String get messagesYou => 'You';

  @override
  String get messagesNew => 'New';

  @override
  String get messagesLimited =>
      'You have sent many messages today. Please wait for a reply.';

  @override
  String get messagesSendFailed =>
      'The message was not sent. Check your connection and try again.';

  @override
  String get privacyMessagesHeading => 'Messages to us';

  @override
  String get privacyMessagesBody =>
      'If you write to us from the Profile screen, we keep your message and our reply together with your random ID, so that we can answer you. Please do not put your name, contact details or anything private in a message. Only we can read them; they are never shown to other people. We keep them until you delete your data.';
}
