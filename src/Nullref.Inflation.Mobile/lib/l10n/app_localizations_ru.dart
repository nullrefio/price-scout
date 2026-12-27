// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonDiscard => 'Удалить';

  @override
  String get commonKeep => 'Оставить';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonTryAgain => 'Повторить';

  @override
  String get commonVerify => 'Подтвердить';

  @override
  String get commonEdit => 'Изменить';

  @override
  String get commonChange => 'Сменить';

  @override
  String get commonGotIt => 'Понятно';

  @override
  String get commonTakePhoto => 'Сканировать цену';

  @override
  String get fixNoTagNumber => 'Номер штрихкода на ценнике не прочитан.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Номер $code на ценнике — не полный штрихкод, поэтому он не используется.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Номер $code на ценнике — внутренний номер магазина, а не штрихкод товара.';
  }

  @override
  String get fixCouldNotDiscard => 'Не удалось удалить.';

  @override
  String get fixCouldNotRead => 'Не удалось загрузить эту цену.';

  @override
  String get fixScanTitle => 'Сканируйте штрихкод товара';

  @override
  String fixUseShelfCode(String code) {
    return 'Как на ценнике: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Штрихкоды на ценнике и на товаре разные. Какой верный?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Ценник: $tag\nТовар: $product';
  }

  @override
  String get fixUseTagCode => 'Взять код с ценника';

  @override
  String get fixUseProductCode => 'Взять код товара';

  @override
  String get fixDecodedFromPhoto => 'Прочитано с фото';

  @override
  String get fixReadFromDigits => 'Прочитан по напечатанным цифрам';

  @override
  String get fixFromTag => 'С ценника';

  @override
  String get fixCopiedFromShelf => 'Скопировано с ценника';

  @override
  String get fixScannedFromProduct => 'Отсканирован с товара';

  @override
  String get fixScanToVerify =>
      'Отсканируйте штрихкод товара, чтобы подтвердить цену.';

  @override
  String get fixAlreadySent => 'Эта цена уже отправлена.';

  @override
  String get fixCouldNotSave => 'Не удалось сохранить.';

  @override
  String get fixTitleVerify => 'Проверка цены';

  @override
  String get fixTitleEditBarcodes => 'Изменить штрихкоды';

  @override
  String fixNextOf(int total, int position) {
    return 'Следующая из $total: $position';
  }

  @override
  String get fixSaveChanges => 'Сохранить';

  @override
  String get fixPhotoLabel => 'Фото ценника';

  @override
  String get fixPhotoError => 'Не удаётся показать фото.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Проверить $count поля',
      many: 'Проверить $count полей',
      few: 'Проверить $count поля',
      one: 'Проверить $count поле',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Эту цену уже нельзя изменить.';

  @override
  String fixPhotoTaken(String time) {
    return 'Фото снято $time';
  }

  @override
  String get fixShelfCodeLabel => 'Штрихкод на ценнике';

  @override
  String get fixProductBarcodeLabel => 'Штрихкод на товаре';

  @override
  String get fixBarcodesMatch => 'Штрихкоды на ценнике и упаковке совпадают';

  @override
  String get fixNoProductCode =>
      'Штрихкод товара не прочитан. Отсканируйте код на товаре.';

  @override
  String get fixScanProductButton => 'Сканировать штрихкод';

  @override
  String get fixCardLabelPhoto => 'Фото ценника';

  @override
  String get chipWaiting => 'Ждёт отправки';

  @override
  String get chipUploading => 'Отправляется';

  @override
  String get chipUploadRefused => 'Отправка отклонена';

  @override
  String get modelStatusUnknown => 'Неизвестно';

  @override
  String get modelStatusPending => 'Обработка';

  @override
  String get modelStatusAccepted => 'Принято';

  @override
  String get modelStatusNeedsReview => 'Нужны данные';

  @override
  String get modelStatusRejected => 'Отклонено';

  @override
  String get modelStatusAwaitingVerification => 'Ждёт проверки';

  @override
  String get modelPriceTypeUnknown => 'Неизвестно';

  @override
  String get modelPriceTypeRegular => 'Обычная';

  @override
  String get modelPriceTypePromotion => 'Акция';

  @override
  String get modelPriceTypeLoyalty => 'По карте';

  @override
  String tagSale(String now, String regular) {
    return 'Акция: $now (обычно $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Дата на ценнике: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Предложение: $count шт. за $total ($each за штуку). Одна штука отдельно может стоить дороже.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Цена действует до $date.';
  }

  @override
  String tagSays(String badge) {
    return 'На ценнике: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Возможно, этот штрихкод: $code';
  }

  @override
  String get tagUseThisCode => 'Использовать этот штрихкод';

  @override
  String get tagDiffers => 'Этот штрихкод отличается от номера на ценнике.';

  @override
  String tagProbably(String name) {
    return 'Вероятно: $name';
  }

  @override
  String get tagUseThis => 'Выбрать';

  @override
  String get entryMarkConfident => 'Прочитано с фото';

  @override
  String get entryMarkCheck => 'Проверьте';

  @override
  String get entryMarkNotRead => 'Не прочитано';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Проверьте. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Не прочитано. $note';
  }

  @override
  String get entryAddDeposit => 'Добавить залог';

  @override
  String get entryDeposit => 'Залог за тару';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'На кассе: $total $currency';
  }

  @override
  String get entryPrice => 'Цена';

  @override
  String get entryCurrency => 'Валюта';

  @override
  String get entryUnitPrice => 'Цена за единицу на ценнике (необязательно)';

  @override
  String get entryProductName => 'Название товара';

  @override
  String get entryRequired => 'Обязательно';

  @override
  String get entryEnglishName => 'Название на английском';

  @override
  String get entryEnglishNameOptional =>
      'Название на английском (необязательно)';

  @override
  String get entryBrand => 'Бренд (необязательно)';

  @override
  String get entrySize => 'Фасовка';

  @override
  String get entryUnit => 'Единица';

  @override
  String get entryBadBarcode =>
      'Неверный штрихкод. Проверьте цифры или очистите поле.';

  @override
  String get entryShopCode =>
      'Это внутренний код магазина, а не штрихкод товара. Отсканируйте код на товаре.';

  @override
  String get entryUnknownCurrency => 'Неизвестный код';

  @override
  String get entryEnterPrice => 'Введите цену';

  @override
  String entryNoDecimals(String currency) {
    return 'В валюте $currency нет дробной части. Вводите только цифры.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Не больше $decimals знака после запятой',
      many: 'Не больше $decimals знаков после запятой',
      few: 'Не больше $decimals знаков после запятой',
      one: 'Не больше $decimals знака после запятой',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Введите залог, как напечатано';

  @override
  String get entryEnterSize => 'Введите фасовку';

  @override
  String get entryDigitsOnly => 'Только цифры, без разделителей тысяч';

  @override
  String get entryPickUnit => 'Выберите единицу';

  @override
  String get entryUnitPriceAsPrinted =>
      'Введите цену за единицу, как напечатано';

  @override
  String get camStepStore => 'Выберите магазин';

  @override
  String get camStepPhotograph => 'Сканируйте ценники';

  @override
  String get camStepCheck => 'Проверьте цены';

  @override
  String get camChooseFromGallery => 'Выбрать из галереи';

  @override
  String get camCheckLink => 'Проверить →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count не отправлено',
      many: '$count не отправлено',
      few: '$count не отправлены',
      one: '$count не отправлена',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Не удалось открыть галерею.';

  @override
  String get camNotAPicture =>
      'Не удалось прочитать этот файл как изображение.';

  @override
  String get camCameraUnavailable =>
      'Камера недоступна. Проверьте разрешение в настройках.';

  @override
  String get camPhotoFailed => 'Не удалось сделать фото.';

  @override
  String get camSaveFailed =>
      'Не удалось сохранить на телефоне. Проверьте свободное место.';

  @override
  String get camAlreadySent => 'Это уже отправлено.';

  @override
  String get camHintPoint =>
      'Наведите камеру на ценники и нажмите «Сканировать цену».';

  @override
  String get camHintShelf =>
      'Один ценник или целая полка — подойдёт и то и другое.';

  @override
  String get camHintDone =>
      'Когда закончите, нажмите «Готово» и проверьте цены.';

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
  String get camUndoLast => 'Отменить';

  @override
  String get checkTitle => 'Проверка цен';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Проверить $count цены',
      many: 'Проверить $count цен',
      few: 'Проверить $count цены',
      one: 'Проверить $count цену',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё отправляются $count фото.',
      many: 'Ещё отправляются $count фото.',
      few: 'Ещё отправляются $count фото.',
      one: 'Ещё отправляется $count фото.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Не удалось подтвердить, потяните вниз и повторите:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Не удалось подтвердить:\n$names';
  }

  @override
  String get checkNoPrice => 'Нет цены';

  @override
  String get checkNeedsBarcode => 'Нужен штрихкод товара';

  @override
  String get checkBarcodesDiffer => 'Штрихкоды разные';

  @override
  String get checkNeedsLook => 'Нужно проверить';

  @override
  String checkProcessingHeading(int count) {
    return 'Ещё не готовы ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Фото сделано в $time';
  }

  @override
  String get checkPhotoSending =>
      'Отправляется. Цену можно будет проверить позже.';

  @override
  String get checkPhotoProcessing =>
      'Обрабатывается. Цену можно будет проверить позже.';

  @override
  String get checkNothing =>
      'Пока проверять нечего. Фото читаются после отправки; потяните вниз, чтобы обновить.';

  @override
  String checkNeedHeading(int count) {
    return 'Нужно проверить ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Расхождение цены ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Не совпадает с ценой за единицу на ценнике';

  @override
  String get checkDismissAll => 'Отклонить все';

  @override
  String checkDismissTitle(int count) {
    return 'Отклонить все ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Ничего из этого не записано. При отклонении эти цены и их фото удаляются навсегда.';

  @override
  String checkDismissFailed(String names) {
    return 'Не удалось отклонить:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Готовы ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Открыть $count';
  }

  @override
  String get checkAcceptAll => 'Принять все';

  @override
  String checkAcceptAllCount(int count) {
    return 'Принять все ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Сначала проверьте каждую: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Принято: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нужно проверить',
      many: '$count нужно проверить',
      few: '$count нужно проверить',
      one: '$count нужно проверить',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count с ошибкой',
      many: '$count с ошибкой',
      few: '$count с ошибкой',
      one: '$count с ошибкой',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Принять $count цены?',
      many: 'Принять $count цен?',
      few: 'Принять $count цены?',
      one: 'Принять $count цену?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count останутся в списке: $why.',
      many: '$count останутся в списке: $why.',
      few: '$count останутся в списке: $why.',
      one: '$count останется в списке: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Принять $count';
  }

  @override
  String get checkDiscardTitle => 'Удалить эту цену?';

  @override
  String get checkDiscardMessage =>
      'Она ещё не записана. Цена и её фото будут удалены навсегда.';

  @override
  String get checkFlagNotReady => 'не готово';

  @override
  String get checkFlagProductBarcode => 'нужен штрихкод товара';

  @override
  String get checkFlagBarcodesDiffer => 'штрихкоды разные';

  @override
  String get checkFlagNoPrice => 'нет цены';

  @override
  String get checkFlagNoCurrency => 'нет валюты';

  @override
  String get checkFlagNoName => 'нет названия';

  @override
  String get checkFlagNoSize => 'нет фасовки';

  @override
  String get checkFlagPrice => 'проверить цену';

  @override
  String get checkFlagCurrency => 'проверить валюту';

  @override
  String get checkFlagDeposit => 'проверить залог';

  @override
  String get checkFlagSize => 'проверить фасовку';

  @override
  String get checkFlagUnit => 'проверить единицу';

  @override
  String get checkFlagName => 'проверить название';

  @override
  String get checkFlagSaleDate => 'проверить дату акции';

  @override
  String get checkFlagReview => 'проверьте';

  @override
  String get historyTitle => 'История';

  @override
  String get historyFilterToCheck => 'Проверить';

  @override
  String get historyFilterInProgress => 'В обработке';

  @override
  String get historyFilterProblems => 'Проблемы';

  @override
  String get historyFilterAll => 'Все';

  @override
  String get historyReadFailed => 'Не удалось загрузить ваши цены.';

  @override
  String get historyDiscardMessage =>
      'Она ещё не отправлена. Удаление навсегда убирает её и фото с этого телефона.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось прочитать $count сохранённой цены на этом телефоне.',
      many: 'Не удалось прочитать $count сохранённых цен на этом телефоне.',
      few: 'Не удалось прочитать $count сохранённые цены на этом телефоне.',
      one: 'Не удалось прочитать $count сохранённую цену на этом телефоне.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Проверить ($count)';
  }

  @override
  String get historyYourPrices => 'Ваши цены';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count проблемы',
      many: '$count проблем',
      few: '$count проблемы',
      one: '$count проблема',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count в обработке',
      many: '$count в обработке',
      few: '$count в обработке',
      one: '$count в обработке',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Здесь пока пусто.';

  @override
  String get historyLoadMore => 'Показать ещё';

  @override
  String get historyFilterTooltip => 'Фильтр по статусу';

  @override
  String get historyLabelPhoto => 'Фото ценника';

  @override
  String get historyRetryNow => 'Повторить';

  @override
  String get netBadSignIn => 'Не удалось войти. Повторите через минуту.';

  @override
  String get netUnexpectedReply =>
      'Что-то пошло не так. Повторите через минуту.';

  @override
  String get netTimeout => 'Это заняло слишком много времени. Повторите.';

  @override
  String get netUnreachable =>
      'Не удалось подключиться. Проверьте связь и повторите.';

  @override
  String get netRequestFailed => 'Что-то пошло не так. Повторите через минуту.';

  @override
  String get netServerProblem => 'Что-то пошло не так. Повторите через минуту.';

  @override
  String get netPhotoMissing => 'Фото для этой цены не найдено.';

  @override
  String get netUploadFailed => 'Отправить не удалось.';

  @override
  String get netCatalogFailed => 'Не удалось обновить список товаров.';

  @override
  String get netLocationOff => 'Геолокация выключена.';

  @override
  String get netLocationNeeded =>
      'Чтобы найти магазин, где вы находитесь, нужен доступ к геолокации.';

  @override
  String get netLocationBlocked =>
      'Доступ к геолокации заблокирован. Разрешите его в настройках приложения.';

  @override
  String get netLocationApproximate =>
      'Разрешено только примерное местоположение. Включите точное в настройках приложения.';

  @override
  String get netLocationNoFix =>
      'Не удалось определить ваше местоположение. Подойдите к окну и повторите.';

  @override
  String get listUnnamedItem => 'Без названия';

  @override
  String get listLoading => 'Загрузка';

  @override
  String get listRetry => 'Повторить';

  @override
  String get listNavAdd => 'Сканировать';

  @override
  String get listNavProducts => 'Товары';

  @override
  String get listNavMe => 'Профиль';

  @override
  String get listNavInfo => 'Инфо';

  @override
  String get infoTitle => 'Как это работает';

  @override
  String get infoStepsHeading => 'Сканирование цен шаг за шагом';

  @override
  String infoStep1(String scanTab) {
    return 'Откройте вкладку «$scanTab» и выберите магазин, в котором вы находитесь. Всегда выбирайте магазин, чтобы цены попадали в нужное место.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Нажмите «$scanTags» и сфотографируйте ценники. Сделайте сколько угодно снимков, затем нажмите «$done».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Проверьте цены. Нажмите «$verify», чтобы посмотреть одну цену, или «$acceptAll», когда все цены читаются чётко.';
  }

  @override
  String get infoTagHeading => 'Один ценник';

  @override
  String get infoTagBody =>
      'Заполните кадр ценником, чтобы цена и штрихкод были чёткими. Магазины, отмеченные в списке значком штрихкода, печатают штрихкод товара (UPC) на ценнике. Для таких магазинов ценника достаточно, и товар в кадр включать не нужно. Для остальных включите в кадр и товар, чтобы был виден его штрихкод.';

  @override
  String get infoShelfHeading => 'Несколько ценников';

  @override
  String get infoShelfBody =>
      'Сфотографируйте сразу всю полку. Каждый ценник станет отдельной ценой. Отойдите так, чтобы все ценники поместились, и держите телефон ровно.';

  @override
  String get infoBarcodeHeading => 'Сканирование штрихкода';

  @override
  String get infoBarcodeBody =>
      'Нужно только в магазинах без значка штрихкода, где на ценнике нет штрихкода товара. Отсканируйте штрихкод на упаковке и держите его внутри рамки.';

  @override
  String get infoTipsHeading => 'Полезно знать';

  @override
  String get infoTip1 =>
      'Фото хранятся на вашем телефоне и отправляются, когда есть связь.';

  @override
  String get infoTip2 => 'Неясные цены оставляются вам для проверки.';

  @override
  String get utilUnderMinute => 'меньше 1 мин';

  @override
  String utilMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String utilHours(int hours) {
    return '$hours ч';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get privacyTitle => 'Конфиденциальность и условия';

  @override
  String get privacyWhoHeading => 'Кто вы';

  @override
  String get privacyWhoBody =>
      'Мы не спрашиваем ваше имя, электронную почту или номер телефона, и здесь нет учётной записи, в которую нужно входить. Приложение присваивает каждой установке случайный идентификатор, чтобы сервер знал, какие сканирования пришли из одного и того же приложения. При переустановке создаётся новый.';

  @override
  String get privacyKeepHeading => 'Что мы храним';

  @override
  String get privacyKeepBody =>
      'Для каждого сканирования: штрихкоды, цену и сведения о товаре, магазин, время и ваш случайный идентификатор. На основе этих данных сервер также объединяет ваши сканирования в сеансы, поэтому он хранит сведения о том, в каких магазинах и когда выполнялись сканирования с этим идентификатором. Технические журналы записывают идентификатор при каждом запросе. Когда телефон регистрируется впервые, сервер также записывает его интернет-адрес, чтобы замечать массовые регистрации. Адрес удаляется через 30 дней или сразу, когда вы удаляете свои данные.';

  @override
  String get privacyNoAdsHeading => 'Без рекламы и слежки';

  @override
  String get privacyNoAdsBody =>
      'Рекламы нет, и мы не добавляем никакой собственной аналитики или отслеживания. Приложение никогда не считывает ваше местоположение в фоновом режиме и прекращает отправку сканирований, пока оно не на экране.';

  @override
  String get privacyLocationHeading => 'Местоположение';

  @override
  String get privacyLocationBody =>
      'Местоположение считывается только во время использования приложения: когда вы открываете экран «Сканировать цены», начинаете сканирование либо выбираете или добавляете магазин. Оно используется, чтобы найти магазин, в котором вы находитесь. Сервер получает ваше местоположение, чтобы показать ближайшие магазины, а когда вы добавляете магазин, оно сохраняется как местоположение этого магазина. Сканирования сохраняются с магазином, а не с вашим местоположением. Телефон запоминает ближайшие магазины, место, где вы их искали, и последний выбранный вами магазин вместе с вашим местоположением в тот момент.';

  @override
  String get privacyPhotosHeading => 'Фотографии';

  @override
  String get privacyPhotosBody =>
      'Фото отправляется, только если товар ещё не известен или вы не подтвердили цену. Сервер удаляет из него скрытые данные, например где и когда оно сделано, и удаляет фото после обработки этикетки. Ежечасная очистка удаляет любое фото старше часа. Фото, ожидающее отправки, остаётся на телефоне, пока не будет отправлено или пока вы его не удалите. Чтобы вы могли сверить цену, телефон также хранит копию, пока цена не проверена, не отклонена или не записана, но не дольше 7 дней. Чтобы получить данные с этикетки, сервер может отправить фото внешнему сервису ИИ, у которого свои правила хранения. Фотографируйте ценники и товары, а не людей.';

  @override
  String get privacyCompaniesHeading => 'Другие компании';

  @override
  String get privacyCompaniesBody =>
      'Штрихкоды и текст читаются на вашем телефоне с помощью ML Kit от Google. Google собирает из него диагностические данные и данные об использовании, например модель вашего телефона и то, насколько хорошо он справился, и может отправлять их, когда приложение закрыто. Когда вы добавляете магазин, используется поиск адреса вашего телефона, который обеспечивает его производитель или Google. В магазине Walmart в США телефон может открыть страницу товара на walmart.com, чтобы найти его штрихкод. При этом Walmart видит интернет-адрес вашего телефона, как при обычном посещении сайта.';

  @override
  String get privacyDeletingHeading => 'Удаление ваших данных';

  @override
  String get privacyDeletingBody =>
      '«Удалить мои данные» на экране профиля удаляет ваши сканирования, сеансы и случайный идентификатор с сервера и с этого телефона. Добавленные вами магазины и названия товаров остаются, без каких-либо сведений о том, кто их добавил.';

  @override
  String get privacyContactHeading => 'Контакты';

  @override
  String get privacyContactBody =>
      'Вопросы об этом тексте или о данных, хранящихся на сервере: cdavis@nullref.io. Мы не можем найти ваши сканирования по имени, потому что сервер не знает вашего имени. Чтобы удалить их, используйте «Удалить мои данные».';

  @override
  String get privacyTermsHeading => 'Условия использования';

  @override
  String get privacyTermsBody =>
      'Отправленные вами цены могут показываться другим и использоваться в статистике цен без вашего идентификатора. Отправляйте только то, что видели сами, и соблюдайте правила магазина, в котором находитесь. Мы можем отклонять записи или блокировать приложение, которое отправляет ложные или злонамеренные записи. Цены поступают от покупателей и могут быть неверными или устаревшими, поэтому не полагайтесь на них.';

  @override
  String get privacyStoreDataHeading => 'Данные о магазинах';

  @override
  String get privacyStoreDataBody =>
      'Названия и расположение магазинов включают данные из OpenStreetMap, © участники OpenStreetMap, и из Overture Maps.';

  @override
  String get meDeleteTitle => 'Удалить ваши данные?';

  @override
  String get meDeleteMessage =>
      'Ваши сканирования, сеансы, уровни и идентификатор будут удалены с сервера, а сканирования, ожидающие на этом телефоне, будут отброшены. Это нельзя отменить.';

  @override
  String get meDeleteConfirm => 'Удалить';

  @override
  String get meDeleted => 'Ваши данные удалены.';

  @override
  String get meChangeIdTitle => 'Сменить ID устройства?';

  @override
  String get meChangeIdMessage =>
      'Это то же самое, что создать новую учётную запись. Вы получите новый ID, а ваши сканирования, сессии и уровни останутся со старым ID, вернуть который нельзя. Это можно делать раз в сутки.';

  @override
  String get meChangeIdConfirm => 'Сменить ID';

  @override
  String get meIdChanged => 'Теперь у вас новый ID устройства.';

  @override
  String get meIdChangeLimited =>
      'ID можно менять раз в сутки. Попробуйте позже.';

  @override
  String meNothingDeleted(String reason) {
    return 'Ничего не удалено. $reason';
  }

  @override
  String get meAppBuild => 'Сборка приложения';

  @override
  String get meAppBuildCopied => 'Сборка приложения скопирована.';

  @override
  String get meServerBuild => 'Сборка сервера';

  @override
  String get meServerBuildUnknown => 'неизвестно';

  @override
  String get meServerBuildCopied => 'Сборка сервера скопирована.';

  @override
  String get meScansSent => 'Отправлено';

  @override
  String get meToCheck => 'Проверить';

  @override
  String get meAccepted => 'Принято';

  @override
  String get meBeingProcessed => 'В обработке';

  @override
  String get meDeleteData => 'Удалить мои данные';

  @override
  String get meHistory => 'История';

  @override
  String get meAllowUploads => 'Разрешить загрузку фото';

  @override
  String get meAllowUploadsDetail =>
      'Выкл.: можно отправлять только фото, снятые камерой. Вкл.: можно также выбирать фото из галереи.';

  @override
  String get meAdvanced => 'Дополнительно';

  @override
  String get meSentCaptures => 'Отправленное';

  @override
  String get meDetails => 'Подробности';

  @override
  String get meAnonymous => 'Анонимный участник';

  @override
  String get meNoName => 'Имя и эл. почта не хранятся.';

  @override
  String get meSignedUp => 'Дата начала';

  @override
  String get meDifferentProducts => 'Разных товаров';

  @override
  String get meDifferentStores => 'Разных магазинов';

  @override
  String get meScansPerSession => 'Сканов за визит';

  @override
  String get meTimeScanning => 'Время сканирования';

  @override
  String get meWaiting => 'Ждут на этом телефоне';

  @override
  String get meDeviceId => 'ID устройства';

  @override
  String get sessionTitle => 'Сеансы сканирования';

  @override
  String get lookTitle => 'Оформление';

  @override
  String get lookTheme => 'Тема';

  @override
  String get lookLight => 'Светлая';

  @override
  String get lookDark => 'Тёмная';

  @override
  String get lookPhone => 'Телефон';

  @override
  String get lookPhoneNote =>
      '«Телефон» — как в настройках телефона: светлая или тёмная.';

  @override
  String get storeSentLater => 'Магазин отправится вместе с первой ценой.';

  @override
  String get storeRequired => 'Обязательно';

  @override
  String get storeAddTitle => 'Добавить магазин';

  @override
  String get storeReadingAddress => 'Определяем адрес';

  @override
  String get storeName => 'Название магазина';

  @override
  String get storeChain => 'Сеть (необязательно)';

  @override
  String get storeCity => 'Город или посёлок';

  @override
  String get storeState => 'Область или уезд (необязательно)';

  @override
  String get storeRegion => 'Регион (необязательно)';

  @override
  String get storeCountry => 'Код страны';

  @override
  String get storeCountryHelp => 'Две буквы, например EE или US';

  @override
  String get storeCountryError => 'Две буквы';

  @override
  String get storeAddButton => 'Добавить';

  @override
  String get storePositionFailed =>
      'Не удалось определить ваше местоположение.';

  @override
  String get storeLoadFailed => 'Не удалось загрузить магазины.';

  @override
  String storeSeenBefore(String city) {
    return '$city · вы здесь уже были';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · добавлен на этом телефоне';
  }

  @override
  String get storeWithin => 'В радиусе';

  @override
  String get storeOpenSettings => 'Настройки';

  @override
  String get storeFinding => 'Ищем магазины рядом';

  @override
  String storeNoNameMatch(String distance) {
    return 'В радиусе $distance нет магазина с таким названием.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'В радиусе $distance нет известных магазинов.';
  }

  @override
  String get storeNoneRemembered => 'Рядом нет магазинов из прошлых визитов.';

  @override
  String get productReadFailed => 'Не удалось загрузить товары.';

  @override
  String get productScan => 'Сканировать товар';

  @override
  String get productUnknown =>
      'Этот товар ещё никто не записал. Отсканируйте его ценник во вкладке «Сканировать», чтобы внести первую цену.';

  @override
  String get productLookupFailed => 'Не удалось найти товар. Проверьте связь.';

  @override
  String get productLookingUp => 'Ищем...';

  @override
  String get productTitle => 'Товары';

  @override
  String get productTrends => 'Динамика';

  @override
  String get productSearch => 'Название товара или UPC';

  @override
  String get productNoneFound => 'Товары не найдены.';

  @override
  String get productLoadMore => 'Показать ещё';

  @override
  String get productListUpdating => 'Обновляем список товаров на телефоне...';

  @override
  String get productListMissing => 'На этом телефоне ещё нет списка товаров.';

  @override
  String get productListProgress => 'Обновление списка товаров';

  @override
  String productListFailed(String error) {
    return 'Не удалось обновить список товаров. $error';
  }

  @override
  String get trendReadPricesFailed => 'Не удалось загрузить цены.';

  @override
  String get trendReadFailed => 'Не удалось загрузить динамику цен.';

  @override
  String get trendTitle => 'Цены';

  @override
  String get trendNoPrices =>
      'Для этого товара ещё нет цен. Отсканируйте его ценник во вкладке «Сканировать», чтобы внести первую.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · обычная цена';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency за $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'От $low до $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цены',
      many: '$count цен',
      few: '$count цены',
      one: '$count цена',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores магазина',
      many: '$stores магазинов',
      few: '$stores магазинов',
      one: '$stores магазина',
    );
    return '$_temp0 из $_temp1, последняя $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пока только $count цены, не полагайтесь на них сильно.',
      many: 'Пока только $count цен, не полагайтесь на них сильно.',
      few: 'Пока только $count цены, не полагайтесь на них сильно.',
      one: 'Пока только $count цена, она может быть нетипичной.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Этим ценам $days дня.',
      many: 'Этим ценам $days дней.',
      few: 'Этим ценам $days дня.',
      one: 'Этим ценам $days день.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цены',
      many: '$count цен',
      few: '$count цены',
      one: '$count цена',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'По регионам, за $unit';
  }

  @override
  String get trendWholeCountry => 'Вся страна';

  @override
  String get trendNoPricesHere => 'Здесь пока нет цен.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Для динамики нужны цены за два разных месяца. Пока есть только $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Медианная цена за $unit по месяцам, с $first по $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цены',
      many: '$count цен',
      few: '$count цены',
      one: '$count цена',
    );
    return '$_temp0 · упаковка $size $unit';
  }

  @override
  String get trendPackSmaller => 'Упаковка стала меньше.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: динамика, за $unit';
  }

  @override
  String get trendMineFailed => 'Не удалось загрузить ваши цены.';

  @override
  String get trendNothingToCompare =>
      'Пока нечего сравнивать. Товар появится здесь, когда будут цены за два разных месяца.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Среднее (медианное) изменение цены за единицу по $count отсканированным вами товарам',
      many:
          'Среднее (медианное) изменение цены за единицу по $count отсканированным вами товарам',
      few:
          'Среднее (медианное) изменение цены за единицу по $count отсканированным вами товарам',
      one: 'Изменение цены за единицу по $count отсканированному вами товару',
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
    return 'С $first до $latest $currency за $unit';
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
      other: '$count скана',
      many: '$count сканов',
      few: '$count скана',
      one: '$count скан',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скана на этом телефоне ещё не учтены.',
      many: '$count сканов на этом телефоне ещё не учтены.',
      few: '$count скана на этом телефоне ещё не учтены.',
      one: '$count скан на этом телефоне ещё не учтён.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Сеансов сканирования пока нет.';

  @override
  String get sessionLoadMore => 'Показать ещё';

  @override
  String get sentFilterTooltip => 'Фильтр по статусу';

  @override
  String get sentFilterAll => 'Все';

  @override
  String get sentLegend => 'Обозначения';

  @override
  String get sentNothing => 'Пока ничего не отправлено.';

  @override
  String get sentLoadMore => 'Показать ещё';

  @override
  String get scanTitle => 'Сканируйте штрихкод';

  @override
  String get scanBadRead => 'Штрихкод прочитан неверно. Попробуйте ещё.';

  @override
  String get scanShopCode =>
      'Это внутренний код магазина, а не штрихкод товара.';

  @override
  String get scanHold => 'Держите штрихкод внутри рамки.';

  @override
  String get scanSkip => 'Пропустить';

  @override
  String get scanNoCamera =>
      'Камера недоступна. Разрешите доступ в настройках приложения.';

  @override
  String get scanTorch => 'Фонарик';

  @override
  String get awardNoLevel => 'Пока нет уровня';

  @override
  String get awardProgressLabel => 'Прогресс до следующего уровня';

  @override
  String get awardTop => 'Вы достигли высшего уровня.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target скана',
      many: '$target сканов',
      few: '$target сканов',
      one: '$target скана',
    );
    return '$scans из $_temp0. До уровня «$level» осталось: $remaining.';
  }

  @override
  String get awardEarned => 'Получен';

  @override
  String get awardNotEarned => 'Ещё не получен';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скана',
      many: '$count сканов',
      few: '$count скана',
      one: '$count скан',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Зевака у витрин';

  @override
  String get awardBargainHunter => 'Охотник за скидками';

  @override
  String get awardPriceSleuth => 'Ценовой сыщик';

  @override
  String get awardMarketWatcher => 'Наблюдатель рынка';

  @override
  String get awardInflationOracle => 'Оракул инфляции';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недели подряд',
      many: '$count недель подряд',
      few: '$count недели подряд',
      one: '$count неделя подряд',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Прогресс к цели недели';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Цель недели выполнена: $count скана.',
      many: 'Цель недели выполнена: $count сканов.',
      few: 'Цель недели выполнена: $count скана.',
      one: 'Цель недели выполнена: $count скан.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal скана',
      many: '$goal сканов',
      few: '$goal сканов',
      one: '$goal скана',
    );
    return '$done из $_temp0 на этой неделе.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Отладочная сборка, сервер: $server';
  }

  @override
  String get meServerLocal => 'Локальный';

  @override
  String get meServerProduction => 'Рабочий';

  @override
  String get meServerAddressInvalid => 'Адрес сервера в этой сборке неверный.';

  @override
  String get meServerAddressInsecure =>
      'Этой сборке нужен защищённый (https) адрес сервера.';

  @override
  String get serverPhotoPurged =>
      'Фото удалено раньше, чем его прочитали. Введите данные и отправьте снова.';

  @override
  String get serverGaveUp =>
      'Эту цену не удалось прочитать. Исправьте и отправьте снова.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Штрихкод на ценнике принадлежит другому товару.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'В этой сети штрихкод с ценника уже относится к другому товару.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'В этом магазине штрихкод с ценника уже относится к другому товару.';

  @override
  String get serverNoBarcode =>
      'Штрихкод не отсканирован и не прочитан с фото.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Штрихкод на ценнике ($tag) и на товаре ($product) разные. Какой верный?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code — неверный штрихкод.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code — не штрихкод товара. Отсканируйте тот, что на товаре.';
  }

  @override
  String get serverNoPrice => 'Цена не введена и не прочитана с ценника.';

  @override
  String get serverPriceNotPositive => 'Цена должна быть больше 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Введённая цена $typed отличается от цены на ценнике, $label.';
  }

  @override
  String get serverNoCurrency => 'Валюта не введена и не прочитана с ценника.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency — неизвестный код валюты.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Указана валюта $currency, но цены в этом магазине — в $local.';
  }

  @override
  String get serverNeedsName => 'Новому товару нужно название.';

  @override
  String get serverNeedsSize => 'Новому товару нужна фасовка.';

  @override
  String get serverSizeNotPositive => 'Фасовка должна быть больше 0.';

  @override
  String get serverNeedsUnit => 'Новому товару нужна единица измерения.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'за килограмм',
      'litre': 'за литр',
      'piece': 'за штуку',
      'other': 'за единицу',
    });
    return 'Это сильно отличается от обычной цены — около $median $currency $_temp0. Проверьте и отправьте снова, если всё верно.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'за килограмм',
      'litre': 'за литр',
      'piece': 'за штуку',
      'other': 'за единицу',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'в килограммах',
      'litre': 'в литрах',
      'piece': 'в штуках',
      'other': 'в других единицах',
    });
    return 'На ценнике цена за единицу указана $_temp0, а фасовка измеряется $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'за килограмм',
      'litre': 'за литр',
      'piece': 'за штуку',
      'other': 'за единицу',
    });
    return 'Цена, делённая на фасовку, даёт $actual $_temp0, а на ценнике указано $printed.';
  }

  @override
  String get meLanguage => 'Язык';

  @override
  String get camWhere => 'Где вы?';

  @override
  String get camStripStore => 'Магазин';

  @override
  String get camStripPhoto => 'Фото';

  @override
  String get camStripCheck => 'Проверка';

  @override
  String get meAutoVerify => 'Автопроверка';

  @override
  String get meAutoVerifyDetail =>
      'Выкл.: вы проверяете каждую цену перед сохранением. Вкл.: чётко прочитанные цены сохраняются без вопросов; всё неясное по-прежнему ждёт вас.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранено $count цен',
      few: 'Сохранены $count цены',
      one: 'Сохранена $count цена',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Требуется обновление';

  @override
  String get updateBody =>
      'Эта версия приложения слишком старая для работы с актуальными ценами. Обновите приложение.';

  @override
  String get updateButton => 'Обновить';

  @override
  String get updateCheckAgain => 'Проверить снова';

  @override
  String get updateOffer => 'Доступна новая версия приложения.';

  @override
  String get updateLater => 'Позже';

  @override
  String get meSimulateOldApp => 'Показать экран обновления';

  @override
  String get trendsFailed => 'Не удалось загрузить тенденции.';

  @override
  String get trendsIndexTitle => 'Насколько выросли цены?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Сравниваемых месяцев: $months';
  }

  @override
  String get trendsYear => '12 месяцев';

  @override
  String get trendsEverything => 'Всё';

  @override
  String get trendsAllProducts => 'Все товары';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Первый месяц = 100. Коснитесь линии, чтобы увидеть месяц.';

  @override
  String get trendsMoversTitle => 'Самые большие изменения за год';

  @override
  String get trendsRose => 'Дорожают быстрее всего';

  @override
  String get trendsFell => 'Дешевеют быстрее всего';

  @override
  String get trendsNoFallers => 'Ни одна цена не снизилась.';

  @override
  String get trendsShrinkTitle => 'Упаковки стали меньше';

  @override
  String trendsShrinkCount(int count) {
    return 'Товаров, ставших меньше за год: $count';
  }

  @override
  String get trendsShrinkNone => 'Уменьшенных упаковок не найдено.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Цена на полке $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change за $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Магазинов: $count';
  }

  @override
  String get trendsShowAll => 'Показать все';

  @override
  String get trendsChainsTitle => 'В каких сетях дешевле?';

  @override
  String get trendsChainsHint =>
      'В сравнении с обычной ценой тех же товаров за последние 6 месяцев.';

  @override
  String trendsCheaper(String size) {
    return 'на $size дешевле';
  }

  @override
  String trendsDearer(String size) {
    return 'на $size дороже';
  }

  @override
  String get trendsTypical => 'Обычная цена';

  @override
  String get trendsSalesTitle => 'Как часто бывают скидки?';

  @override
  String get trendsNotEnough =>
      'Для этого графика пока мало цен. Добавьте цены, чтобы помочь.';

  @override
  String get trendsMine => 'Мои сканирования';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Цен: $prices · Товаров: $products · Магазинов: $stores';
  }

  @override
  String get catDairy => 'Молочные';

  @override
  String get catBakery => 'Выпечка';

  @override
  String get catMeat => 'Мясо и рыба';

  @override
  String get catPantry => 'Бакалея';

  @override
  String get catFrozen => 'Замороженные';

  @override
  String get catDrinks => 'Напитки';

  @override
  String get catSnacks => 'Снеки';

  @override
  String get catHousehold => 'Товары для дома';

  @override
  String get catPersonal => 'Уход за собой';

  @override
  String get catBaby => 'Для детей и питомцев';

  @override
  String get catOther => 'Другое';

  @override
  String get meDistanceUnits => 'Единицы расстояния';

  @override
  String get meKilometres => 'Километры';

  @override
  String get meMiles => 'Мили';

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
    return '$value ми';
  }

  @override
  String distanceFt(String value) {
    return '$value фт';
  }

  @override
  String checkAllDone(String saved) {
    return 'Всё готово. $saved.';
  }

  @override
  String get checkBackToScan => 'Назад к сканированию';

  @override
  String get goalTitle => 'Наша цель';

  @override
  String get goalOpenHeading =>
      'Открытый учёт того, сколько всё стоит на самом деле';

  @override
  String get goalOpenBody =>
      'Price Scout создаёт общими силами базу настоящих цен с полок, которые собирают такие же люди, как вы, по одному ценнику. Он не зависит ни от каких государств и компаний.';

  @override
  String get goalIndependentBody =>
      'Официальные данные об инфляции поступают от государств и крупных организаций и могут быть запоздалыми, усреднёнными или трудно проверяемыми. Мы считаем, что каждый должен видеть, что на самом деле происходит с ценами.';

  @override
  String get goalHowHeading => 'Как это работает';

  @override
  String get goalHowBody =>
      'Каждая отсканированная цена добавляет маленький фрагмент в общую картину. Со временем эти фрагменты показывают, как меняется цена одного и того же товара от магазина к магазину и от месяца к месяцу.';

  @override
  String get goalAheadHeading => 'Куда мы движемся';

  @override
  String get goalAheadWorld => 'Собирать цены по всему миру.';

  @override
  String get goalAheadCompare =>
      'Сравнивать товары одной компании в разных регионах и странах.';

  @override
  String get goalAheadMonitor =>
      'Следить за инфляцией и шринкфляцией с течением времени с помощью инструментов, доступных каждому.';

  @override
  String get goalClosing =>
      'Мы хотим собирать о вас как можно меньше данных. Что именно мы храним, сказано в разделе о конфиденциальности.';

  @override
  String get storeTagBarcode => 'На ценниках есть штрихкод товара';

  @override
  String get detailTitle => 'О товаре';

  @override
  String get detailBrand => 'Бренд';

  @override
  String get detailBarcode => 'Штрихкод';

  @override
  String get detailShopCode => 'Код магазина';

  @override
  String get detailGrade => 'Категория';

  @override
  String get detailLowest => 'Самая низкая';

  @override
  String get detailHighest => 'Самая высокая';

  @override
  String get detailLatest => 'Последняя цена';

  @override
  String get detailStores => 'Магазины';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Около $price $currency за $size';
  }

  @override
  String get detailRegularOnly =>
      'Обычные цены за последние 180 дней. Акционные цены и цены по карте не учитываются.';

  @override
  String detailSince(String change, String month) {
    return '$change с: $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Просмотрено ваших последних сохранённых цен: $count.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Цена за единицу на ценнике: $price';
  }

  @override
  String get storeWhichOne => 'В каком вы магазине?';

  @override
  String get storeNoneOfThese => 'Ни в одном из них';

  @override
  String get offlineBanner =>
      'Нет связи. Сканы сохраняются и отправляются позже.';

  @override
  String offlineWaiting(int count) {
    return 'Ожидают отправки: $count';
  }

  @override
  String get meDebugging => 'Отладка';

  @override
  String get meDebuggingDetail =>
      'Дополнительные инструменты для разбора проблем с приложением.';

  @override
  String get fixSavePhoto => 'Сохранить фото на телефон';

  @override
  String get fixPhotoSaved => 'Фото сохранено в Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Не удалось сохранить фото.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency за $size';
  }

  @override
  String get messagesTitle => 'Сообщения';

  @override
  String get messagesIntro =>
      'Напишите нам о проблеме или идее. Наши ответы появятся здесь. Приложение проверяет ответы при запуске и раз в час, пока оно открыто.';

  @override
  String get messagesEmpty => 'Сообщений пока нет.';

  @override
  String get messagesHint => 'Ваше сообщение';

  @override
  String get messagesSend => 'Отправить';

  @override
  String get messagesYou => 'Вы';

  @override
  String get messagesNew => 'Новое';

  @override
  String get messagesLimited =>
      'Сегодня вы отправили много сообщений. Дождитесь ответа.';

  @override
  String get messagesSendFailed =>
      'Сообщение не отправлено. Проверьте подключение и повторите попытку.';

  @override
  String get privacyMessagesHeading => 'Сообщения нам';

  @override
  String get privacyMessagesBody =>
      'Если вы пишете нам с экрана «Профиль», мы храним ваше сообщение и наш ответ вместе с вашим случайным ID, чтобы мы могли вам ответить. Не указывайте в сообщении своё имя, контактные данные и ничего личного. Читать их можем только мы; другим людям они не показываются. Мы храним их, пока вы не удалите свои данные.';
}
