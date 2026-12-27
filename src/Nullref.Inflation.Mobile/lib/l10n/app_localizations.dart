import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('fi'),
    Locale('fr'),
    Locale('hu'),
    Locale('it'),
    Locale('lt'),
    Locale('lv'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('sr'),
    Locale('sv'),
    Locale('uk'),
  ];

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get commonDiscard;

  /// No description provided for @commonKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get commonKeep;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @commonVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get commonVerify;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get commonChange;

  /// No description provided for @commonGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get commonGotIt;

  /// No description provided for @commonTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Scan price'**
  String get commonTakePhoto;

  /// Why the shelf tag gave no product barcode: nothing was read
  ///
  /// In en, this message translates to:
  /// **'No barcode number was read from the tag.'**
  String get fixNoTagNumber;

  /// Why the shelf tag code is ignored: invalid check digit
  ///
  /// In en, this message translates to:
  /// **'The number {code} on the tag is not a complete barcode, so it is not used.'**
  String fixShelfCodeBadCheckDigit(String code);

  /// Why the shelf tag code is ignored: it is an in-store number
  ///
  /// In en, this message translates to:
  /// **'The number {code} on the tag is the shop’s own, not a product barcode.'**
  String fixShelfCodeShopNumber(String code);

  /// Error when deleting a captured price fails
  ///
  /// In en, this message translates to:
  /// **'Could not discard it.'**
  String get fixCouldNotDiscard;

  /// Error when a captured price cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Could not load this price.'**
  String get fixCouldNotRead;

  /// Title of the barcode scanner screen
  ///
  /// In en, this message translates to:
  /// **'Scan the product barcode'**
  String get fixScanTitle;

  /// Link that copies the shelf tag code into the product barcode field
  ///
  /// In en, this message translates to:
  /// **'Same as on the tag: {code}'**
  String fixUseShelfCode(String code);

  /// Title of a card when the two barcodes disagree
  ///
  /// In en, this message translates to:
  /// **'The barcodes on the tag and on the product are different. Which is right?'**
  String get fixBarcodesDiffer;

  /// Two lines showing the shelf tag barcode and the product barcode
  ///
  /// In en, this message translates to:
  /// **'Tag: {tag}\nProduct: {product}'**
  String fixBothCodes(String tag, String product);

  /// Button choosing the shelf tag barcode
  ///
  /// In en, this message translates to:
  /// **'Use the tag\'s code'**
  String get fixUseTagCode;

  /// Button choosing the product barcode
  ///
  /// In en, this message translates to:
  /// **'Use the product\'s code'**
  String get fixUseProductCode;

  /// Note: the barcode was decoded from its bars in the photo
  ///
  /// In en, this message translates to:
  /// **'Read from the photo'**
  String get fixDecodedFromPhoto;

  /// Note: the barcode was read from the digits printed under it
  ///
  /// In en, this message translates to:
  /// **'Read from the printed digits'**
  String get fixReadFromDigits;

  /// Note on where the product barcode came from
  ///
  /// In en, this message translates to:
  /// **'From the price tag'**
  String get fixFromTag;

  /// Note on where the product barcode came from
  ///
  /// In en, this message translates to:
  /// **'Copied from the price tag'**
  String get fixCopiedFromShelf;

  /// Note on where the product barcode came from
  ///
  /// In en, this message translates to:
  /// **'Scanned from the product'**
  String get fixScannedFromProduct;

  /// Error when verifying without a product barcode
  ///
  /// In en, this message translates to:
  /// **'Scan the product\'s barcode to verify this price.'**
  String get fixScanToVerify;

  /// Error when editing a price that has already uploaded
  ///
  /// In en, this message translates to:
  /// **'This price has already been sent.'**
  String get fixAlreadySent;

  /// Error when saving fails
  ///
  /// In en, this message translates to:
  /// **'Could not save.'**
  String get fixCouldNotSave;

  /// Screen title when checking a price
  ///
  /// In en, this message translates to:
  /// **'Verify price'**
  String get fixTitleVerify;

  /// Screen title when editing a price not yet uploaded
  ///
  /// In en, this message translates to:
  /// **'Edit barcodes'**
  String get fixTitleEditBarcodes;

  /// Subtitle: position in the queue of prices to verify
  ///
  /// In en, this message translates to:
  /// **'Next of {total}: {position}'**
  String fixNextOf(int total, int position);

  /// Button that saves edits
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get fixSaveChanges;

  /// Screen reader label of the shelf tag photo
  ///
  /// In en, this message translates to:
  /// **'Shelf tag photo'**
  String get fixPhotoLabel;

  /// Shown when the photo cannot be displayed
  ///
  /// In en, this message translates to:
  /// **'The photo cannot be shown.'**
  String get fixPhotoError;

  /// Number of fields the person should look at
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 field to check} other{{count} fields to check}}'**
  String fixFieldsToCheck(int count);

  /// Shown when a price is locked
  ///
  /// In en, this message translates to:
  /// **'This price can no longer be changed.'**
  String get fixNotEditable;

  /// When the photo was taken; time is already formatted
  ///
  /// In en, this message translates to:
  /// **'Photo taken {time}'**
  String fixPhotoTaken(String time);

  /// Field label: barcode on the shelf tag
  ///
  /// In en, this message translates to:
  /// **'Barcode on the tag'**
  String get fixShelfCodeLabel;

  /// Field label: barcode on the package
  ///
  /// In en, this message translates to:
  /// **'Barcode on the product'**
  String get fixProductBarcodeLabel;

  /// Confirmation that the two barcodes are the same
  ///
  /// In en, this message translates to:
  /// **'Tag and package barcodes match'**
  String get fixBarcodesMatch;

  /// Prompt to scan the barcode on the package
  ///
  /// In en, this message translates to:
  /// **'No product barcode was read. Scan the one on the product.'**
  String get fixNoProductCode;

  /// Button that opens the barcode scanner
  ///
  /// In en, this message translates to:
  /// **'Scan product barcode'**
  String get fixScanProductButton;

  /// Title of a list item that has no product name or barcode
  ///
  /// In en, this message translates to:
  /// **'Label photo'**
  String get fixCardLabelPhoto;

  /// Status of a price still on the phone
  ///
  /// In en, this message translates to:
  /// **'Waiting to upload'**
  String get chipWaiting;

  /// Status of a price being sent
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get chipUploading;

  /// Status of a price the server rejected on upload
  ///
  /// In en, this message translates to:
  /// **'Upload refused'**
  String get chipUploadRefused;

  /// Status of a captured price: unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get modelStatusUnknown;

  /// Status of a captured price: pending
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get modelStatusPending;

  /// Status of a captured price: accepted
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get modelStatusAccepted;

  /// Status of a captured price: needsReview
  ///
  /// In en, this message translates to:
  /// **'Needs details'**
  String get modelStatusNeedsReview;

  /// Status of a captured price: rejected
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get modelStatusRejected;

  /// Status of a captured price: awaitingVerification
  ///
  /// In en, this message translates to:
  /// **'Ready to verify'**
  String get modelStatusAwaitingVerification;

  /// Kind of price: unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get modelPriceTypeUnknown;

  /// Kind of price: regular
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get modelPriceTypeRegular;

  /// Kind of price: promotion
  ///
  /// In en, this message translates to:
  /// **'Promotion'**
  String get modelPriceTypePromotion;

  /// Kind of price: loyalty
  ///
  /// In en, this message translates to:
  /// **'Loyalty card'**
  String get modelPriceTypeLoyalty;

  /// Sale price and the usual price, both formatted with currency
  ///
  /// In en, this message translates to:
  /// **'Sale: {now} (regular {regular})'**
  String tagSale(String now, String regular);

  /// A date printed on the shelf tag
  ///
  /// In en, this message translates to:
  /// **'Date on tag: {date}'**
  String tagDate(String date);

  /// Multi-buy offer: number of items, total price, price each
  ///
  /// In en, this message translates to:
  /// **'Deal: {count} for {total} ({each} each). The price of one on its own may be higher.'**
  String tagDeal(int count, String total, String each);

  /// Last day of the price, as printed
  ///
  /// In en, this message translates to:
  /// **'Price valid until {date}.'**
  String tagValidUntil(String date);

  /// Extra wording printed on the shelf tag
  ///
  /// In en, this message translates to:
  /// **'Tag says: {badge}'**
  String tagSays(String badge);

  /// A barcode guessed from the tag
  ///
  /// In en, this message translates to:
  /// **'Possibly this barcode: {code}'**
  String tagDerived(String code);

  /// Button that accepts the guessed barcode
  ///
  /// In en, this message translates to:
  /// **'Use this barcode'**
  String get tagUseThisCode;

  /// Warning under the barcode
  ///
  /// In en, this message translates to:
  /// **'This barcode differs from the number on the tag.'**
  String get tagDiffers;

  /// Suggested product for this price
  ///
  /// In en, this message translates to:
  /// **'Probably: {name}'**
  String tagProbably(String name);

  /// Button that accepts the suggested product
  ///
  /// In en, this message translates to:
  /// **'Use this'**
  String get tagUseThis;

  /// Screen reader label of the tick beside a value
  ///
  /// In en, this message translates to:
  /// **'Read from the photo'**
  String get entryMarkConfident;

  /// Note under a field whose value needs checking
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get entryMarkCheck;

  /// Note under a field that could not be read
  ///
  /// In en, this message translates to:
  /// **'Not read'**
  String get entryMarkNotRead;

  /// Needs checking, followed by another note about the field
  ///
  /// In en, this message translates to:
  /// **'Check. {note}'**
  String entryMarkCheckWithNote(String note);

  /// Could not be read, followed by another note about the field
  ///
  /// In en, this message translates to:
  /// **'Not read. {note}'**
  String entryMarkNotReadWithNote(String note);

  /// Button that shows the container deposit field
  ///
  /// In en, this message translates to:
  /// **'Add deposit'**
  String get entryAddDeposit;

  /// Field label: container deposit
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get entryDeposit;

  /// Price plus deposit as paid at the till
  ///
  /// In en, this message translates to:
  /// **'At the checkout: {total} {currency}'**
  String entryAtCheckout(String total, String currency);

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get entryPrice;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get entryCurrency;

  /// Field label: price per kilogram or litre as printed
  ///
  /// In en, this message translates to:
  /// **'Unit price on the label (optional)'**
  String get entryUnitPrice;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get entryProductName;

  /// Error: the field must be filled in
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get entryRequired;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'English name'**
  String get entryEnglishName;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'English name (optional)'**
  String get entryEnglishNameOptional;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Brand (optional)'**
  String get entryBrand;

  /// Field label: package size
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get entrySize;

  /// Field label: unit of the package size
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get entryUnit;

  /// Error: barcode check digit is wrong
  ///
  /// In en, this message translates to:
  /// **'This is not a valid UPC or EAN barcode: the length or the check digit is wrong. Check the digits, or clear the field.'**
  String get entryBadBarcode;

  /// Error: an in-store number was entered as product barcode
  ///
  /// In en, this message translates to:
  /// **'This is a shop\'s own number, definitely not a UPC or EAN product barcode. Scan the one on the product.'**
  String get entryShopCode;

  /// Error: not a known currency code
  ///
  /// In en, this message translates to:
  /// **'Unknown code'**
  String get entryUnknownCurrency;

  /// Error: price missing
  ///
  /// In en, this message translates to:
  /// **'Enter the price'**
  String get entryEnterPrice;

  /// Error: this currency has no decimal places
  ///
  /// In en, this message translates to:
  /// **'{currency} has no decimals. Type digits only.'**
  String entryNoDecimals(String currency);

  /// Error: price has too many decimal places
  ///
  /// In en, this message translates to:
  /// **'{decimals, plural, one{Type a price with up to 1 decimal} other{Type a price with up to {decimals} decimals}}'**
  String entryTooManyDecimals(int decimals);

  /// Error: deposit is not a number
  ///
  /// In en, this message translates to:
  /// **'Type the deposit as printed'**
  String get entryDepositAsPrinted;

  /// Error: package size missing
  ///
  /// In en, this message translates to:
  /// **'Enter the size'**
  String get entryEnterSize;

  /// Error: package size is not a plain number
  ///
  /// In en, this message translates to:
  /// **'Type digits only, without thousands marks'**
  String get entryDigitsOnly;

  /// Error: unit missing
  ///
  /// In en, this message translates to:
  /// **'Pick a unit'**
  String get entryPickUnit;

  /// Error: unit price is not a number
  ///
  /// In en, this message translates to:
  /// **'Type the unit price as printed'**
  String get entryUnitPriceAsPrinted;

  /// First of three numbered steps.
  ///
  /// In en, this message translates to:
  /// **'Choose your store'**
  String get camStepStore;

  /// Button of step 2: opens the camera.
  ///
  /// In en, this message translates to:
  /// **'Scan price tags'**
  String get camStepPhotograph;

  /// Third of three numbered steps.
  ///
  /// In en, this message translates to:
  /// **'Check the prices'**
  String get camStepCheck;

  /// Button: pick a picture already on the phone.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get camChooseFromGallery;

  /// Link on the card of prices waiting to be checked.
  ///
  /// In en, this message translates to:
  /// **'Check →'**
  String get camCheckLink;

  /// Button: how many prices could not be uploaded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} could not be sent} other{{count} could not be sent}}'**
  String camNotSent(int count);

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Could not open the gallery.'**
  String get camGalleryFailed;

  /// Error: the chosen file is not an image.
  ///
  /// In en, this message translates to:
  /// **'That file could not be read as a picture.'**
  String get camNotAPicture;

  /// Error: the camera could not be opened.
  ///
  /// In en, this message translates to:
  /// **'Could not use the camera. Check its permission in the settings.'**
  String get camCameraUnavailable;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Could not take the photo.'**
  String get camPhotoFailed;

  /// Error: the photo could not be stored.
  ///
  /// In en, this message translates to:
  /// **'Could not save on this phone. Check free space.'**
  String get camSaveFailed;

  /// Shown when Undo comes too late.
  ///
  /// In en, this message translates to:
  /// **'That one has already been sent.'**
  String get camAlreadySent;

  /// Instruction. 'Take photo' is the button label.
  ///
  /// In en, this message translates to:
  /// **'Point at the price tags and tap Scan price.'**
  String get camHintPoint;

  /// Instruction.
  ///
  /// In en, this message translates to:
  /// **'One tag or a whole shelf, it works either way.'**
  String get camHintShelf;

  /// Instruction. 'Done' is the button label.
  ///
  /// In en, this message translates to:
  /// **'Tap Done when finished, then check the prices.'**
  String get camHintDone;

  /// How many photos have been taken.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 photo} other{{count} photos}}'**
  String camPhotoCount(int count);

  /// Button: pick from the phone's gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get camGallery;

  /// Button: remove the last photo. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Undo last'**
  String get camUndoLast;

  /// Title of the screen where read prices are verified.
  ///
  /// In en, this message translates to:
  /// **'Check prices'**
  String get checkTitle;

  /// Card: how many prices wait to be checked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 price to check} other{{count} prices to check}}'**
  String checkPricesToCheck(int count);

  /// How many photos are still being uploaded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} still sending.} other{{count} still sending.}}'**
  String checkStillSending(int count);

  /// Error, followed by one line per item.
  ///
  /// In en, this message translates to:
  /// **'Could not verify, pull down and try again:\n{names}'**
  String checkVerifyFailedRetry(String names);

  /// Error, followed by one line per item.
  ///
  /// In en, this message translates to:
  /// **'Could not verify:\n{names}'**
  String checkVerifyFailed(String names);

  /// Shown when no price was read.
  ///
  /// In en, this message translates to:
  /// **'No price'**
  String get checkNoPrice;

  /// Note under a price to check.
  ///
  /// In en, this message translates to:
  /// **'Needs product barcode'**
  String get checkNeedsBarcode;

  /// Note under a price to check.
  ///
  /// In en, this message translates to:
  /// **'Barcodes differ'**
  String get checkBarcodesDiffer;

  /// Note under a price to check.
  ///
  /// In en, this message translates to:
  /// **'Needs a look'**
  String get checkNeedsLook;

  /// Heading over photos whose price cannot be checked yet.
  ///
  /// In en, this message translates to:
  /// **'Not ready yet ({count})'**
  String checkProcessingHeading(int count);

  /// A photo not yet read.
  ///
  /// In en, this message translates to:
  /// **'Photo taken at {time}'**
  String checkPhotoTaken(String time);

  /// Under a photo still being uploaded.
  ///
  /// In en, this message translates to:
  /// **'Sending. You can check the price later.'**
  String get checkPhotoSending;

  /// Under a photo the server is reading.
  ///
  /// In en, this message translates to:
  /// **'Processing. You can check the price later.'**
  String get checkPhotoProcessing;

  /// Empty state.
  ///
  /// In en, this message translates to:
  /// **'Nothing to check yet. Photos are read after they are sent; pull down to look again.'**
  String get checkNothing;

  /// Heading over prices that need attention.
  ///
  /// In en, this message translates to:
  /// **'Need a look ({count})'**
  String checkNeedHeading(int count);

  /// Heading over prices whose calculated unit price differs from the tag's.
  ///
  /// In en, this message translates to:
  /// **'Price discrepancy ({count})'**
  String checkDiscrepancyHeading(int count);

  /// Under a price whose calculated unit price differs from the tag's.
  ///
  /// In en, this message translates to:
  /// **'Does not match the tag\'s unit price'**
  String get checkNeedsDiscrepancy;

  /// Button: discard every price in one list.
  ///
  /// In en, this message translates to:
  /// **'Dismiss all'**
  String get checkDismissAll;

  /// Question before discarding a whole list.
  ///
  /// In en, this message translates to:
  /// **'Dismiss all ({count})?'**
  String checkDismissTitle(int count);

  /// Said before discarding a whole list.
  ///
  /// In en, this message translates to:
  /// **'Nothing here has been recorded. Dismissing removes these prices and their photos for good.'**
  String get checkDismissMessage;

  /// Shown when some prices could not be discarded.
  ///
  /// In en, this message translates to:
  /// **'Could not dismiss:\n{names}'**
  String checkDismissFailed(String names);

  /// Heading over prices ready to accept.
  ///
  /// In en, this message translates to:
  /// **'Ready ({count})'**
  String checkReadyHeading(int count);

  /// Button: open the prices that need attention.
  ///
  /// In en, this message translates to:
  /// **'Look at {count}'**
  String checkLookAt(int count);

  /// Button: verify every price without doubts.
  ///
  /// In en, this message translates to:
  /// **'Accept all'**
  String get checkAcceptAll;

  /// Button: verify every price without doubts, with their number.
  ///
  /// In en, this message translates to:
  /// **'Accept all ({count})'**
  String checkAcceptAllCount(int count);

  /// Snackbar: nothing can be accepted; flags is a comma-separated list of reasons.
  ///
  /// In en, this message translates to:
  /// **'Each needs a look first: {flags}.'**
  String checkEachNeedsLook(String flags);

  /// Part of a comma-separated summary after accepting.
  ///
  /// In en, this message translates to:
  /// **'Accepted {count}'**
  String checkSummaryAccepted(int count);

  /// Part of a comma-separated summary after accepting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} needs a look} other{{count} need a look}}'**
  String checkSummaryNeedLook(int count);

  /// Part of a comma-separated summary after accepting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} failed} other{{count} failed}}'**
  String checkSummaryFailed(int count);

  /// Question before accepting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Accept 1 price?} other{Accept {count} prices?}}'**
  String checkConfirmAccept(int count);

  /// How many are not accepted; why is a list of reasons with counts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} stay in the list: {why}.} other{{count} stay in the list: {why}.}}'**
  String checkStayInList(int count, String why);

  /// Button: confirm accepting this many.
  ///
  /// In en, this message translates to:
  /// **'Accept {count}'**
  String checkAcceptCount(int count);

  /// Title of a confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Discard this price?'**
  String get checkDiscardTitle;

  /// Text of a confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'It has not been recorded. Discarding removes it and its photo for good.'**
  String get checkDiscardMessage;

  /// Reason a price needs a look; used in a comma-separated list.
  ///
  /// In en, this message translates to:
  /// **'not ready'**
  String get checkFlagNotReady;

  /// Reason a price needs a look.
  ///
  /// In en, this message translates to:
  /// **'product barcode needed'**
  String get checkFlagProductBarcode;

  /// Reason a price needs a look.
  ///
  /// In en, this message translates to:
  /// **'barcodes differ'**
  String get checkFlagBarcodesDiffer;

  /// Reason a price needs a look.
  ///
  /// In en, this message translates to:
  /// **'no price'**
  String get checkFlagNoPrice;

  /// Reason a price needs a look.
  ///
  /// In en, this message translates to:
  /// **'no currency'**
  String get checkFlagNoCurrency;

  /// Reason a price needs a look.
  ///
  /// In en, this message translates to:
  /// **'no name'**
  String get checkFlagNoName;

  /// Reason a price needs a look.
  ///
  /// In en, this message translates to:
  /// **'no size'**
  String get checkFlagNoSize;

  /// Reason: the price is doubtful.
  ///
  /// In en, this message translates to:
  /// **'price to check'**
  String get checkFlagPrice;

  /// Reason: the currency is doubtful.
  ///
  /// In en, this message translates to:
  /// **'currency to check'**
  String get checkFlagCurrency;

  /// Reason: the bottle deposit is doubtful.
  ///
  /// In en, this message translates to:
  /// **'deposit to check'**
  String get checkFlagDeposit;

  /// Reason: the package size is doubtful.
  ///
  /// In en, this message translates to:
  /// **'size to check'**
  String get checkFlagSize;

  /// Reason: the unit is doubtful.
  ///
  /// In en, this message translates to:
  /// **'unit to check'**
  String get checkFlagUnit;

  /// Reason: the product name is doubtful.
  ///
  /// In en, this message translates to:
  /// **'name to check'**
  String get checkFlagName;

  /// Reason: the sale date is doubtful.
  ///
  /// In en, this message translates to:
  /// **'sale date to check'**
  String get checkFlagSaleDate;

  /// Reason: the server marked it for review.
  ///
  /// In en, this message translates to:
  /// **'please check'**
  String get checkFlagReview;

  /// Screen title.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// Filter choice.
  ///
  /// In en, this message translates to:
  /// **'To check'**
  String get historyFilterToCheck;

  /// Filter choice.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get historyFilterInProgress;

  /// Filter choice.
  ///
  /// In en, this message translates to:
  /// **'Problems'**
  String get historyFilterProblems;

  /// Filter choice.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get historyFilterAll;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Could not read your prices.'**
  String get historyReadFailed;

  /// Text of a confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'It has not been sent yet. Discarding removes it and its photo from this phone for good.'**
  String get historyDiscardMessage;

  /// Warning about damaged saved prices.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} saved price(s) on this phone could not be read.} other{{count} saved price(s) on this phone could not be read.}}'**
  String historyUnreadable(int count);

  /// Heading with the number of prices to check.
  ///
  /// In en, this message translates to:
  /// **'To check ({count})'**
  String historyToCheckHeading(int count);

  /// Heading over the list.
  ///
  /// In en, this message translates to:
  /// **'Your prices'**
  String get historyYourPrices;

  /// Button: how many have problems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 problem} other{{count} problems}}'**
  String historyProblemCount(int count);

  /// Button: how many are in progress.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} in progress} other{{count} in progress}}'**
  String historyInProgressCount(int count);

  /// Empty state.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get historyEmpty;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get historyLoadMore;

  /// Tooltip of the filter menu.
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get historyFilterTooltip;

  /// Name of a saved item that is only a photo.
  ///
  /// In en, this message translates to:
  /// **'Label photo'**
  String get historyLabelPhoto;

  /// Button: upload again now.
  ///
  /// In en, this message translates to:
  /// **'Retry now'**
  String get historyRetryNow;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in. Try again in a minute.'**
  String get netBadSignIn;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again in a minute.'**
  String get netUnexpectedReply;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'This took too long. Try again.'**
  String get netTimeout;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Check your signal and try again.'**
  String get netUnreachable;

  /// Error message with the HTTP status.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again in a minute.'**
  String get netRequestFailed;

  /// Error message with the HTTP status.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again in a minute.'**
  String get netServerProblem;

  /// Why an upload was refused.
  ///
  /// In en, this message translates to:
  /// **'The photo for this price is missing.'**
  String get netPhotoMissing;

  /// Why an upload is waiting.
  ///
  /// In en, this message translates to:
  /// **'The upload failed.'**
  String get netUploadFailed;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Could not update the product list.'**
  String get netCatalogFailed;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off.'**
  String get netLocationOff;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Location permission is needed to find the store you are in.'**
  String get netLocationNeeded;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Allow it in the app settings.'**
  String get netLocationBlocked;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Only approximate location is allowed. Turn on precise location in the app settings.'**
  String get netLocationApproximate;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Could not get your position. Move near a window and try again.'**
  String get netLocationNoFix;

  /// Shown for an item with no name.
  ///
  /// In en, this message translates to:
  /// **'Unnamed item'**
  String get listUnnamedItem;

  /// Spoken label of a progress spinner.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get listLoading;

  /// Button on an error card.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get listRetry;

  /// Bottom bar tab: add prices. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get listNavAdd;

  /// Bottom bar tab. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get listNavProducts;

  /// Bottom bar tab: profile and settings. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get listNavMe;

  /// Bottom bar tab: how to use the app. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get listNavInfo;

  /// Title of the instructions page.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get infoTitle;

  /// Heading of the numbered steps.
  ///
  /// In en, this message translates to:
  /// **'Scanning prices, step by step'**
  String get infoStepsHeading;

  /// Step 1. {scanTab} is the bottom tab name for scanning.
  ///
  /// In en, this message translates to:
  /// **'Open the {scanTab} tab and choose the store you are in. Always choose the store, so prices are filed under the right shop.'**
  String infoStep1(String scanTab);

  /// Step 2. {scanTags} is the button that opens the camera; {done} is the button that ends scanning.
  ///
  /// In en, this message translates to:
  /// **'Tap “{scanTags}” and photograph the price tags. Take as many photos as you like, then tap “{done}”.'**
  String infoStep2(String scanTags, String done);

  /// Step 3. {verify} and {acceptAll} are button names on the check page.
  ///
  /// In en, this message translates to:
  /// **'Check the prices. Tap “{verify}” to look at one price, or “{acceptAll}” when every price reads clearly.'**
  String infoStep3(String verify, String acceptAll);

  /// Heading above the picture of one price tag.
  ///
  /// In en, this message translates to:
  /// **'One price tag'**
  String get infoTagHeading;

  /// Advice for photographing one price tag.
  ///
  /// In en, this message translates to:
  /// **'Fill the frame with the tag so the price and barcode are sharp. Stores shown with the barcode symbol in the store list print the product\'s barcode (UPC) on the price tag. For those stores the tag alone has everything needed, so you do not need to include the product. For other stores, include the product so its barcode shows too.'**
  String get infoTagBody;

  /// Heading above the picture of several tags.
  ///
  /// In en, this message translates to:
  /// **'Several price tags'**
  String get infoShelfHeading;

  /// Advice for photographing a shelf of tags.
  ///
  /// In en, this message translates to:
  /// **'Photograph a whole shelf at once. Every tag becomes its own price. Step back until all the tags fit, and hold the phone steady.'**
  String get infoShelfBody;

  /// Heading above the picture of scanning a product barcode.
  ///
  /// In en, this message translates to:
  /// **'Scanning a barcode'**
  String get infoBarcodeHeading;

  /// Advice for scanning a barcode.
  ///
  /// In en, this message translates to:
  /// **'Only needed in stores without the barcode symbol, where the price tag has no product barcode. Scan the barcode on the package and hold it inside the frame.'**
  String get infoBarcodeBody;

  /// Heading of the short tips.
  ///
  /// In en, this message translates to:
  /// **'Good to know'**
  String get infoTipsHeading;

  /// Tip about photos being kept on the phone and sent later.
  ///
  /// In en, this message translates to:
  /// **'Photos are kept on your phone and sent when there is a connection.'**
  String get infoTip1;

  /// Tip about unclear prices.
  ///
  /// In en, this message translates to:
  /// **'Prices that are unclear are left for you to look at.'**
  String get infoTip2;

  /// A length of time below one minute.
  ///
  /// In en, this message translates to:
  /// **'under 1 min'**
  String get utilUnderMinute;

  /// A length of time in minutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String utilMinutes(int minutes);

  /// A length of time in whole hours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String utilHours(int hours);

  /// A length of time in hours and minutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String utilHoursMinutes(int hours, int minutes);

  /// Title of the privacy and terms screen, and the link to it
  ///
  /// In en, this message translates to:
  /// **'Privacy and terms'**
  String get privacyTitle;

  /// Privacy screen: section heading "Who you are"
  ///
  /// In en, this message translates to:
  /// **'Who you are'**
  String get privacyWhoHeading;

  /// Privacy screen: text of the section "Who you are". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'We do not ask for your name, email or phone number, and there is no account to sign into. The app gives each install a random ID so the server knows which scans came from the same app. Reinstalling makes a new one.'**
  String get privacyWhoBody;

  /// Privacy screen: section heading "What we keep"
  ///
  /// In en, this message translates to:
  /// **'What we keep'**
  String get privacyKeepHeading;

  /// Privacy screen: text of the section "What we keep". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'For each scan: the barcodes, price and product details, the store, the time and your random ID. From these the server also groups your scans into sessions, so it holds which stores that ID scanned in, and when. Technical logs record the ID with each request. When a phone first registers, the server also records its internet address, to spot mass sign-ups. The address is deleted after 30 days, or at once when you delete your data.'**
  String get privacyKeepBody;

  /// Privacy screen: section heading "No ads, no tracking"
  ///
  /// In en, this message translates to:
  /// **'No ads, no tracking'**
  String get privacyNoAdsHeading;

  /// Privacy screen: text of the section "No ads, no tracking". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'There is no advertising, and we add no analytics or tracking of our own. The app never reads your location in the background, and it stops sending scans while it is out of sight.'**
  String get privacyNoAdsBody;

  /// Privacy screen: section heading "Location"
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get privacyLocationHeading;

  /// Privacy screen: text of the section "Location". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'Location is read only while you use the app: when you open the Scan prices screen, start a scan, or choose or add a store. It is used to find the store you are in. The server gets your position to list nearby stores, and when you add a store it is saved as that store\'s location. Scans are saved with the store, not with your position. The phone remembers nearby stores, where you looked for them, and the store you last chose with your position at the time.'**
  String get privacyLocationBody;

  /// Privacy screen: section heading "Photos"
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get privacyPhotosHeading;

  /// Privacy screen: text of the section "Photos". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'A photo is sent only when the product is not already known or you have not confirmed a price. The server strips its hidden details, such as where and when it was taken, and deletes it once the label has been dealt with. An hourly clean-up deletes any photo older than an hour. A photo waiting to be sent stays on your phone until it is sent or you discard it. So that you can check a price against it, your phone also keeps a copy until the price is verified, discarded or recorded, and no longer than 7 days. To get the label information, the server may send the photo to an outside AI service, which has its own rules for how long it keeps it. Photograph shelf tags and products, not people.'**
  String get privacyPhotosBody;

  /// Privacy screen: section heading "Other companies"
  ///
  /// In en, this message translates to:
  /// **'Other companies'**
  String get privacyCompaniesHeading;

  /// Privacy screen: text of the section "Other companies". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'Barcodes and text are read on your phone with Google\'s ML Kit. Google collects diagnostic and usage data from it, such as your phone model and how well it performed, and may send it when the app is closed. Your phone\'s own address lookup, run by its maker or Google, is used when you add a store. At a Walmart or Target in the US, your phone may open the shop\'s own website to find a product\'s barcode from the number on its price tag. The shop then sees your phone\'s internet address and what your phone says it is, as when you browse its site.'**
  String get privacyCompaniesBody;

  /// Privacy screen: section heading "Deleting your data"
  ///
  /// In en, this message translates to:
  /// **'Deleting your data'**
  String get privacyDeletingHeading;

  /// Privacy screen: text of the section "Deleting your data". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'\'Delete my data\' on the profile screen removes your scans, sessions and random ID from the server and this phone. Stores and product names you added stay, with nothing that says who added them.'**
  String get privacyDeletingBody;

  /// Privacy screen: section heading "Contact"
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacyContactHeading;

  /// Privacy screen: text of the section "Contact". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'Questions about this text, or about data held on the server: cdavis@nullref.io. We cannot look up your scans by name, because the server does not know your name. Use \'Delete my data\' to remove them.'**
  String get privacyContactBody;

  /// Privacy screen: section heading "Terms of use"
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get privacyTermsHeading;

  /// Privacy screen: text of the section "Terms of use". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'Prices you send may be shown to others and used in price statistics, without your ID. Send only what you saw yourself, and follow the rules of the store you are in. We may refuse entries or block an app that sends false or abusive ones. Prices come from shoppers and may be wrong or out of date, so do not rely on them.'**
  String get privacyTermsBody;

  /// Privacy screen: section heading "Store data"
  ///
  /// In en, this message translates to:
  /// **'Store data'**
  String get privacyStoreDataHeading;

  /// Privacy screen: text of the section "Store data". Legal wording, translate faithfully
  ///
  /// In en, this message translates to:
  /// **'Store names and locations include data from OpenStreetMap, © OpenStreetMap contributors, and from Overture Maps.'**
  String get privacyStoreDataBody;

  /// Title of the confirmation dialog for deleting all data
  ///
  /// In en, this message translates to:
  /// **'Delete your data?'**
  String get meDeleteTitle;

  /// Message of the delete-data confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Your scans, sessions, levels and ID are removed from the server, and scans waiting on this phone are dropped. This cannot be undone.'**
  String get meDeleteMessage;

  /// Button that confirms deleting all data
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get meDeleteConfirm;

  /// Snackbar after the data was deleted
  ///
  /// In en, this message translates to:
  /// **'Your data has been deleted.'**
  String get meDeleted;

  /// Title of the confirmation dialog for changing the device ID
  ///
  /// In en, this message translates to:
  /// **'Change your device ID?'**
  String get meChangeIdTitle;

  /// Message of that dialog: changing the ID is the same as a new account, old data stays with the old ID, once a day
  ///
  /// In en, this message translates to:
  /// **'This is the same as creating a new account. You get a new ID, and your scans, sessions and levels stay with the old ID, which you cannot get back. You can do this once a day.'**
  String get meChangeIdMessage;

  /// Button that confirms changing the device ID
  ///
  /// In en, this message translates to:
  /// **'Change ID'**
  String get meChangeIdConfirm;

  /// Snackbar after the device ID was changed
  ///
  /// In en, this message translates to:
  /// **'You now have a new device ID.'**
  String get meIdChanged;

  /// Snackbar when the ID was changed less than a day ago
  ///
  /// In en, this message translates to:
  /// **'You can change your ID once a day. Try again later.'**
  String get meIdChangeLimited;

  /// Snackbar when deleting failed; reason is the server message
  ///
  /// In en, this message translates to:
  /// **'Nothing was deleted. {reason}'**
  String meNothingDeleted(String reason);

  /// Label of the row showing which build of the app this is
  ///
  /// In en, this message translates to:
  /// **'App build'**
  String get meAppBuild;

  /// Snackbar after copying the app build
  ///
  /// In en, this message translates to:
  /// **'App build copied.'**
  String get meAppBuildCopied;

  /// Label of the row showing which server version is running
  ///
  /// In en, this message translates to:
  /// **'Server build'**
  String get meServerBuild;

  /// Shown as the server or app build when it is not known
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get meServerBuildUnknown;

  /// Snackbar after copying the server build
  ///
  /// In en, this message translates to:
  /// **'Server build copied.'**
  String get meServerBuildCopied;

  /// Statistic tile label: number of scans sent
  ///
  /// In en, this message translates to:
  /// **'Scans sent'**
  String get meScansSent;

  /// Statistic tile label: scans waiting for the person to check
  ///
  /// In en, this message translates to:
  /// **'To check'**
  String get meToCheck;

  /// Statistic tile label: scans accepted
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get meAccepted;

  /// Statistic tile label: scans the server is still processing
  ///
  /// In en, this message translates to:
  /// **'Being processed'**
  String get meBeingProcessed;

  /// Row that deletes all of the person's data
  ///
  /// In en, this message translates to:
  /// **'Delete my data'**
  String get meDeleteData;

  /// Link to the history of scans
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get meHistory;

  /// Switch title: allow choosing photos from the gallery
  ///
  /// In en, this message translates to:
  /// **'Allow photo uploads'**
  String get meAllowUploads;

  /// Explanation under the photo uploads switch
  ///
  /// In en, this message translates to:
  /// **'Off: only photos taken with the camera can be sent. On: you can also choose photos from your gallery.'**
  String get meAllowUploadsDetail;

  /// Heading of the collapsed advanced section
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get meAdvanced;

  /// Link to and title of the list of captures sent to the server
  ///
  /// In en, this message translates to:
  /// **'Sent captures'**
  String get meSentCaptures;

  /// Heading of the collapsed details section
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get meDetails;

  /// Row title: the person has an anonymous account
  ///
  /// In en, this message translates to:
  /// **'Anonymous contributor'**
  String get meAnonymous;

  /// Row subtitle under "Anonymous contributor"
  ///
  /// In en, this message translates to:
  /// **'No name or email is stored.'**
  String get meNoName;

  /// Row label: date the account began
  ///
  /// In en, this message translates to:
  /// **'Signed up'**
  String get meSignedUp;

  /// Row label: number of different products scanned
  ///
  /// In en, this message translates to:
  /// **'Different products'**
  String get meDifferentProducts;

  /// Row label: number of different stores scanned in
  ///
  /// In en, this message translates to:
  /// **'Different stores'**
  String get meDifferentStores;

  /// Row label: average scans in one store visit
  ///
  /// In en, this message translates to:
  /// **'Scans per session'**
  String get meScansPerSession;

  /// Row label: total time spent scanning
  ///
  /// In en, this message translates to:
  /// **'Time scanning'**
  String get meTimeScanning;

  /// Row label: number of captures not yet uploaded
  ///
  /// In en, this message translates to:
  /// **'Waiting on this phone'**
  String get meWaiting;

  /// Row title: the anonymous ID of this install
  ///
  /// In en, this message translates to:
  /// **'Device ID'**
  String get meDeviceId;

  /// Title of the scan sessions screen, and the link and row label for it
  ///
  /// In en, this message translates to:
  /// **'Scan sessions'**
  String get sessionTitle;

  /// Title of the appearance screen, and the link to it
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get lookTitle;

  /// Heading above the light/dark theme choice
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get lookTheme;

  /// Theme choice: light
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lookLight;

  /// Theme choice: dark
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get lookDark;

  /// Theme choice: follow the phone setting
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get lookPhone;

  /// Explains the "Phone" theme choice; use the same word as lookPhone
  ///
  /// In en, this message translates to:
  /// **'\"Phone\" follows the light or dark setting of the phone.'**
  String get lookPhoneNote;

  /// Snackbar: a new store could not be saved yet
  ///
  /// In en, this message translates to:
  /// **'The store will be sent with your first price.'**
  String get storeSentLater;

  /// Form error: field must be filled in
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get storeRequired;

  /// Title of the add-store screen and button that opens it
  ///
  /// In en, this message translates to:
  /// **'Add a store'**
  String get storeAddTitle;

  /// Loading label while the address of the position is looked up
  ///
  /// In en, this message translates to:
  /// **'Reading the address'**
  String get storeReadingAddress;

  /// Field label: name of the store (also used to search stores)
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get storeName;

  /// Field label: retail chain
  ///
  /// In en, this message translates to:
  /// **'Chain (optional)'**
  String get storeChain;

  /// Field label: town or city
  ///
  /// In en, this message translates to:
  /// **'Town or city'**
  String get storeCity;

  /// Field label: state or county
  ///
  /// In en, this message translates to:
  /// **'State or county (optional)'**
  String get storeState;

  /// Field label: region
  ///
  /// In en, this message translates to:
  /// **'Region (optional)'**
  String get storeRegion;

  /// Field label: two-letter country code
  ///
  /// In en, this message translates to:
  /// **'Country code'**
  String get storeCountry;

  /// Helper text under the country code field
  ///
  /// In en, this message translates to:
  /// **'Two letters, such as EE or US'**
  String get storeCountryHelp;

  /// Form error: country code must be two letters
  ///
  /// In en, this message translates to:
  /// **'Two letters'**
  String get storeCountryError;

  /// Button that saves the new store
  ///
  /// In en, this message translates to:
  /// **'Add store'**
  String get storeAddButton;

  /// Error when the phone position cannot be read
  ///
  /// In en, this message translates to:
  /// **'Could not get your position.'**
  String get storePositionFailed;

  /// Error when the store list cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Could not load stores.'**
  String get storeLoadFailed;

  /// Detail under a remembered store
  ///
  /// In en, this message translates to:
  /// **'{city} · seen here before'**
  String storeSeenBefore(String city);

  /// Detail under a store added on this phone
  ///
  /// In en, this message translates to:
  /// **'{city} · added on this phone'**
  String storeAddedHere(String city);

  /// Label of the search radius dropdown
  ///
  /// In en, this message translates to:
  /// **'Within'**
  String get storeWithin;

  /// Button opening the phone settings for location
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get storeOpenSettings;

  /// Loading label of the store picker
  ///
  /// In en, this message translates to:
  /// **'Finding stores near you'**
  String get storeFinding;

  /// Empty state after a name search
  ///
  /// In en, this message translates to:
  /// **'No store with that name within {distance}.'**
  String storeNoNameMatch(String distance);

  /// Empty state: no stores in the radius
  ///
  /// In en, this message translates to:
  /// **'No store is known within {distance}.'**
  String storeNoneKnown(String distance);

  /// Empty state when offline and nothing is remembered
  ///
  /// In en, this message translates to:
  /// **'No store from earlier visits is near here.'**
  String get storeNoneRemembered;

  /// Error when the product list cannot be read
  ///
  /// In en, this message translates to:
  /// **'Could not read the products.'**
  String get productReadFailed;

  /// Button and scanner title: scan a product barcode
  ///
  /// In en, this message translates to:
  /// **'Scan a product'**
  String get productScan;

  /// Snackbar for a product nobody has recorded; Capture is the name of a tab
  ///
  /// In en, this message translates to:
  /// **'No one has recorded this product yet. Scan its price tag on the Scan tab to add the first price.'**
  String get productUnknown;

  /// Snackbar when the lookup fails
  ///
  /// In en, this message translates to:
  /// **'Could not look the product up. Check your signal.'**
  String get productLookupFailed;

  /// Button label while a product is looked up
  ///
  /// In en, this message translates to:
  /// **'Looking up...'**
  String get productLookingUp;

  /// First half of the List / Trends switch on the products screen
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get productTitle;

  /// Second half of the Products / Trends switch
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get productTrends;

  /// Label of the product search field
  ///
  /// In en, this message translates to:
  /// **'Product name or UPC'**
  String get productSearch;

  /// Empty state of the product search
  ///
  /// In en, this message translates to:
  /// **'No products found.'**
  String get productNoneFound;

  /// Button that loads the next page of a list
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get productLoadMore;

  /// Status while the offline product list updates
  ///
  /// In en, this message translates to:
  /// **'Updating the product list on this phone...'**
  String get productListUpdating;

  /// Status before the first product list download
  ///
  /// In en, this message translates to:
  /// **'The product list is not on this phone yet.'**
  String get productListMissing;

  /// Screen reader label of the update progress bar
  ///
  /// In en, this message translates to:
  /// **'Updating the product list'**
  String get productListProgress;

  /// Error after a failed update; error is the reason
  ///
  /// In en, this message translates to:
  /// **'Could not update the product list. {error}'**
  String productListFailed(String error);

  /// Error when a product's prices cannot be read
  ///
  /// In en, this message translates to:
  /// **'Could not read the prices.'**
  String get trendReadPricesFailed;

  /// Error when the price trend cannot be read
  ///
  /// In en, this message translates to:
  /// **'Could not read the price trend.'**
  String get trendReadFailed;

  /// Title of the price screen when the product name is unknown
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get trendTitle;

  /// Empty state; Capture is the name of a tab
  ///
  /// In en, this message translates to:
  /// **'No prices recorded for this product yet. Scan its shelf tag on the Scan tab to add the first one.'**
  String get trendNoPrices;

  /// Heading of the typical price card; country is a country code
  ///
  /// In en, this message translates to:
  /// **'{country} · typical price'**
  String trendTypicalPrice(String country);

  /// A price per unit, e.g. 1.20 EUR per kg
  ///
  /// In en, this message translates to:
  /// **'{price} {currency} per {unit}'**
  String trendPricePerUnit(String price, String currency, String unit);

  /// Lowest to highest price
  ///
  /// In en, this message translates to:
  /// **'Range {low} to {high}'**
  String trendRange(String low, String high);

  /// How much data the typical price rests on
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 price} other{{count} prices}} from {stores, plural, one{1 store} other{{stores} stores}}, latest {date}'**
  String trendBasis(int count, int stores, String date);

  /// Warning that there is little data
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Only one price so far, so it may not be typical.} other{Only {count} prices so far, so treat this with care.}}'**
  String trendFewPrices(int count);

  /// Warning that the prices are old
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{These prices are 1 day old.} other{These prices are {days} days old.}}'**
  String trendOldPrices(int days);

  /// Number of prices behind a figure
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 price} other{{count} prices}}'**
  String trendPriceCount(int count);

  /// Heading of the regional price list
  ///
  /// In en, this message translates to:
  /// **'By region, per {unit}'**
  String trendByRegion(String unit);

  /// Row for the whole country in the regional list
  ///
  /// In en, this message translates to:
  /// **'Whole country'**
  String get trendWholeCountry;

  /// The chosen area has no price history
  ///
  /// In en, this message translates to:
  /// **'No prices here yet.'**
  String get trendNoPricesHere;

  /// Only one month of data exists
  ///
  /// In en, this message translates to:
  /// **'A trend needs prices from two different months. So far there is only {month}.'**
  String trendNeedsTwoMonths(String month);

  /// Screen reader description of the price chart
  ///
  /// In en, this message translates to:
  /// **'Median price per {unit} by month, from {first} to {last}'**
  String trendChartLabel(String unit, String first, String last);

  /// Under a month: number of prices and typical pack size
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 price} other{{count} prices}} · pack {size} {unit}'**
  String trendMonthDetail(int count, String size, String unit);

  /// Warning about shrinking pack size
  ///
  /// In en, this message translates to:
  /// **'The pack got smaller.'**
  String get trendPackSmaller;

  /// Heading of the trend card; area is a country code or region name
  ///
  /// In en, this message translates to:
  /// **'{area} over time, per {unit}'**
  String trendOverTime(String area, String unit);

  /// Error when the person's own prices cannot be read
  ///
  /// In en, this message translates to:
  /// **'Could not read your prices.'**
  String get trendMineFailed;

  /// Empty state of the trends view
  ///
  /// In en, this message translates to:
  /// **'Nothing to compare yet. A product appears here once it has prices in two different months.'**
  String get trendNothingToCompare;

  /// Caption under the median price change
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Change in unit price of the 1 product you scanned} other{Middle change in unit price over {count} products you scanned}}'**
  String trendMedianChange(int count);

  /// First and latest unit price of a product
  ///
  /// In en, this message translates to:
  /// **'{first} to {latest} {currency} per {unit}'**
  String trendItemPrices(
    String first,
    String latest,
    String currency,
    String unit,
  );

  /// First and latest month compared
  ///
  /// In en, this message translates to:
  /// **'{first} to {latest}'**
  String trendItemMonths(String first, String latest);

  /// Number of scans in a store visit
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 scan} other{{count} scans}}'**
  String sessionScans(int count);

  /// Notice about scans not yet uploaded
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} scan(s) still on this phone are not counted yet.} other{{count} scan(s) still on this phone are not counted yet.}}'**
  String sessionOnPhone(int count);

  /// Empty state of the sessions screen
  ///
  /// In en, this message translates to:
  /// **'No scan sessions yet.'**
  String get sessionNone;

  /// Button that loads the next page of sessions
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get sessionLoadMore;

  /// Tooltip of the status filter on sent captures
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get sentFilterTooltip;

  /// Status filter choice showing everything
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get sentFilterAll;

  /// Tooltip of the button on sent captures, and title of the dialog, that explains the status icons
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get sentLegend;

  /// Empty state of sent captures
  ///
  /// In en, this message translates to:
  /// **'Nothing sent yet.'**
  String get sentNothing;

  /// Button that loads the next page of sent captures
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get sentLoadMore;

  /// Default title of the barcode scanner
  ///
  /// In en, this message translates to:
  /// **'Scan the barcode'**
  String get scanTitle;

  /// Scanner message for a misread barcode
  ///
  /// In en, this message translates to:
  /// **'That barcode did not read correctly. Keep trying.'**
  String get scanBadRead;

  /// Scanner message for a store-internal barcode
  ///
  /// In en, this message translates to:
  /// **'That is a shop\'s own code, not the product barcode.'**
  String get scanShopCode;

  /// Scanner instruction
  ///
  /// In en, this message translates to:
  /// **'Hold the barcode inside the frame.'**
  String get scanHold;

  /// Button leaving the scanner without scanning an optional code
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get scanSkip;

  /// Scanner error without camera access
  ///
  /// In en, this message translates to:
  /// **'The camera is not available. Allow camera access in the app settings.'**
  String get scanNoCamera;

  /// Tooltip of the flashlight button
  ///
  /// In en, this message translates to:
  /// **'Torch'**
  String get scanTorch;

  /// Shown before the first award level is earned
  ///
  /// In en, this message translates to:
  /// **'No level yet'**
  String get awardNoLevel;

  /// Screen reader label of the level progress bar
  ///
  /// In en, this message translates to:
  /// **'Progress to the next level'**
  String get awardProgressLabel;

  /// Shown at the highest award level
  ///
  /// In en, this message translates to:
  /// **'You have reached the top level.'**
  String get awardTop;

  /// Progress to the next level; level is its name
  ///
  /// In en, this message translates to:
  /// **'{scans} of {target, plural, one{1 scan} other{{target} scans}}. {remaining} to go to {level}.'**
  String awardProgress(int scans, int target, int remaining, String level);

  /// Screen reader label: level earned
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get awardEarned;

  /// Screen reader label: level not earned
  ///
  /// In en, this message translates to:
  /// **'Not yet earned'**
  String get awardNotEarned;

  /// Scans needed for a level
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 scan} other{{count} scans}}'**
  String awardScans(int count);

  /// Name of an award level
  ///
  /// In en, this message translates to:
  /// **'Window Shopper'**
  String get awardWindowShopper;

  /// Name of an award level
  ///
  /// In en, this message translates to:
  /// **'Bargain Hunter'**
  String get awardBargainHunter;

  /// Name of an award level
  ///
  /// In en, this message translates to:
  /// **'Price Sleuth'**
  String get awardPriceSleuth;

  /// Name of an award level
  ///
  /// In en, this message translates to:
  /// **'Market Watcher'**
  String get awardMarketWatcher;

  /// Name of an award level
  ///
  /// In en, this message translates to:
  /// **'Inflation Oracle'**
  String get awardInflationOracle;

  /// Number of weeks in a row with a scan
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 week streak} other{{count} week streak}}'**
  String awardStreak(int count);

  /// Screen reader label of the weekly progress bar
  ///
  /// In en, this message translates to:
  /// **'Progress to the weekly goal'**
  String get awardWeekProgressLabel;

  /// The weekly goal has been reached
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Weekly goal met: 1 scan.} other{Weekly goal met: {count} scans.}}'**
  String awardGoalMet(int count);

  /// Progress toward the weekly goal
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal, plural, one{1 scan} other{{goal} scans}} this week.'**
  String awardWeekProgress(int done, int goal);

  /// Debug builds only; server is Local or Production
  ///
  /// In en, this message translates to:
  /// **'Debug build: {server} server'**
  String meDebugBuild(String server);

  /// Debug server choice: local machine
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get meServerLocal;

  /// Debug server choice: the deployed server
  ///
  /// In en, this message translates to:
  /// **'Production'**
  String get meServerProduction;

  /// Error: the app was built with a bad server address
  ///
  /// In en, this message translates to:
  /// **'The server address in this build is not valid.'**
  String get meServerAddressInvalid;

  /// Error: the app was built with a non-https server address
  ///
  /// In en, this message translates to:
  /// **'This build needs a secure (https) server address.'**
  String get meServerAddressInsecure;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'The photo was removed before it could be read. Enter the details and send it again.'**
  String get serverPhotoPurged;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'This price could not be read. Correct it and send it again.'**
  String get serverGaveUp;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'The barcode on the tag belongs to a different product.'**
  String get serverShelfCodeIsAnotherProduct;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'At this chain, the tag’s barcode is already used for a different product.'**
  String get serverShelfCodeLinkedAtChain;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'At this store, the tag’s barcode is already used for a different product.'**
  String get serverShelfCodeLinkedAtStore;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'No barcode was scanned or read from the photo.'**
  String get serverNoBarcode;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'The barcode on the tag ({tag}) and on the product ({product}) are different. Which is right?'**
  String serverBarcodesDiffer(String tag, String product);

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'{code} is not a valid barcode.'**
  String serverInvalidProductBarcode(String code);

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'{code} is not a product barcode. Scan the one on the product.'**
  String serverUnknownShelfCode(String code);

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'No price was entered or read from the label.'**
  String get serverNoPrice;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'The price must be above 0.'**
  String get serverPriceNotPositive;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'The typed price {typed} differs from the price on the label, {label}.'**
  String serverPriceDiffers(String typed, String label);

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'No currency was entered or read from the label.'**
  String get serverNoCurrency;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'{currency} is not a known currency code.'**
  String serverUnknownCurrency(String currency);

  /// Reason: the price's currency is not the store country's.
  ///
  /// In en, this message translates to:
  /// **'The currency is {currency}, but prices in this store are in {local}.'**
  String serverForeignCurrency(String currency, String local);

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'A new product needs a name.'**
  String get serverNeedsName;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'A new product needs a size.'**
  String get serverNeedsSize;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'The size must be above 0.'**
  String get serverSizeNotPositive;

  /// Why the server held a price for checking.
  ///
  /// In en, this message translates to:
  /// **'A new product needs a unit.'**
  String get serverNeedsUnit;

  /// Why the server held a price for checking. Keep the select keys (kilogram, litre, piece, other); translate only the words inside.
  ///
  /// In en, this message translates to:
  /// **'This is far from the usual price of about {median} {currency} {unit, select, kilogram{per kilogram} litre{per litre} piece{per piece} other{per unit}}. Check it, and send it again if it is right.'**
  String serverFarFromUsual(String median, String currency, String unit);

  /// Why the server held a price for checking. Keep the select keys (kilogram, litre, piece, other); translate only the words inside.
  ///
  /// In en, this message translates to:
  /// **'The label\'s unit price is {basis, select, kilogram{per kilogram} litre{per litre} piece{per piece} other{per unit}}, but the size is measured {unit, select, kilogram{per kilogram} litre{per litre} piece{per piece} other{per unit}}.'**
  String serverUnitMismatch(String basis, String unit);

  /// Why the server held a price for checking. Keep the select keys (kilogram, litre, piece, other); translate only the words inside.
  ///
  /// In en, this message translates to:
  /// **'Price divided by size is {actual} {unit, select, kilogram{per kilogram} litre{per litre} piece{per piece} other{per unit}}, but the label says {printed}.'**
  String serverUnitPriceMismatch(String actual, String unit, String printed);

  /// Setting on the Me screen that changes the app's language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get meLanguage;

  /// Heading of step 1 on the Add screen.
  ///
  /// In en, this message translates to:
  /// **'Where are you?'**
  String get camWhere;

  /// Step 1 in the three-step strip. One short word.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get camStripStore;

  /// Step 2 in the three-step strip. One short word.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get camStripPhoto;

  /// Step 3 in the three-step strip. One short word.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get camStripCheck;

  /// No description provided for @meAutoVerify.
  ///
  /// In en, this message translates to:
  /// **'Auto verify'**
  String get meAutoVerify;

  /// No description provided for @meAutoVerifyDetail.
  ///
  /// In en, this message translates to:
  /// **'Off: you check every price before it is saved. On: prices that were read clearly are saved without asking; anything unclear still waits for you.'**
  String get meAutoVerifyDetail;

  /// How many prices were saved without asking
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} price saved} other{{count} prices saved}}'**
  String checkSavedCount(int count);

  /// No description provided for @updateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateTitle;

  /// No description provided for @updateBody.
  ///
  /// In en, this message translates to:
  /// **'This version of the app is too old to work with the latest prices. Please update.'**
  String get updateBody;

  /// No description provided for @updateButton.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateButton;

  /// No description provided for @updateCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get updateCheckAgain;

  /// No description provided for @updateOffer.
  ///
  /// In en, this message translates to:
  /// **'A newer version of the app is available.'**
  String get updateOffer;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @meSimulateOldApp.
  ///
  /// In en, this message translates to:
  /// **'Show the update screen'**
  String get meSimulateOldApp;

  /// No description provided for @trendsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the trends.'**
  String get trendsFailed;

  /// No description provided for @trendsIndexTitle.
  ///
  /// In en, this message translates to:
  /// **'How much have prices risen?'**
  String get trendsIndexTitle;

  /// No description provided for @trendsMonthsCompared.
  ///
  /// In en, this message translates to:
  /// **'Months compared: {months}'**
  String trendsMonthsCompared(int months);

  /// No description provided for @trendsYear.
  ///
  /// In en, this message translates to:
  /// **'12 months'**
  String get trendsYear;

  /// No description provided for @trendsEverything.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get trendsEverything;

  /// No description provided for @trendsAllProducts.
  ///
  /// In en, this message translates to:
  /// **'All products'**
  String get trendsAllProducts;

  /// No description provided for @trendsMonthValue.
  ///
  /// In en, this message translates to:
  /// **'{month}: {value}'**
  String trendsMonthValue(String month, String value);

  /// No description provided for @trendsIndexHint.
  ///
  /// In en, this message translates to:
  /// **'The first month is 100. Touch the line to see a month.'**
  String get trendsIndexHint;

  /// No description provided for @trendsMoversTitle.
  ///
  /// In en, this message translates to:
  /// **'Biggest changes in a year'**
  String get trendsMoversTitle;

  /// No description provided for @trendsRose.
  ///
  /// In en, this message translates to:
  /// **'Rising fastest'**
  String get trendsRose;

  /// No description provided for @trendsFell.
  ///
  /// In en, this message translates to:
  /// **'Falling fastest'**
  String get trendsFell;

  /// No description provided for @trendsNoFallers.
  ///
  /// In en, this message translates to:
  /// **'No price has fallen.'**
  String get trendsNoFallers;

  /// No description provided for @trendsShrinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Smaller packs'**
  String get trendsShrinkTitle;

  /// No description provided for @trendsShrinkCount.
  ///
  /// In en, this message translates to:
  /// **'Products that got smaller this year: {count}'**
  String trendsShrinkCount(int count);

  /// No description provided for @trendsShrinkNone.
  ///
  /// In en, this message translates to:
  /// **'No smaller packs found.'**
  String get trendsShrinkNone;

  /// No description provided for @trendsShelfPrice.
  ///
  /// In en, this message translates to:
  /// **'Shelf price {before} → {after}'**
  String trendsShelfPrice(String before, String after);

  /// No description provided for @trendsPerUnit.
  ///
  /// In en, this message translates to:
  /// **'{change} per {unit}'**
  String trendsPerUnit(String change, String unit);

  /// No description provided for @trendsStoreCount.
  ///
  /// In en, this message translates to:
  /// **'Stores: {count}'**
  String trendsStoreCount(int count);

  /// No description provided for @trendsShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get trendsShowAll;

  /// No description provided for @trendsChainsTitle.
  ///
  /// In en, this message translates to:
  /// **'Which chains cost less?'**
  String get trendsChainsTitle;

  /// No description provided for @trendsChainsHint.
  ///
  /// In en, this message translates to:
  /// **'Compared with the typical price of the same products, last 6 months.'**
  String get trendsChainsHint;

  /// No description provided for @trendsCheaper.
  ///
  /// In en, this message translates to:
  /// **'{size} cheaper'**
  String trendsCheaper(String size);

  /// No description provided for @trendsDearer.
  ///
  /// In en, this message translates to:
  /// **'{size} dearer'**
  String trendsDearer(String size);

  /// No description provided for @trendsTypical.
  ///
  /// In en, this message translates to:
  /// **'Typical'**
  String get trendsTypical;

  /// No description provided for @trendsSalesTitle.
  ///
  /// In en, this message translates to:
  /// **'How often is it on sale?'**
  String get trendsSalesTitle;

  /// No description provided for @trendsNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Not enough prices yet for this chart. Add more prices to help.'**
  String get trendsNotEnough;

  /// No description provided for @trendsMine.
  ///
  /// In en, this message translates to:
  /// **'My scans'**
  String get trendsMine;

  /// No description provided for @trendsBasedOn.
  ///
  /// In en, this message translates to:
  /// **'Prices: {prices} · Products: {products} · Stores: {stores}'**
  String trendsBasedOn(int prices, int products, int stores);

  /// No description provided for @catDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get catDairy;

  /// No description provided for @catBakery.
  ///
  /// In en, this message translates to:
  /// **'Bakery'**
  String get catBakery;

  /// No description provided for @catMeat.
  ///
  /// In en, this message translates to:
  /// **'Meat and fish'**
  String get catMeat;

  /// No description provided for @catPantry.
  ///
  /// In en, this message translates to:
  /// **'Pantry'**
  String get catPantry;

  /// No description provided for @catFrozen.
  ///
  /// In en, this message translates to:
  /// **'Frozen'**
  String get catFrozen;

  /// No description provided for @catDrinks.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get catDrinks;

  /// No description provided for @catSnacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get catSnacks;

  /// No description provided for @catHousehold.
  ///
  /// In en, this message translates to:
  /// **'Household'**
  String get catHousehold;

  /// No description provided for @catPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal care'**
  String get catPersonal;

  /// No description provided for @catBaby.
  ///
  /// In en, this message translates to:
  /// **'Baby and pet'**
  String get catBaby;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// Profile: distance unit setting
  ///
  /// In en, this message translates to:
  /// **'Distance units'**
  String get meDistanceUnits;

  /// Profile: distance unit setting
  ///
  /// In en, this message translates to:
  /// **'Kilometres'**
  String get meKilometres;

  /// Profile: distance unit setting
  ///
  /// In en, this message translates to:
  /// **'Miles'**
  String get meMiles;

  /// A distance with its unit
  ///
  /// In en, this message translates to:
  /// **'{value} m'**
  String distanceM(String value);

  /// A distance with its unit
  ///
  /// In en, this message translates to:
  /// **'{value} km'**
  String distanceKm(String value);

  /// A distance with its unit
  ///
  /// In en, this message translates to:
  /// **'{value} mi'**
  String distanceMi(String value);

  /// A distance with its unit
  ///
  /// In en, this message translates to:
  /// **'{value} ft'**
  String distanceFt(String value);

  /// Check screen, everything recorded by itself. {saved} is checkSavedCount.
  ///
  /// In en, this message translates to:
  /// **'All done. {saved}.'**
  String checkAllDone(String saved);

  /// Button under that line.
  ///
  /// In en, this message translates to:
  /// **'Back to Scan'**
  String get checkBackToScan;

  /// No description provided for @goalTitle.
  ///
  /// In en, this message translates to:
  /// **'Our goal'**
  String get goalTitle;

  /// No description provided for @goalOpenHeading.
  ///
  /// In en, this message translates to:
  /// **'An open record of what things really cost'**
  String get goalOpenHeading;

  /// No description provided for @goalOpenBody.
  ///
  /// In en, this message translates to:
  /// **'Price Scout exists to build a crowd-sourced record of real shelf prices, collected by people like you, one price tag at a time. It is independent of any government or company.'**
  String get goalOpenBody;

  /// No description provided for @goalIndependentBody.
  ///
  /// In en, this message translates to:
  /// **'Official inflation figures come from governments and large organisations, and they can be slow, averaged out or hard to check. We think everyone should be able to see what prices are really doing.'**
  String get goalIndependentBody;

  /// No description provided for @goalHowHeading.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get goalHowHeading;

  /// No description provided for @goalHowBody.
  ///
  /// In en, this message translates to:
  /// **'Every price you scan adds a small piece to a shared picture. Over time those pieces show how the price of the same product changes, store after store and month after month.'**
  String get goalHowBody;

  /// No description provided for @goalAheadHeading.
  ///
  /// In en, this message translates to:
  /// **'Where we are heading'**
  String get goalAheadHeading;

  /// No description provided for @goalAheadWorld.
  ///
  /// In en, this message translates to:
  /// **'Collect prices from all around the world.'**
  String get goalAheadWorld;

  /// No description provided for @goalAheadCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare the same company\'s products across regions and countries.'**
  String get goalAheadCompare;

  /// No description provided for @goalAheadMonitor.
  ///
  /// In en, this message translates to:
  /// **'Monitor inflation and shrinkflation over time, with tools that anyone can use.'**
  String get goalAheadMonitor;

  /// No description provided for @goalClosing.
  ///
  /// In en, this message translates to:
  /// **'We want to collect as little data about you as possible. See Privacy for exactly what we keep.'**
  String get goalClosing;

  /// Tooltip of the barcode icon on a store in the list
  ///
  /// In en, this message translates to:
  /// **'Price tags show the product barcode'**
  String get storeTagBarcode;

  /// Title of the page about one product
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get detailTitle;

  /// Label before the brand
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get detailBrand;

  /// Label before the product barcode number
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get detailBarcode;

  /// Label before a shop's own code for the product
  ///
  /// In en, this message translates to:
  /// **'Shop code'**
  String get detailShopCode;

  /// Label before the grade, such as egg size M
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get detailGrade;

  /// Lowest unit price
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get detailLowest;

  /// Highest unit price
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get detailHighest;

  /// When the newest price was seen
  ///
  /// In en, this message translates to:
  /// **'Latest price'**
  String get detailLatest;

  /// How many stores, above a number
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get detailStores;

  /// Worked out price of one pack
  ///
  /// In en, this message translates to:
  /// **'About {price} {currency} for {size}'**
  String detailPerPack(String price, String currency, String size);

  /// What the figures cover
  ///
  /// In en, this message translates to:
  /// **'Regular prices from the last 180 days. Sale and card prices are not counted.'**
  String get detailRegularOnly;

  /// Change of price since a month
  ///
  /// In en, this message translates to:
  /// **'{change} since {month}'**
  String detailSince(String change, String month);

  /// How far back your own prices were searched
  ///
  /// In en, this message translates to:
  /// **'Looked through your last {count} saved prices.'**
  String detailScansNote(int count);

  /// Unit price printed on the shelf label
  ///
  /// In en, this message translates to:
  /// **'Unit price on the label: {price}'**
  String detailLabelUnitPrice(String price);

  /// Title of the list of stores offered on opening the app.
  ///
  /// In en, this message translates to:
  /// **'Which store are you at?'**
  String get storeWhichOne;

  /// Button under that list: the person is in none of them.
  ///
  /// In en, this message translates to:
  /// **'None of these'**
  String get storeNoneOfThese;

  /// Line at the top while the server cannot be reached.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect. Scans are saved and sent later.'**
  String get offlineBanner;

  /// Added to that line when scans are queued.
  ///
  /// In en, this message translates to:
  /// **'Waiting to send: {count}'**
  String offlineWaiting(int count);

  /// Switch on the profile screen that turns on extra tools for looking into problems
  ///
  /// In en, this message translates to:
  /// **'Debugging'**
  String get meDebugging;

  /// What the Debugging switch does
  ///
  /// In en, this message translates to:
  /// **'Extra tools for looking into problems with the app.'**
  String get meDebuggingDetail;

  /// Tooltip of the button that saves the photo on Verify to the phone; only with Debugging on
  ///
  /// In en, this message translates to:
  /// **'Save photo to phone'**
  String get fixSavePhoto;

  /// The photo was saved; it appears in the gallery under Pictures/Price Scout
  ///
  /// In en, this message translates to:
  /// **'Photo saved to Pictures/Price Scout.'**
  String get fixPhotoSaved;

  /// The photo could not be saved to the phone
  ///
  /// In en, this message translates to:
  /// **'The photo could not be saved.'**
  String get fixPhotoNotSaved;

  /// The price on the shelf for one pack of a size
  ///
  /// In en, this message translates to:
  /// **'{price} {currency} for {size}'**
  String detailShelfFor(String price, String currency, String size);

  /// Title of the screen, and the profile row, where the person writes to the administrator and reads replies.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesTitle;

  /// Explains what the Messages screen is for and when replies are fetched.
  ///
  /// In en, this message translates to:
  /// **'Write to us about a problem or an idea. Our replies appear here. The app looks for replies when it starts and once an hour while it is open.'**
  String get messagesIntro;

  /// Shown when the conversation has no messages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get messagesEmpty;

  /// Hint in the box where the person types a message.
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get messagesHint;

  /// Tooltip of the send button.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get messagesSend;

  /// Label above a message the person wrote.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get messagesYou;

  /// Badge on the profile row when a reply has not been opened.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get messagesNew;

  /// Shown when the server refuses a message because too many were sent today.
  ///
  /// In en, this message translates to:
  /// **'You have sent many messages today. Please wait for a reply.'**
  String get messagesLimited;

  /// Shown when a message could not be sent.
  ///
  /// In en, this message translates to:
  /// **'The message was not sent. Check your connection and try again.'**
  String get messagesSendFailed;

  /// Heading of the privacy section about messages sent to the administrator
  ///
  /// In en, this message translates to:
  /// **'Messages to us'**
  String get privacyMessagesHeading;

  /// What is kept when the person writes to the administrator from the Messages screen
  ///
  /// In en, this message translates to:
  /// **'If you write to us from the Profile screen, we keep your message and our reply together with your random ID, so that we can answer you. Please do not put your name, contact details or anything private in a message. Only we can read them; they are never shown to other people. We keep them until you delete your data.'**
  String get privacyMessagesBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'cs',
    'de',
    'el',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'hu',
    'it',
    'lt',
    'lv',
    'nb',
    'nl',
    'pl',
    'pt',
    'ru',
    'sr',
    'sv',
    'uk',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
