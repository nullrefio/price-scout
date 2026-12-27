// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonDiscard => 'Видалити';

  @override
  String get commonKeep => 'Залишити';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonTryAgain => 'Повторити';

  @override
  String get commonVerify => 'Підтвердити';

  @override
  String get commonEdit => 'Змінити';

  @override
  String get commonChange => 'Інший';

  @override
  String get commonGotIt => 'Зрозуміло';

  @override
  String get commonTakePhoto => 'Сканувати ціну';

  @override
  String get fixNoTagNumber => 'Номер штрихкоду на ціннику не прочитано.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Номер $code на ціннику — не повний штрихкод, тому він не використовується.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Номер $code на ціннику — власний номер магазину, а не штрихкод товару.';
  }

  @override
  String get fixCouldNotDiscard => 'Не вдалося видалити.';

  @override
  String get fixCouldNotRead => 'Не вдалося завантажити цю ціну.';

  @override
  String get fixScanTitle => 'Скануйте штрихкод товару';

  @override
  String fixUseShelfCode(String code) {
    return 'Як на ціннику: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Штрихкоди на ціннику й на товарі різні. Який правильний?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Цінник: $tag\nТовар: $product';
  }

  @override
  String get fixUseTagCode => 'Узяти код із цінника';

  @override
  String get fixUseProductCode => 'Узяти код товару';

  @override
  String get fixDecodedFromPhoto => 'Зчитано з фото';

  @override
  String get fixReadFromDigits => 'Прочитано за надрукованими цифрами';

  @override
  String get fixFromTag => 'З цінника';

  @override
  String get fixCopiedFromShelf => 'Скопійовано з цінника';

  @override
  String get fixScannedFromProduct => 'Відскановано з товару';

  @override
  String get fixScanToVerify =>
      'Відскануйте штрихкод товару, щоб підтвердити ціну.';

  @override
  String get fixAlreadySent => 'Цю ціну вже надіслано.';

  @override
  String get fixCouldNotSave => 'Не вдалося зберегти.';

  @override
  String get fixTitleVerify => 'Перевірка ціни';

  @override
  String get fixTitleEditBarcodes => 'Змінити штрихкоди';

  @override
  String fixNextOf(int total, int position) {
    return 'Наступна з $total: $position';
  }

  @override
  String get fixSaveChanges => 'Зберегти';

  @override
  String get fixPhotoLabel => 'Фото цінника';

  @override
  String get fixPhotoError => 'Не вдається показати фото.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перевірити $count поля',
      many: 'Перевірити $count полів',
      few: 'Перевірити $count поля',
      one: 'Перевірити $count поле',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Цю ціну вже не можна змінити.';

  @override
  String fixPhotoTaken(String time) {
    return 'Фото знято $time';
  }

  @override
  String get fixShelfCodeLabel => 'Штрихкод на ціннику';

  @override
  String get fixProductBarcodeLabel => 'Штрихкод на товарі';

  @override
  String get fixBarcodesMatch => 'Штрихкоди на ціннику й упаковці збігаються';

  @override
  String get fixNoProductCode =>
      'Штрихкод товару не прочитано. Відскануйте код на товарі.';

  @override
  String get fixScanProductButton => 'Сканувати штрихкод';

  @override
  String get fixCardLabelPhoto => 'Фото цінника';

  @override
  String get chipWaiting => 'Чекає надсилання';

  @override
  String get chipUploading => 'Надсилається';

  @override
  String get chipUploadRefused => 'Надсилання відхилено';

  @override
  String get modelStatusUnknown => 'Невідомо';

  @override
  String get modelStatusPending => 'Обробка';

  @override
  String get modelStatusAccepted => 'Прийнято';

  @override
  String get modelStatusNeedsReview => 'Потрібні дані';

  @override
  String get modelStatusRejected => 'Відхилено';

  @override
  String get modelStatusAwaitingVerification => 'Чекає перевірки';

  @override
  String get modelPriceTypeUnknown => 'Невідомо';

  @override
  String get modelPriceTypeRegular => 'Звичайна';

  @override
  String get modelPriceTypePromotion => 'Акція';

  @override
  String get modelPriceTypeLoyalty => 'З карткою';

  @override
  String tagSale(String now, String regular) {
    return 'Акція: $now (зазвичай $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Дата на ціннику: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Пропозиція: $count шт. за $total ($each за штуку). Одна штука окремо може коштувати дорожче.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Ціна діє до $date.';
  }

  @override
  String tagSays(String badge) {
    return 'На ціннику: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Можливо, цей штрихкод: $code';
  }

  @override
  String get tagUseThisCode => 'Використати цей штрихкод';

  @override
  String get tagDiffers => 'Цей штрихкод відрізняється від номера на ціннику.';

  @override
  String tagProbably(String name) {
    return 'Мабуть: $name';
  }

  @override
  String get tagUseThis => 'Вибрати';

  @override
  String get entryMarkConfident => 'Зчитано з фото';

  @override
  String get entryMarkCheck => 'Перевірте';

  @override
  String get entryMarkNotRead => 'Не прочитано';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Перевірте. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Не прочитано. $note';
  }

  @override
  String get entryAddDeposit => 'Додати заставу';

  @override
  String get entryDeposit => 'Застава за тару';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'На касі: $total $currency';
  }

  @override
  String get entryPrice => 'Ціна';

  @override
  String get entryCurrency => 'Валюта';

  @override
  String get entryUnitPrice => 'Ціна за одиницю на ціннику (необов’язково)';

  @override
  String get entryProductName => 'Назва товару';

  @override
  String get entryRequired => 'Обов’язково';

  @override
  String get entryEnglishName => 'Назва англійською';

  @override
  String get entryEnglishNameOptional => 'Назва англійською (необов’язково)';

  @override
  String get entryBrand => 'Бренд (необов’язково)';

  @override
  String get entrySize => 'Фасування';

  @override
  String get entryUnit => 'Одиниця';

  @override
  String get entryBadBarcode =>
      'Недійсний штрихкод. Перевірте цифри або очистьте поле.';

  @override
  String get entryShopCode =>
      'Це внутрішній код магазину, а не штрихкод товару. Відскануйте код на товарі.';

  @override
  String get entryUnknownCurrency => 'Невідомий код';

  @override
  String get entryEnterPrice => 'Введіть ціну';

  @override
  String entryNoDecimals(String currency) {
    return 'У валюті $currency немає дробової частини. Вводьте лише цифри.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Не більше $decimals знака після коми',
      many: 'Не більше $decimals знаків після коми',
      few: 'Не більше $decimals знаків після коми',
      one: 'Не більше $decimals знака після коми',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Введіть заставу, як надруковано';

  @override
  String get entryEnterSize => 'Введіть фасування';

  @override
  String get entryDigitsOnly => 'Лише цифри, без розділювачів тисяч';

  @override
  String get entryPickUnit => 'Виберіть одиницю';

  @override
  String get entryUnitPriceAsPrinted =>
      'Введіть ціну за одиницю, як надруковано';

  @override
  String get camStepStore => 'Виберіть магазин';

  @override
  String get camStepPhotograph => 'Скануйте цінники';

  @override
  String get camStepCheck => 'Перевірте ціни';

  @override
  String get camChooseFromGallery => 'Вибрати з галереї';

  @override
  String get camCheckLink => 'Перевірити →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count не надіслано',
      many: '$count не надіслано',
      few: '$count не надіслано',
      one: '$count не надіслано',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Не вдалося відкрити галерею.';

  @override
  String get camNotAPicture => 'Не вдалося прочитати цей файл як зображення.';

  @override
  String get camCameraUnavailable =>
      'Камера недоступна. Перевірте дозвіл у налаштуваннях.';

  @override
  String get camPhotoFailed => 'Не вдалося зробити фото.';

  @override
  String get camSaveFailed =>
      'Не вдалося зберегти на телефоні. Перевірте вільне місце.';

  @override
  String get camAlreadySent => 'Це вже надіслано.';

  @override
  String get camHintPoint =>
      'Наведіть камеру на цінники й натисніть «Сканувати ціну».';

  @override
  String get camHintShelf => 'Один цінник чи ціла полиця — підійде і те, і те.';

  @override
  String get camHintDone =>
      'Коли закінчите, натисніть «Готово» й перевірте ціни.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фото',
      many: '$count фото',
      few: '$count фото',
      one: '$count фото',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Галерея';

  @override
  String get camUndoLast => 'Відмінити';

  @override
  String get checkTitle => 'Перевірка цін';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перевірити $count ціни',
      many: 'Перевірити $count цін',
      few: 'Перевірити $count ціни',
      one: 'Перевірити $count ціну',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще надсилаються $count фото.',
      many: 'Ще надсилаються $count фото.',
      few: 'Ще надсилаються $count фото.',
      one: 'Ще надсилається $count фото.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Не вдалося підтвердити, потягніть униз і повторіть:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Не вдалося підтвердити:\n$names';
  }

  @override
  String get checkNoPrice => 'Немає ціни';

  @override
  String get checkNeedsBarcode => 'Потрібен штрихкод товару';

  @override
  String get checkBarcodesDiffer => 'Штрихкоди різні';

  @override
  String get checkNeedsLook => 'Треба перевірити';

  @override
  String checkProcessingHeading(int count) {
    return 'Ще не готові ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Фото зроблено о $time';
  }

  @override
  String get checkPhotoSending =>
      'Надсилається. Ціну можна буде перевірити пізніше.';

  @override
  String get checkPhotoProcessing =>
      'Обробляється. Ціну можна буде перевірити пізніше.';

  @override
  String get checkNothing =>
      'Поки що перевіряти нічого. Фото читаються після надсилання; потягніть униз, щоб оновити.';

  @override
  String checkNeedHeading(int count) {
    return 'Треба перевірити ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Розбіжність ціни ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Не збігається з ціною за одиницю на цінику';

  @override
  String get checkDismissAll => 'Відхилити все';

  @override
  String checkDismissTitle(int count) {
    return 'Відхилити все ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Нічого з цього не записано. Відхилення назавжди видаляє ці ціни та їхні фото.';

  @override
  String checkDismissFailed(String names) {
    return 'Не вдалося відхилити:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Готові ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Відкрити $count';
  }

  @override
  String get checkAcceptAll => 'Прийняти всі';

  @override
  String checkAcceptAllCount(int count) {
    return 'Прийняти всі ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Спершу перевірте кожну: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Прийнято: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count треба перевірити',
      many: '$count треба перевірити',
      few: '$count треба перевірити',
      one: '$count треба перевірити',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count з помилкою',
      many: '$count з помилкою',
      few: '$count з помилкою',
      one: '$count з помилкою',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прийняти $count ціни?',
      many: 'Прийняти $count цін?',
      few: 'Прийняти $count ціни?',
      one: 'Прийняти $count ціну?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count залишаться в списку: $why.',
      many: '$count залишаться в списку: $why.',
      few: '$count залишаться в списку: $why.',
      one: '$count залишиться в списку: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Прийняти $count';
  }

  @override
  String get checkDiscardTitle => 'Видалити цю ціну?';

  @override
  String get checkDiscardMessage =>
      'Її ще не записано. Ціну та її фото буде видалено назавжди.';

  @override
  String get checkFlagNotReady => 'не готово';

  @override
  String get checkFlagProductBarcode => 'потрібен штрихкод товару';

  @override
  String get checkFlagBarcodesDiffer => 'штрихкоди різні';

  @override
  String get checkFlagNoPrice => 'немає ціни';

  @override
  String get checkFlagNoCurrency => 'немає валюти';

  @override
  String get checkFlagNoName => 'немає назви';

  @override
  String get checkFlagNoSize => 'немає фасування';

  @override
  String get checkFlagPrice => 'перевірити ціну';

  @override
  String get checkFlagCurrency => 'перевірити валюту';

  @override
  String get checkFlagDeposit => 'перевірити заставу';

  @override
  String get checkFlagSize => 'перевірити фасування';

  @override
  String get checkFlagUnit => 'перевірити одиницю';

  @override
  String get checkFlagName => 'перевірити назву';

  @override
  String get checkFlagSaleDate => 'перевірити дату акції';

  @override
  String get checkFlagReview => 'перевірте';

  @override
  String get historyTitle => 'Історія';

  @override
  String get historyFilterToCheck => 'Перевірити';

  @override
  String get historyFilterInProgress => 'В обробці';

  @override
  String get historyFilterProblems => 'Проблеми';

  @override
  String get historyFilterAll => 'Усі';

  @override
  String get historyReadFailed => 'Не вдалося завантажити ваші ціни.';

  @override
  String get historyDiscardMessage =>
      'Її ще не надіслано. Якщо відхилити, її та фото буде назавжди видалено з цього телефона.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не вдалося прочитати $count збереженої ціни на цьому телефоні.',
      many: 'Не вдалося прочитати $count збережених цін на цьому телефоні.',
      few: 'Не вдалося прочитати $count збережені ціни на цьому телефоні.',
      one: 'Не вдалося прочитати $count збережену ціну на цьому телефоні.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Перевірити ($count)';
  }

  @override
  String get historyYourPrices => 'Ваші ціни';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count проблеми',
      many: '$count проблем',
      few: '$count проблеми',
      one: '$count проблема',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count в обробці',
      many: '$count в обробці',
      few: '$count в обробці',
      one: '$count в обробці',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Тут поки порожньо.';

  @override
  String get historyLoadMore => 'Показати ще';

  @override
  String get historyFilterTooltip => 'Фільтр за статусом';

  @override
  String get historyLabelPhoto => 'Фото цінника';

  @override
  String get historyRetryNow => 'Повторити';

  @override
  String get netBadSignIn => 'Не вдалося увійти. Спробуйте за хвилину.';

  @override
  String get netUnexpectedReply => 'Щось пішло не так. Спробуйте за хвилину.';

  @override
  String get netTimeout => 'Це тривало надто довго. Спробуйте ще раз.';

  @override
  String get netUnreachable =>
      'Не вдалося з’єднатися. Перевірте зв’язок і спробуйте ще раз.';

  @override
  String get netRequestFailed => 'Щось пішло не так. Спробуйте за хвилину.';

  @override
  String get netServerProblem => 'Щось пішло не так. Спробуйте за хвилину.';

  @override
  String get netPhotoMissing => 'Фото для цієї ціни відсутнє.';

  @override
  String get netUploadFailed => 'Надіслати не вдалося.';

  @override
  String get netCatalogFailed => 'Не вдалося оновити список товарів.';

  @override
  String get netLocationOff => 'Геолокацію вимкнено.';

  @override
  String get netLocationNeeded =>
      'Щоб знайти магазин, де ви перебуваєте, потрібен доступ до геолокації.';

  @override
  String get netLocationBlocked =>
      'Доступ до геолокації заблоковано. Дозвольте його в налаштуваннях застосунку.';

  @override
  String get netLocationApproximate =>
      'Дозволено лише приблизне місцезнаходження. Увімкніть точне в налаштуваннях застосунку.';

  @override
  String get netLocationNoFix =>
      'Не вдалося визначити ваше місцезнаходження. Підійдіть до вікна й повторіть.';

  @override
  String get listUnnamedItem => 'Без назви';

  @override
  String get listLoading => 'Завантаження';

  @override
  String get listRetry => 'Повторити';

  @override
  String get listNavAdd => 'Сканувати';

  @override
  String get listNavProducts => 'Товари';

  @override
  String get listNavMe => 'Профіль';

  @override
  String get listNavInfo => 'Інфо';

  @override
  String get infoTitle => 'Як це працює';

  @override
  String get infoStepsHeading => 'Сканування цін крок за кроком';

  @override
  String infoStep1(String scanTab) {
    return 'Відкрийте вкладку «$scanTab» і виберіть магазин, у якому ви перебуваєте. Завжди вибирайте магазин, щоб ціни потрапляли в потрібне місце.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Торкніться «$scanTags» і сфотографуйте цінники. Зробіть стільки знімків, скільки потрібно, а потім торкніться «$done».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Перевірте ціни. Торкніться «$verify», щоб переглянути одну ціну, або «$acceptAll», коли всі ціни добре читаються.';
  }

  @override
  String get infoTagHeading => 'Один цінник';

  @override
  String get infoTagBody =>
      'Заповніть кадр цінником, щоб ціна і штрихкод були чіткими. Магазини, позначені в списку значком штрихкоду, друкують штрихкод товару (UPC) на цінику. Для таких магазинів цінника достатньо, і товар у кадр включати не потрібно. Для інших включіть у кадр і товар, щоб було видно його штрихкод.';

  @override
  String get infoShelfHeading => 'Кілька цінників';

  @override
  String get infoShelfBody =>
      'Сфотографуйте всю полицю одразу. Кожен цінник стане окремою ціною. Відійдіть так, щоб усі цінники вмістилися, і тримайте телефон рівно.';

  @override
  String get infoBarcodeHeading => 'Сканування штрихкоду';

  @override
  String get infoBarcodeBody =>
      'Потрібно лише в магазинах без значка штрихкоду, де на цінику немає штрихкоду товару. Відскануйте штрихкод на упаковці й тримайте його в рамці.';

  @override
  String get infoTipsHeading => 'Корисно знати';

  @override
  String get infoTip1 =>
      'Фото зберігаються на вашому телефоні й надсилаються, коли є зв’язок.';

  @override
  String get infoTip2 => 'Нечіткі ціни залишаються вам для перегляду.';

  @override
  String get utilUnderMinute => 'менше 1 хв';

  @override
  String utilMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String utilHours(int hours) {
    return '$hours год';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours год $minutes хв';
  }

  @override
  String get privacyTitle => 'Конфіденційність та умови';

  @override
  String get privacyWhoHeading => 'Хто ви';

  @override
  String get privacyWhoBody =>
      'Ми не запитуємо ваше ім’я, електронну пошту чи номер телефону, і тут немає облікового запису, в який треба входити. Застосунок надає кожній інсталяції випадковий ідентифікатор, щоб сервер знав, які сканування надійшли з того самого застосунку. Після перевстановлення створюється новий.';

  @override
  String get privacyKeepHeading => 'Що ми зберігаємо';

  @override
  String get privacyKeepBody =>
      'Для кожного сканування: штрихкоди, ціну та відомості про товар, магазин, час і ваш випадковий ідентифікатор. На основі цих даних сервер також об’єднує ваші сканування в сеанси, тому він зберігає відомості про те, в яких магазинах і коли виконувалися сканування з цим ідентифікатором. Технічні журнали записують ідентифікатор із кожним запитом. Коли телефон реєструється вперше, сервер також записує його інтернет-адресу, щоб помічати масові реєстрації. Адреса видаляється через 30 днів або одразу, коли ви видаляєте свої дані.';

  @override
  String get privacyNoAdsHeading => 'Без реклами та стеження';

  @override
  String get privacyNoAdsBody =>
      'Реклами немає, і ми не додаємо жодної власної аналітики чи відстеження. Застосунок ніколи не зчитує ваше місцезнаходження у фоновому режимі та припиняє надсилати сканування, поки його немає на екрані.';

  @override
  String get privacyLocationHeading => 'Місцезнаходження';

  @override
  String get privacyLocationBody =>
      'Місцезнаходження зчитується лише під час користування застосунком: коли ви відкриваєте екран «Сканувати ціни», починаєте сканування або вибираєте чи додаєте магазин. Воно використовується, щоб знайти магазин, у якому ви перебуваєте. Сервер отримує ваше місцезнаходження, щоб показати магазини поблизу, а коли ви додаєте магазин, воно зберігається як місцезнаходження цього магазину. Сканування зберігаються з магазином, а не з вашим місцезнаходженням. Телефон запам’ятовує магазини поблизу, місце, де ви їх шукали, і останній вибраний вами магазин разом із вашим місцезнаходженням на той момент.';

  @override
  String get privacyPhotosHeading => 'Фотографії';

  @override
  String get privacyPhotosBody =>
      'Фото надсилається лише тоді, коли товар ще не відомий або ви не підтвердили ціну. Сервер прибирає з нього приховані дані, як-от де й коли його зроблено, і видаляє фото після обробки етикетки. Щогодинне очищення видаляє будь-яке фото, старше за годину. Фото, що чекає на надсилання, лишається на телефоні, доки його не надіслано або доки ви його не відхилите. Щоб ви могли звірити ціну, телефон також зберігає копію, доки ціну не перевірено, не відхилено або не записано, але не довше 7 днів. Щоб отримати дані з етикетки, сервер може надіслати фото зовнішньому сервісу ШІ, який має власні правила зберігання. Фотографуйте цінники й товари, а не людей.';

  @override
  String get privacyCompaniesHeading => 'Інші компанії';

  @override
  String get privacyCompaniesBody =>
      'Штрихкоди й текст читаються на вашому телефоні за допомогою ML Kit від Google. Google збирає з нього діагностичні дані та дані про використання, наприклад модель вашого телефона й те, наскільки добре він упорався, і може надсилати їх, коли застосунок закрито. Коли ви додаєте магазин, використовується пошук адреси вашого телефона, який забезпечує його виробник або Google. У магазині Walmart у США телефон може відкрити сторінку товару на walmart.com, щоб знайти його штрихкод. При цьому Walmart бачить інтернет-адресу вашого телефону, як під час звичайного перегляду сайту.';

  @override
  String get privacyDeletingHeading => 'Видалення ваших даних';

  @override
  String get privacyDeletingBody =>
      '«Видалити мої дані» на екрані профілю видаляє ваші сканування, сеанси та випадковий ідентифікатор із сервера та цього телефона. Додані вами магазини й назви товарів залишаються, без жодних відомостей про те, хто їх додав.';

  @override
  String get privacyContactHeading => 'Контакти';

  @override
  String get privacyContactBody =>
      'Запитання щодо цього тексту або даних, які зберігаються на сервері: cdavis@nullref.io. Ми не можемо знайти ваші сканування за іменем, бо сервер не знає вашого імені. Щоб видалити їх, скористайтеся «Видалити мої дані».';

  @override
  String get privacyTermsHeading => 'Умови користування';

  @override
  String get privacyTermsBody =>
      'Надіслані вами ціни можуть показуватися іншим і використовуватися в статистиці цін без вашого ідентифікатора. Надсилайте лише те, що бачили самі, і дотримуйтеся правил магазину, в якому перебуваєте. Ми можемо відхиляти записи або блокувати застосунок, який надсилає неправдиві чи зловмисні записи. Ціни надходять від покупців і можуть бути хибними або застарілими, тож не покладайтеся на них.';

  @override
  String get privacyStoreDataHeading => 'Дані про магазини';

  @override
  String get privacyStoreDataBody =>
      'Назви та розташування магазинів містять дані з OpenStreetMap, © учасники OpenStreetMap, і з Overture Maps.';

  @override
  String get meDeleteTitle => 'Видалити ваші дані?';

  @override
  String get meDeleteMessage =>
      'Ваші сканування, сеанси, рівні та ідентифікатор буде видалено з сервера, а сканування, що чекають на цьому телефоні, буде відкинуто. Це не можна скасувати.';

  @override
  String get meDeleteConfirm => 'Видалити';

  @override
  String get meDeleted => 'Ваші дані видалено.';

  @override
  String get meChangeIdTitle => 'Змінити ID пристрою?';

  @override
  String get meChangeIdMessage =>
      'Це те саме, що створити новий обліковий запис. Ви отримаєте новий ID, а ваші сканування, сесії та рівні залишаться зі старим ID, який повернути не можна. Це можна робити раз на добу.';

  @override
  String get meChangeIdConfirm => 'Змінити ID';

  @override
  String get meIdChanged => 'Тепер у вас новий ID пристрою.';

  @override
  String get meIdChangeLimited =>
      'ID можна змінювати раз на добу. Спробуйте пізніше.';

  @override
  String meNothingDeleted(String reason) {
    return 'Нічого не видалено. $reason';
  }

  @override
  String get meAppBuild => 'Збірка застосунку';

  @override
  String get meAppBuildCopied => 'Збірку застосунку скопійовано.';

  @override
  String get meServerBuild => 'Збірка сервера';

  @override
  String get meServerBuildUnknown => 'невідомо';

  @override
  String get meServerBuildCopied => 'Збірку сервера скопійовано.';

  @override
  String get meScansSent => 'Надіслано';

  @override
  String get meToCheck => 'Перевірити';

  @override
  String get meAccepted => 'Прийнято';

  @override
  String get meBeingProcessed => 'В обробці';

  @override
  String get meDeleteData => 'Видалити мої дані';

  @override
  String get meHistory => 'Історія';

  @override
  String get meAllowUploads => 'Дозволити завантаження фото';

  @override
  String get meAllowUploadsDetail =>
      'Вимк.: можна надсилати лише фото, зняті камерою. Увімк.: можна також вибирати фото з галереї.';

  @override
  String get meAdvanced => 'Додатково';

  @override
  String get meSentCaptures => 'Надіслане';

  @override
  String get meDetails => 'Подробиці';

  @override
  String get meAnonymous => 'Анонімний учасник';

  @override
  String get meNoName => 'Ім’я та ел. пошта не зберігаються.';

  @override
  String get meSignedUp => 'Дата початку';

  @override
  String get meDifferentProducts => 'Різних товарів';

  @override
  String get meDifferentStores => 'Різних магазинів';

  @override
  String get meScansPerSession => 'Сканів за візит';

  @override
  String get meTimeScanning => 'Час сканування';

  @override
  String get meWaiting => 'Чекають на цьому телефоні';

  @override
  String get meDeviceId => 'ID пристрою';

  @override
  String get sessionTitle => 'Сеанси сканування';

  @override
  String get lookTitle => 'Вигляд';

  @override
  String get lookTheme => 'Тема';

  @override
  String get lookLight => 'Світла';

  @override
  String get lookDark => 'Темна';

  @override
  String get lookPhone => 'Телефон';

  @override
  String get lookPhoneNote =>
      '«Телефон» — як у налаштуваннях телефона: світла чи темна.';

  @override
  String get storeSentLater => 'Магазин надішлеться разом із першою ціною.';

  @override
  String get storeRequired => 'Обов’язково';

  @override
  String get storeAddTitle => 'Додати магазин';

  @override
  String get storeReadingAddress => 'Визначаємо адресу';

  @override
  String get storeName => 'Назва магазину';

  @override
  String get storeChain => 'Мережа (необов’язково)';

  @override
  String get storeCity => 'Місто чи селище';

  @override
  String get storeState => 'Область чи повіт (необов’язково)';

  @override
  String get storeRegion => 'Регіон (необов’язково)';

  @override
  String get storeCountry => 'Код країни';

  @override
  String get storeCountryHelp => 'Дві літери, наприклад EE або US';

  @override
  String get storeCountryError => 'Дві літери';

  @override
  String get storeAddButton => 'Додати';

  @override
  String get storePositionFailed =>
      'Не вдалося визначити ваше місцезнаходження.';

  @override
  String get storeLoadFailed => 'Не вдалося завантажити магазини.';

  @override
  String storeSeenBefore(String city) {
    return '$city · ви тут уже були';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · додано на цьому телефоні';
  }

  @override
  String get storeWithin => 'У радіусі';

  @override
  String get storeOpenSettings => 'Налаштування';

  @override
  String get storeFinding => 'Шукаємо магазини поруч';

  @override
  String storeNoNameMatch(String distance) {
    return 'У радіусі $distance немає магазину з такою назвою.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'У радіусі $distance немає відомих магазинів.';
  }

  @override
  String get storeNoneRemembered => 'Поруч немає магазинів із минулих візитів.';

  @override
  String get productReadFailed => 'Не вдалося завантажити товари.';

  @override
  String get productScan => 'Сканувати товар';

  @override
  String get productUnknown =>
      'Цей товар ще ніхто не записав. Відскануйте його цінник у вкладці «Сканувати», щоб внести першу ціну.';

  @override
  String get productLookupFailed =>
      'Не вдалося знайти товар. Перевірте зв’язок.';

  @override
  String get productLookingUp => 'Шукаємо...';

  @override
  String get productTitle => 'Товари';

  @override
  String get productTrends => 'Динаміка';

  @override
  String get productSearch => 'Назва товару або UPC';

  @override
  String get productNoneFound => 'Товарів не знайдено.';

  @override
  String get productLoadMore => 'Показати ще';

  @override
  String get productListUpdating => 'Оновлюємо список товарів на телефоні...';

  @override
  String get productListMissing => 'На цьому телефоні ще немає списку товарів.';

  @override
  String get productListProgress => 'Оновлення списку товарів';

  @override
  String productListFailed(String error) {
    return 'Не вдалося оновити список товарів. $error';
  }

  @override
  String get trendReadPricesFailed => 'Не вдалося завантажити ціни.';

  @override
  String get trendReadFailed => 'Не вдалося завантажити динаміку цін.';

  @override
  String get trendTitle => 'Ціни';

  @override
  String get trendNoPrices =>
      'Для цього товару ще немає цін. Відскануйте його цінник у вкладці «Сканувати», щоб внести першу.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · звичайна ціна';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency за $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Від $low до $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ціни',
      many: '$count цін',
      few: '$count ціни',
      one: '$count ціна',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores магазину',
      many: '$stores магазинів',
      few: '$stores магазинів',
      one: '$stores магазину',
    );
    return '$_temp0 з $_temp1, остання $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поки лише $count ціни, не надто покладайтеся на них.',
      many: 'Поки лише $count цін, не надто покладайтеся на них.',
      few: 'Поки лише $count ціни, не надто покладайтеся на них.',
      one: 'Поки лише $count ціна, вона може бути нетиповою.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Цим цінам $days дня.',
      many: 'Цим цінам $days днів.',
      few: 'Цим цінам $days дні.',
      one: 'Цим цінам $days день.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ціни',
      many: '$count цін',
      few: '$count ціни',
      one: '$count ціна',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'За регіонами, за $unit';
  }

  @override
  String get trendWholeCountry => 'Уся країна';

  @override
  String get trendNoPricesHere => 'Тут поки немає цін.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Для динаміки потрібні ціни за два різні місяці. Поки є лише $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Медіанна ціна за $unit по місяцях, з $first по $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ціни',
      many: '$count цін',
      few: '$count ціни',
      one: '$count ціна',
    );
    return '$_temp0 · упаковка $size $unit';
  }

  @override
  String get trendPackSmaller => 'Упаковка поменшала.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: динаміка, за $unit';
  }

  @override
  String get trendMineFailed => 'Не вдалося завантажити ваші ціни.';

  @override
  String get trendNothingToCompare =>
      'Поки нічого порівнювати. Товар з’явиться тут, коли будуть ціни за два різні місяці.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Середня (медіанна) зміна ціни за одиницю для $count відсканованих вами товарів',
      many:
          'Середня (медіанна) зміна ціни за одиницю для $count відсканованих вами товарів',
      few:
          'Середня (медіанна) зміна ціни за одиницю для $count відсканованих вами товарів',
      one: 'Зміна ціни за одиницю для $count відсканованого вами товару',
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
    return 'З $first до $latest $currency за $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first — $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скану',
      many: '$count сканів',
      few: '$count скани',
      one: '$count скан',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скану на цьому телефоні ще не враховано.',
      many: '$count сканів на цьому телефоні ще не враховано.',
      few: '$count скани на цьому телефоні ще не враховано.',
      one: '$count скан на цьому телефоні ще не враховано.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Сеансів сканування поки немає.';

  @override
  String get sessionLoadMore => 'Показати ще';

  @override
  String get sentFilterTooltip => 'Фільтр за статусом';

  @override
  String get sentFilterAll => 'Усі';

  @override
  String get sentLegend => 'Позначення';

  @override
  String get sentNothing => 'Ще нічого не надіслано.';

  @override
  String get sentLoadMore => 'Показати ще';

  @override
  String get scanTitle => 'Скануйте штрихкод';

  @override
  String get scanBadRead => 'Штрихкод прочитано неправильно. Спробуйте ще.';

  @override
  String get scanShopCode =>
      'Це внутрішній код магазину, а не штрихкод товару.';

  @override
  String get scanHold => 'Тримайте штрихкод у рамці.';

  @override
  String get scanSkip => 'Пропустити';

  @override
  String get scanNoCamera =>
      'Камера недоступна. Дозвольте доступ у налаштуваннях застосунку.';

  @override
  String get scanTorch => 'Ліхтарик';

  @override
  String get awardNoLevel => 'Поки немає рівня';

  @override
  String get awardProgressLabel => 'Прогрес до наступного рівня';

  @override
  String get awardTop => 'Ви досягли найвищого рівня.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target скану',
      many: '$target сканів',
      few: '$target сканів',
      one: '$target скану',
    );
    return '$scans з $_temp0. До рівня «$level» залишилося: $remaining.';
  }

  @override
  String get awardEarned => 'Отримано';

  @override
  String get awardNotEarned => 'Ще не отримано';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скану',
      many: '$count сканів',
      few: '$count скани',
      one: '$count скан',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Роззява біля вітрин';

  @override
  String get awardBargainHunter => 'Мисливець за знижками';

  @override
  String get awardPriceSleuth => 'Ціновий детектив';

  @override
  String get awardMarketWatcher => 'Спостерігач ринку';

  @override
  String get awardInflationOracle => 'Оракул інфляції';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тижня поспіль',
      many: '$count тижнів поспіль',
      few: '$count тижні поспіль',
      one: '$count тиждень поспіль',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Прогрес до цілі тижня';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ціль тижня виконано: $count скану.',
      many: 'Ціль тижня виконано: $count сканів.',
      few: 'Ціль тижня виконано: $count скани.',
      one: 'Ціль тижня виконано: $count скан.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal скану',
      many: '$goal сканів',
      few: '$goal сканів',
      one: '$goal скану',
    );
    return '$done з $_temp0 цього тижня.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Налагоджувальна збірка, сервер: $server';
  }

  @override
  String get meServerLocal => 'Локальний';

  @override
  String get meServerProduction => 'Робочий';

  @override
  String get meServerAddressInvalid =>
      'Адреса сервера в цій збірці неправильна.';

  @override
  String get meServerAddressInsecure =>
      'Цій збірці потрібна захищена (https) адреса сервера.';

  @override
  String get serverPhotoPurged =>
      'Фото видалено раніше, ніж його прочитали. Введіть дані й надішліть знову.';

  @override
  String get serverGaveUp =>
      'Цю ціну не вдалося прочитати. Виправте й надішліть ще раз.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Штрихкод на ціннику належить іншому товару.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'У цій мережі штрихкод із цінника вже належить іншому товару.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'У цьому магазині штрихкод із цінника вже належить іншому товару.';

  @override
  String get serverNoBarcode =>
      'Штрихкод не відскановано й не прочитано з фото.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Штрихкод на ціннику ($tag) і на товарі ($product) різні. Який правильний?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code — недійсний штрихкод.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code — не штрихкод товару. Відскануйте той, що на товарі.';
  }

  @override
  String get serverNoPrice => 'Ціну не введено й не прочитано з цінника.';

  @override
  String get serverPriceNotPositive => 'Ціна має бути більшою за 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Введена ціна $typed відрізняється від ціни на ціннику, $label.';
  }

  @override
  String get serverNoCurrency => 'Валюту не введено й не прочитано з цінника.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency — невідомий код валюти.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Указано валюту $currency, але ціни в цьому магазині — у $local.';
  }

  @override
  String get serverNeedsName => 'Новому товару потрібна назва.';

  @override
  String get serverNeedsSize => 'Новому товару потрібне фасування.';

  @override
  String get serverSizeNotPositive => 'Фасування має бути більшим за 0.';

  @override
  String get serverNeedsUnit => 'Новому товару потрібна одиниця виміру.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'за кілограм',
      'litre': 'за літр',
      'piece': 'за штуку',
      'other': 'за одиницю',
    });
    return 'Це сильно відрізняється від звичайної ціни — близько $median $currency $_temp0. Перевірте й надішліть знову, якщо все правильно.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'за кілограм',
      'litre': 'за літр',
      'piece': 'за штуку',
      'other': 'за одиницю',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'в кілограмах',
      'litre': 'в літрах',
      'piece': 'у штуках',
      'other': 'в інших одиницях',
    });
    return 'На ціннику ціну за одиницю вказано $_temp0, а фасування вимірюється $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'за кілограм',
      'litre': 'за літр',
      'piece': 'за штуку',
      'other': 'за одиницю',
    });
    return 'Ціна, поділена на фасування, дає $actual $_temp0, а на ціннику вказано $printed.';
  }

  @override
  String get meLanguage => 'Мова';

  @override
  String get camWhere => 'Де ви?';

  @override
  String get camStripStore => 'Магазин';

  @override
  String get camStripPhoto => 'Фото';

  @override
  String get camStripCheck => 'Перевірка';

  @override
  String get meAutoVerify => 'Автоперевірка';

  @override
  String get meAutoVerifyDetail =>
      'Вимк.: ви перевіряєте кожну ціну перед збереженням. Увімк.: чітко прочитані ціни зберігаються без запитань; усе неясне й далі чекає на вас.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережено $count цін',
      few: 'Збережено $count ціни',
      one: 'Збережено $count ціну',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Потрібне оновлення';

  @override
  String get updateBody =>
      'Ця версія застосунку застара для роботи з найновішими цінами. Оновіть застосунок.';

  @override
  String get updateButton => 'Оновити';

  @override
  String get updateCheckAgain => 'Перевірити ще раз';

  @override
  String get updateOffer => 'Доступна новіша версія застосунку.';

  @override
  String get updateLater => 'Пізніше';

  @override
  String get meSimulateOldApp => 'Показати екран оновлення';

  @override
  String get trendsFailed => 'Не вдалося завантажити тенденції.';

  @override
  String get trendsIndexTitle => 'Наскільки зросли ціни?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Порівняно місяців: $months';
  }

  @override
  String get trendsYear => '12 місяців';

  @override
  String get trendsEverything => 'Усе';

  @override
  String get trendsAllProducts => 'Усі товари';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Перший місяць = 100. Торкніться лінії, щоб побачити місяць.';

  @override
  String get trendsMoversTitle => 'Найбільші зміни за рік';

  @override
  String get trendsRose => 'Найшвидше дорожчають';

  @override
  String get trendsFell => 'Найшвидше дешевшають';

  @override
  String get trendsNoFallers => 'Жодна ціна не знизилася.';

  @override
  String get trendsShrinkTitle => 'Менші упаковки';

  @override
  String trendsShrinkCount(int count) {
    return 'Товарів, що поменшали за рік: $count';
  }

  @override
  String get trendsShrinkNone => 'Менших упаковок не знайдено.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Ціна на полиці $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change за $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Магазинів: $count';
  }

  @override
  String get trendsShowAll => 'Показати все';

  @override
  String get trendsChainsTitle => 'У яких мережах дешевше?';

  @override
  String get trendsChainsHint =>
      'Порівняно зі звичайною ціною тих самих товарів за 6 місяців.';

  @override
  String trendsCheaper(String size) {
    return 'на $size дешевше';
  }

  @override
  String trendsDearer(String size) {
    return 'на $size дорожче';
  }

  @override
  String get trendsTypical => 'Звичайна ціна';

  @override
  String get trendsSalesTitle => 'Як часто бувають знижки?';

  @override
  String get trendsNotEnough =>
      'Для цього графіка ще замало цін. Додайте ціни, щоб допомогти.';

  @override
  String get trendsMine => 'Мої сканування';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Цін: $prices · Товарів: $products · Магазинів: $stores';
  }

  @override
  String get catDairy => 'Молочні';

  @override
  String get catBakery => 'Випічка';

  @override
  String get catMeat => 'М’ясо та риба';

  @override
  String get catPantry => 'Бакалія';

  @override
  String get catFrozen => 'Заморожені';

  @override
  String get catDrinks => 'Напої';

  @override
  String get catSnacks => 'Снеки';

  @override
  String get catHousehold => 'Товари для дому';

  @override
  String get catPersonal => 'Особиста гігієна';

  @override
  String get catBaby => 'Для дітей і тварин';

  @override
  String get catOther => 'Інше';

  @override
  String get meDistanceUnits => 'Одиниці відстані';

  @override
  String get meKilometres => 'Кілометри';

  @override
  String get meMiles => 'Милі';

  @override
  String distanceM(String value) {
    return '$value м';
  }

  @override
  String distanceKm(String value) {
    return '$value км';
  }

  @override
  String distanceMi(String value) {
    return '$value мі';
  }

  @override
  String distanceFt(String value) {
    return '$value фт';
  }

  @override
  String checkAllDone(String saved) {
    return 'Усе готово. $saved.';
  }

  @override
  String get checkBackToScan => 'Назад до сканування';

  @override
  String get goalTitle => 'Наша мета';

  @override
  String get goalOpenHeading =>
      'Відкритий облік того, скільки все коштує насправді';

  @override
  String get goalOpenBody =>
      'Price Scout спільними силами створює базу справжніх цін з полиць, які збирають такі самі люди, як ви, по одному ціннику. Він не залежить від жодних урядів чи компаній.';

  @override
  String get goalIndependentBody =>
      'Офіційні дані про інфляцію надходять від урядів і великих організацій і можуть бути запізнілими, усередненими або складними для перевірки. Ми вважаємо, що кожен має бачити, що насправді відбувається з цінами.';

  @override
  String get goalHowHeading => 'Як це працює';

  @override
  String get goalHowBody =>
      'Кожна відсканована ціна додає маленький фрагмент до спільної картини. З часом ці фрагменти показують, як змінюється ціна того самого товару від крамниці до крамниці та від місяця до місяця.';

  @override
  String get goalAheadHeading => 'Куди ми рухаємося';

  @override
  String get goalAheadWorld => 'Збирати ціни з усього світу.';

  @override
  String get goalAheadCompare =>
      'Порівнювати товари однієї компанії в різних регіонах і країнах.';

  @override
  String get goalAheadMonitor =>
      'Стежити за інфляцією та шринкфляцією з часом за допомогою інструментів, доступних кожному.';

  @override
  String get goalClosing =>
      'Ми хочемо збирати про вас якомога менше даних. Що саме ми зберігаємо, сказано в розділі про конфіденційність.';

  @override
  String get storeTagBarcode => 'На цінниках є штрихкод товару';

  @override
  String get detailTitle => 'Про товар';

  @override
  String get detailBrand => 'Бренд';

  @override
  String get detailBarcode => 'Штрихкод';

  @override
  String get detailShopCode => 'Код магазину';

  @override
  String get detailGrade => 'Категорія';

  @override
  String get detailLowest => 'Найнижча';

  @override
  String get detailHighest => 'Найвища';

  @override
  String get detailLatest => 'Остання ціна';

  @override
  String get detailStores => 'Магазини';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Близько $price $currency за $size';
  }

  @override
  String get detailRegularOnly =>
      'Звичайні ціни за останні 180 днів. Акційні ціни та ціни за карткою не враховуються.';

  @override
  String detailSince(String change, String month) {
    return '$change з: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Переглянуто ваших останніх збережених цін: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Ціна за одиницю на ціннику: $price';
  }

  @override
  String get storeWhichOne => 'У якому ви магазині?';

  @override
  String get storeNoneOfThese => 'Жоден із них';

  @override
  String get offlineBanner =>
      'Немає зв’язку. Скани зберігаються й надсилаються пізніше.';

  @override
  String offlineWaiting(int count) {
    return 'Очікують надсилання: $count';
  }

  @override
  String get meDebugging => 'Налагодження';

  @override
  String get meDebuggingDetail =>
      'Додаткові інструменти для з’ясування проблем із застосунком.';

  @override
  String get fixSavePhoto => 'Зберегти фото на телефон';

  @override
  String get fixPhotoSaved => 'Фото збережено в Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Не вдалося зберегти фото.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency за $size';
  }

  @override
  String get messagesTitle => 'Повідомлення';

  @override
  String get messagesIntro =>
      'Напишіть нам про проблему або ідею. Наші відповіді з’являться тут. Застосунок перевіряє відповіді під час запуску та раз на годину, поки він відкритий.';

  @override
  String get messagesEmpty => 'Повідомлень поки немає.';

  @override
  String get messagesHint => 'Ваше повідомлення';

  @override
  String get messagesSend => 'Надіслати';

  @override
  String get messagesYou => 'Ви';

  @override
  String get messagesNew => 'Нове';

  @override
  String get messagesLimited =>
      'Сьогодні ви надіслали багато повідомлень. Дочекайтеся відповіді.';

  @override
  String get messagesSendFailed =>
      'Повідомлення не надіслано. Перевірте з’єднання та спробуйте ще раз.';

  @override
  String get privacyMessagesHeading => 'Повідомлення нам';

  @override
  String get privacyMessagesBody =>
      'Якщо ви пишете нам на екрані «Профіль», ми зберігаємо ваше повідомлення та нашу відповідь разом із вашим випадковим ID, щоб могти вам відповісти. Не вказуйте в повідомленні ім’я, контактні дані чи щось особисте. Читати їх можемо лише ми; іншим людям вони ніколи не показуються. Ми зберігаємо їх, доки ви не видалите свої дані.';
}
