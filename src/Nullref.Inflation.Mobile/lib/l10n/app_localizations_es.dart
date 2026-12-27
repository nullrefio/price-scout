// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDiscard => 'Descartar';

  @override
  String get commonKeep => 'Conservar';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonTryAgain => 'Reintentar';

  @override
  String get commonVerify => 'Verificar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonChange => 'Cambiar';

  @override
  String get commonGotIt => 'Entendido';

  @override
  String get commonTakePhoto => 'Escanear precio';

  @override
  String get fixNoTagNumber =>
      'No se ha leído ningún número de código de barras en la etiqueta.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'El número $code de la etiqueta no es un código de barras completo, así que no se usa.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'El número $code de la etiqueta es propio de la tienda, no el código del producto.';
  }

  @override
  String get fixCouldNotDiscard => 'No se ha podido descartar.';

  @override
  String get fixCouldNotRead => 'No se pudo cargar este precio.';

  @override
  String get fixScanTitle => 'Escanea el código del producto';

  @override
  String fixUseShelfCode(String code) {
    return 'Igual que en la etiqueta: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Los códigos de la etiqueta y del producto son distintos. ¿Cuál es el correcto?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Etiqueta: $tag\nProducto: $product';
  }

  @override
  String get fixUseTagCode => 'Usar el de la etiqueta';

  @override
  String get fixUseProductCode => 'Usar el del producto';

  @override
  String get fixDecodedFromPhoto => 'Leído de la foto';

  @override
  String get fixReadFromDigits => 'Leído de los números impresos';

  @override
  String get fixFromTag => 'De la etiqueta';

  @override
  String get fixCopiedFromShelf => 'Copiado de la etiqueta';

  @override
  String get fixScannedFromProduct => 'Escaneado del producto';

  @override
  String get fixScanToVerify =>
      'Escanea el código de barras del producto para verificar este precio.';

  @override
  String get fixAlreadySent => 'Este precio ya se ha enviado.';

  @override
  String get fixCouldNotSave => 'No se ha podido guardar.';

  @override
  String get fixTitleVerify => 'Verificar precio';

  @override
  String get fixTitleEditBarcodes => 'Editar códigos';

  @override
  String fixNextOf(int total, int position) {
    return 'Siguiente: $position de $total';
  }

  @override
  String get fixSaveChanges => 'Guardar';

  @override
  String get fixPhotoLabel => 'Foto de la etiqueta';

  @override
  String get fixPhotoError => 'No se puede mostrar la foto.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count campos por revisar',
      one: '$count campo por revisar',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Este precio ya no se puede cambiar.';

  @override
  String fixPhotoTaken(String time) {
    return 'Foto hecha $time';
  }

  @override
  String get fixShelfCodeLabel => 'Código de la etiqueta';

  @override
  String get fixProductBarcodeLabel => 'Código del producto';

  @override
  String get fixBarcodesMatch => 'Los códigos de etiqueta y envase coinciden';

  @override
  String get fixNoProductCode =>
      'No se ha leído el código del producto. Escanea el que está en el producto.';

  @override
  String get fixScanProductButton => 'Escanear producto';

  @override
  String get fixCardLabelPhoto => 'Foto de etiqueta';

  @override
  String get chipWaiting => 'Pendiente de envío';

  @override
  String get chipUploading => 'Enviando';

  @override
  String get chipUploadRefused => 'Envío rechazado';

  @override
  String get modelStatusUnknown => 'Desconocido';

  @override
  String get modelStatusPending => 'Procesando';

  @override
  String get modelStatusAccepted => 'Aceptado';

  @override
  String get modelStatusNeedsReview => 'Faltan datos';

  @override
  String get modelStatusRejected => 'Rechazado';

  @override
  String get modelStatusAwaitingVerification => 'Por verificar';

  @override
  String get modelPriceTypeUnknown => 'Desconocido';

  @override
  String get modelPriceTypeRegular => 'Normal';

  @override
  String get modelPriceTypePromotion => 'Oferta';

  @override
  String get modelPriceTypeLoyalty => 'Tarjeta de fidelidad';

  @override
  String tagSale(String now, String regular) {
    return 'Oferta: $now (precio normal $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Fecha en la etiqueta: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Promoción: $count por $total ($each la unidad). El precio de una sola unidad puede ser mayor.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Precio válido hasta el $date.';
  }

  @override
  String tagSays(String badge) {
    return 'La etiqueta dice: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Quizá este código: $code';
  }

  @override
  String get tagUseThisCode => 'Usar este código';

  @override
  String get tagDiffers =>
      'Este código de barras no coincide con el número de la etiqueta.';

  @override
  String tagProbably(String name) {
    return 'Probablemente: $name';
  }

  @override
  String get tagUseThis => 'Usar este';

  @override
  String get entryMarkConfident => 'Leído de la foto';

  @override
  String get entryMarkCheck => 'Revisar';

  @override
  String get entryMarkNotRead => 'No leído';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Revisar. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'No leído. $note';
  }

  @override
  String get entryAddDeposit => 'Añadir depósito';

  @override
  String get entryDeposit => 'Depósito';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'En caja: $total $currency';
  }

  @override
  String get entryPrice => 'Precio';

  @override
  String get entryCurrency => 'Moneda';

  @override
  String get entryUnitPrice => 'Precio por unidad de la etiqueta (opcional)';

  @override
  String get entryProductName => 'Nombre del producto';

  @override
  String get entryRequired => 'Obligatorio';

  @override
  String get entryEnglishName => 'Nombre en inglés';

  @override
  String get entryEnglishNameOptional => 'Nombre en inglés (opcional)';

  @override
  String get entryBrand => 'Marca (opcional)';

  @override
  String get entrySize => 'Tamaño';

  @override
  String get entryUnit => 'Unidad';

  @override
  String get entryBadBarcode =>
      'Código de barras no válido. Revisa los números o borra el campo.';

  @override
  String get entryShopCode =>
      'Es un código interno de la tienda, no un código de barras de producto. Escanea el que está en el producto.';

  @override
  String get entryUnknownCurrency => 'Código desconocido';

  @override
  String get entryEnterPrice => 'Introduce el precio';

  @override
  String entryNoDecimals(String currency) {
    return '$currency no tiene decimales. Escribe solo números.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Escribe un precio con $decimals decimales como máximo',
      one: 'Escribe un precio con $decimals decimal como máximo',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted =>
      'Escribe el depósito tal como está impreso';

  @override
  String get entryEnterSize => 'Introduce el tamaño';

  @override
  String get entryDigitsOnly =>
      'Escribe solo números, sin separadores de miles';

  @override
  String get entryPickUnit => 'Elige una unidad';

  @override
  String get entryUnitPriceAsPrinted =>
      'Escribe el precio por unidad tal como está impreso';

  @override
  String get camStepStore => 'Elige tu tienda';

  @override
  String get camStepPhotograph => 'Escanea las etiquetas';

  @override
  String get camStepCheck => 'Revisa los precios';

  @override
  String get camChooseFromGallery => 'Elegir de la galería';

  @override
  String get camCheckLink => 'Revisar →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin poder enviarse',
      one: '$count sin poder enviarse',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'No se ha podido abrir la galería.';

  @override
  String get camNotAPicture => 'No se ha podido leer ese archivo como imagen.';

  @override
  String get camCameraUnavailable =>
      'No se ha podido usar la cámara. Comprueba su permiso en los ajustes.';

  @override
  String get camPhotoFailed => 'No se ha podido hacer la foto.';

  @override
  String get camSaveFailed =>
      'No se ha podido guardar en este teléfono. Comprueba el espacio libre.';

  @override
  String get camAlreadySent => 'Esa ya se ha enviado.';

  @override
  String get camHintPoint =>
      'Apunta a las etiquetas de precio y toca «Escanear precio».';

  @override
  String get camHintShelf =>
      'Una etiqueta o un estante entero: funciona de las dos formas.';

  @override
  String get camHintDone =>
      'Toca «Listo» cuando termines y luego revisa los precios.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galería';

  @override
  String get camUndoLast => 'Deshacer';

  @override
  String get checkTitle => 'Revisar precios';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count precios por revisar',
      one: '$count precio por revisar',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count todavía enviándose.',
      one: '$count todavía enviándose.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'No se ha podido verificar, desliza hacia abajo e inténtalo de nuevo:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'No se ha podido verificar:\n$names';
  }

  @override
  String get checkNoPrice => 'Sin precio';

  @override
  String get checkNeedsBarcode => 'Falta el código del producto';

  @override
  String get checkBarcodesDiffer => 'Códigos distintos';

  @override
  String get checkNeedsLook => 'Hay que revisarlo';

  @override
  String checkProcessingHeading(int count) {
    return 'Aún no listas ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Foto tomada a las $time';
  }

  @override
  String get checkPhotoSending =>
      'Enviando. Podrás revisar el precio más tarde.';

  @override
  String get checkPhotoProcessing =>
      'Procesando. Podrás revisar el precio más tarde.';

  @override
  String get checkNothing =>
      'Aún no hay nada que revisar. Las fotos se leen después de enviarse; desliza hacia abajo para actualizar.';

  @override
  String checkNeedHeading(int count) {
    return 'Por revisar ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Discrepancia de precio ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'No coincide con el precio por unidad de la etiqueta';

  @override
  String get checkDismissAll => 'Descartar todo';

  @override
  String checkDismissTitle(int count) {
    return '¿Descartar todo ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Nada de esto se ha registrado. Descartar elimina estos precios y sus fotos para siempre.';

  @override
  String checkDismissFailed(String names) {
    return 'No se pudo descartar:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Listos ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Ver $count';
  }

  @override
  String get checkAcceptAll => 'Aceptar todos';

  @override
  String checkAcceptAllCount(int count) {
    return 'Aceptar todos ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Antes hay que revisar cada uno: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Aceptados: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count por revisar',
      one: '$count por revisar',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count con error',
      one: '$count con error',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Aceptar $count precios?',
      one: '¿Aceptar $count precio?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count se quedan en la lista: $why.',
      one: '$count se queda en la lista: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Aceptar $count';
  }

  @override
  String get checkDiscardTitle => '¿Descartar este precio?';

  @override
  String get checkDiscardMessage =>
      'No se ha registrado. Si lo descartas, se elimina para siempre junto con su foto.';

  @override
  String get checkFlagNotReady => 'no está listo';

  @override
  String get checkFlagProductBarcode => 'falta el código del producto';

  @override
  String get checkFlagBarcodesDiffer => 'códigos distintos';

  @override
  String get checkFlagNoPrice => 'sin precio';

  @override
  String get checkFlagNoCurrency => 'sin moneda';

  @override
  String get checkFlagNoName => 'sin nombre';

  @override
  String get checkFlagNoSize => 'sin tamaño';

  @override
  String get checkFlagPrice => 'precio por revisar';

  @override
  String get checkFlagCurrency => 'moneda por revisar';

  @override
  String get checkFlagDeposit => 'depósito por revisar';

  @override
  String get checkFlagSize => 'tamaño por revisar';

  @override
  String get checkFlagUnit => 'unidad por revisar';

  @override
  String get checkFlagName => 'nombre por revisar';

  @override
  String get checkFlagSaleDate => 'fecha de la oferta por revisar';

  @override
  String get checkFlagReview => 'revísalo';

  @override
  String get historyTitle => 'Historial';

  @override
  String get historyFilterToCheck => 'Por revisar';

  @override
  String get historyFilterInProgress => 'En curso';

  @override
  String get historyFilterProblems => 'Problemas';

  @override
  String get historyFilterAll => 'Todos';

  @override
  String get historyReadFailed => 'No se han podido leer tus precios.';

  @override
  String get historyDiscardMessage =>
      'Aún no se ha enviado. Al descartarlo se borran para siempre de este teléfono el precio y su foto.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se han podido leer $count precios guardados en este teléfono.',
      one: 'No se ha podido leer $count precio guardado en este teléfono.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Por revisar ($count)';
  }

  @override
  String get historyYourPrices => 'Tus precios';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas',
      one: '$count problema',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en curso',
      one: '$count en curso',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Aún no hay nada aquí.';

  @override
  String get historyLoadMore => 'Cargar más';

  @override
  String get historyFilterTooltip => 'Filtrar por estado';

  @override
  String get historyLabelPhoto => 'Foto de etiqueta';

  @override
  String get historyRetryNow => 'Reintentar ya';

  @override
  String get netBadSignIn =>
      'No se pudo iniciar sesión. Inténtalo en un minuto.';

  @override
  String get netUnexpectedReply => 'Algo ha fallado. Inténtalo en un minuto.';

  @override
  String get netTimeout => 'Ha tardado demasiado. Inténtalo de nuevo.';

  @override
  String get netUnreachable =>
      'No se pudo conectar. Comprueba la cobertura e inténtalo de nuevo.';

  @override
  String get netRequestFailed => 'Algo ha fallado. Inténtalo en un minuto.';

  @override
  String get netServerProblem => 'Algo ha fallado. Inténtalo en un minuto.';

  @override
  String get netPhotoMissing => 'Falta la foto de este precio.';

  @override
  String get netUploadFailed => 'El envío ha fallado.';

  @override
  String get netCatalogFailed =>
      'No se ha podido actualizar la lista de productos.';

  @override
  String get netLocationOff => 'La ubicación está desactivada.';

  @override
  String get netLocationNeeded =>
      'Se necesita permiso de ubicación para encontrar la tienda en la que estás.';

  @override
  String get netLocationBlocked =>
      'El permiso de ubicación está bloqueado. Actívalo en los ajustes de la aplicación.';

  @override
  String get netLocationApproximate =>
      'Solo está permitida la ubicación aproximada. Activa la ubicación precisa en los ajustes de la aplicación.';

  @override
  String get netLocationNoFix =>
      'No se ha podido obtener tu posición. Acércate a una ventana e inténtalo de nuevo.';

  @override
  String get listUnnamedItem => 'Artículo sin nombre';

  @override
  String get listLoading => 'Cargando';

  @override
  String get listRetry => 'Reintentar';

  @override
  String get listNavAdd => 'Escanear';

  @override
  String get listNavProducts => 'Productos';

  @override
  String get listNavMe => 'Perfil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Cómo funciona';

  @override
  String get infoStepsHeading => 'Escanear precios paso a paso';

  @override
  String infoStep1(String scanTab) {
    return 'Abre la pestaña «$scanTab» y elige la tienda en la que estás. Elige siempre la tienda, para que los precios se guarden en el lugar correcto.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Toca «$scanTags» y fotografía las etiquetas de precio. Haz todas las fotos que quieras y luego toca «$done».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Revisa los precios. Toca «$verify» para ver un precio, o «$acceptAll» cuando todos los precios se lean con claridad.';
  }

  @override
  String get infoTagHeading => 'Una etiqueta de precio';

  @override
  String get infoTagBody =>
      'Llena el encuadre con la etiqueta para que el precio y el código de barras salgan nítidos. Las tiendas que aparecen con el símbolo de código de barras en la lista imprimen el código de barras (UPC) del producto en la etiqueta de precio. En ellas, la etiqueta sola tiene todo lo necesario y no hace falta incluir el producto. En las demás tiendas, incluye el producto para que se vea su código.';

  @override
  String get infoShelfHeading => 'Varias etiquetas de precio';

  @override
  String get infoShelfBody =>
      'Fotografía un estante entero de una vez. Cada etiqueta se convierte en un precio propio. Aléjate hasta que quepan todas las etiquetas y sostén el teléfono firme.';

  @override
  String get infoBarcodeHeading => 'Escanear un código de barras';

  @override
  String get infoBarcodeBody =>
      'Solo hace falta en tiendas sin el símbolo de código de barras, donde la etiqueta no trae el código del producto. Escanea el del envase y mantenlo dentro del marco.';

  @override
  String get infoTipsHeading => 'Conviene saber';

  @override
  String get infoTip1 =>
      'Las fotos se guardan en tu teléfono y se envían cuando hay conexión.';

  @override
  String get infoTip2 =>
      'Los precios poco claros se dejan para que los revises.';

  @override
  String get utilUnderMinute => 'menos de 1 min';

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
  String get privacyTitle => 'Privacidad y condiciones';

  @override
  String get privacyWhoHeading => 'Quién eres';

  @override
  String get privacyWhoBody =>
      'No te pedimos tu nombre, correo electrónico ni número de teléfono, y no hay ninguna cuenta en la que iniciar sesión. La aplicación asigna a cada instalación un ID aleatorio para que el servidor sepa qué escaneos vienen de la misma aplicación. Al reinstalarla se crea uno nuevo.';

  @override
  String get privacyKeepHeading => 'Qué guardamos';

  @override
  String get privacyKeepBody =>
      'De cada escaneo: los códigos de barras, el precio y los datos del producto, la tienda, la hora y tu ID aleatorio. A partir de ellos, el servidor también agrupa tus escaneos en sesiones, por lo que sabe en qué tiendas escaneó ese ID y cuándo. Los registros técnicos anotan el ID en cada solicitud. Cuando un teléfono se registra por primera vez, el servidor también guarda su dirección de internet, para detectar registros masivos. La dirección se borra a los 30 días, o de inmediato cuando borras tus datos.';

  @override
  String get privacyNoAdsHeading => 'Sin anuncios ni seguimiento';

  @override
  String get privacyNoAdsBody =>
      'No hay publicidad y no añadimos analíticas ni seguimiento propios. La aplicación nunca lee tu ubicación en segundo plano y deja de enviar escaneos mientras no está a la vista.';

  @override
  String get privacyLocationHeading => 'Ubicación';

  @override
  String get privacyLocationBody =>
      'La ubicación solo se lee mientras usas la aplicación: cuando abres la pantalla «Escanear precios», empiezas un escaneo, o eliges o añades una tienda. Se usa para encontrar la tienda en la que estás. El servidor recibe tu posición para mostrar las tiendas cercanas y, cuando añades una tienda, se guarda como la ubicación de esa tienda. Los escaneos se guardan con la tienda, no con tu posición. El teléfono recuerda las tiendas cercanas, el lugar desde donde las buscaste y la última tienda que elegiste, con tu posición en ese momento.';

  @override
  String get privacyPhotosHeading => 'Fotos';

  @override
  String get privacyPhotosBody =>
      'Solo se envía una foto cuando el producto aún no se conoce o no has confirmado un precio. El servidor le quita los datos ocultos, como dónde y cuándo se tomó, y la borra una vez tratada la etiqueta. Una limpieza cada hora borra toda foto de más de una hora. Una foto pendiente de envío permanece en tu teléfono hasta que se envía o la descartas. Para que puedas comprobar un precio, el teléfono guarda además una copia hasta que el precio se verifica, se descarta o se registra, y como máximo 7 días. Para leer los datos de la etiqueta, el servidor puede enviar la foto a un servicio de IA externo, que tiene sus propias normas de conservación. Fotografía etiquetas y productos, no personas.';

  @override
  String get privacyCompaniesHeading => 'Otras empresas';

  @override
  String get privacyCompaniesBody =>
      'Los códigos de barras y el texto se leen en tu teléfono con ML Kit de Google. Google recoge de él datos de diagnóstico y de uso, como el modelo de tu teléfono y su rendimiento, y puede enviarlos cuando la aplicación está cerrada. Cuando añades una tienda se usa la búsqueda de direcciones de tu propio teléfono, gestionada por su fabricante o por Google. En un Walmart de EE. UU., tu teléfono puede abrir la página de un artículo en walmart.com para encontrar su código de barras. Walmart ve entonces la dirección de internet de tu teléfono, como cuando navegas por su sitio.';

  @override
  String get privacyDeletingHeading => 'Eliminación de tus datos';

  @override
  String get privacyDeletingBody =>
      '«Eliminar mis datos», en la pantalla de perfil, borra tus escaneos, sesiones e ID aleatorio del servidor y de este teléfono. Las tiendas y los nombres de productos que añadiste se quedan, sin nada que indique quién los añadió.';

  @override
  String get privacyContactHeading => 'Contacto';

  @override
  String get privacyContactBody =>
      'Preguntas sobre este texto o sobre los datos guardados en el servidor: cdavis@nullref.io. No podemos buscar tus escaneos por tu nombre, porque el servidor no conoce tu nombre. Usa «Eliminar mis datos» para borrarlos.';

  @override
  String get privacyTermsHeading => 'Condiciones de uso';

  @override
  String get privacyTermsBody =>
      'Los precios que envías pueden mostrarse a otras personas y usarse en estadísticas de precios, sin tu ID. Envía solo lo que hayas visto tú y respeta las normas de la tienda en la que estés. Podemos rechazar entradas o bloquear una aplicación que envíe datos falsos o abusivos. Los precios proceden de compradores y pueden ser erróneos o estar desactualizados, así que no te fíes de ellos.';

  @override
  String get privacyStoreDataHeading => 'Datos de tiendas';

  @override
  String get privacyStoreDataBody =>
      'Los nombres y ubicaciones de las tiendas incluyen datos de OpenStreetMap, © colaboradores de OpenStreetMap, y de Overture Maps.';

  @override
  String get meDeleteTitle => '¿Eliminar tus datos?';

  @override
  String get meDeleteMessage =>
      'Tus escaneos, sesiones, niveles e ID se eliminan del servidor, y los escaneos pendientes en este teléfono se descartan. Esto no se puede deshacer.';

  @override
  String get meDeleteConfirm => 'Eliminar';

  @override
  String get meDeleted => 'Tus datos se han eliminado.';

  @override
  String get meChangeIdTitle => '¿Cambiar el ID del dispositivo?';

  @override
  String get meChangeIdMessage =>
      'Es lo mismo que crear una cuenta nueva. Recibes un ID nuevo, y tus escaneos, sesiones y niveles se quedan con el ID anterior, que no podrás recuperar. Puedes hacerlo una vez al día.';

  @override
  String get meChangeIdConfirm => 'Cambiar ID';

  @override
  String get meIdChanged => 'Ahora tienes un ID de dispositivo nuevo.';

  @override
  String get meIdChangeLimited =>
      'Solo puedes cambiar el ID una vez al día. Inténtalo más tarde.';

  @override
  String meNothingDeleted(String reason) {
    return 'No se ha eliminado nada. $reason';
  }

  @override
  String get meAppBuild => 'Versión de la aplicación';

  @override
  String get meAppBuildCopied => 'Versión de la aplicación copiada.';

  @override
  String get meServerBuild => 'Versión del servidor';

  @override
  String get meServerBuildUnknown => 'desconocida';

  @override
  String get meServerBuildCopied => 'Versión del servidor copiada.';

  @override
  String get meScansSent => 'Escaneos enviados';

  @override
  String get meToCheck => 'Por revisar';

  @override
  String get meAccepted => 'Aceptados';

  @override
  String get meBeingProcessed => 'En proceso';

  @override
  String get meDeleteData => 'Eliminar mis datos';

  @override
  String get meHistory => 'Historial';

  @override
  String get meAllowUploads => 'Permitir subir fotos';

  @override
  String get meAllowUploadsDetail =>
      'Desactivado: solo se pueden enviar fotos hechas con la cámara. Activado: también puedes elegir fotos de tu galería.';

  @override
  String get meAdvanced => 'Avanzado';

  @override
  String get meSentCaptures => 'Envíos';

  @override
  String get meDetails => 'Detalles';

  @override
  String get meAnonymous => 'Colaborador anónimo';

  @override
  String get meNoName => 'No se guarda ningún nombre ni correo.';

  @override
  String get meSignedUp => 'Alta';

  @override
  String get meDifferentProducts => 'Productos distintos';

  @override
  String get meDifferentStores => 'Tiendas distintas';

  @override
  String get meScansPerSession => 'Escaneos por sesión';

  @override
  String get meTimeScanning => 'Tiempo escaneando';

  @override
  String get meWaiting => 'Pendientes en este teléfono';

  @override
  String get meDeviceId => 'ID del dispositivo';

  @override
  String get sessionTitle => 'Sesiones de escaneo';

  @override
  String get lookTitle => 'Apariencia';

  @override
  String get lookTheme => 'Tema';

  @override
  String get lookLight => 'Claro';

  @override
  String get lookDark => 'Oscuro';

  @override
  String get lookPhone => 'Teléfono';

  @override
  String get lookPhoneNote =>
      '«Teléfono» sigue el ajuste claro u oscuro del teléfono.';

  @override
  String get storeSentLater => 'La tienda se enviará con tu primer precio.';

  @override
  String get storeRequired => 'Obligatorio';

  @override
  String get storeAddTitle => 'Añadir una tienda';

  @override
  String get storeReadingAddress => 'Leyendo la dirección';

  @override
  String get storeName => 'Nombre de la tienda';

  @override
  String get storeChain => 'Cadena (opcional)';

  @override
  String get storeCity => 'Ciudad o pueblo';

  @override
  String get storeState => 'Provincia o estado (opcional)';

  @override
  String get storeRegion => 'Región (opcional)';

  @override
  String get storeCountry => 'Código de país';

  @override
  String get storeCountryHelp => 'Dos letras, como EE o US';

  @override
  String get storeCountryError => 'Dos letras';

  @override
  String get storeAddButton => 'Añadir tienda';

  @override
  String get storePositionFailed => 'No se ha podido obtener tu posición.';

  @override
  String get storeLoadFailed => 'No se han podido cargar las tiendas.';

  @override
  String storeSeenBefore(String city) {
    return '$city · ya vista aquí';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · añadida en este teléfono';
  }

  @override
  String get storeWithin => 'En un radio de';

  @override
  String get storeOpenSettings => 'Abrir ajustes';

  @override
  String get storeFinding => 'Buscando tiendas cercanas';

  @override
  String storeNoNameMatch(String distance) {
    return 'No hay ninguna tienda con ese nombre en $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'No se conoce ninguna tienda en $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'Ninguna tienda de tus visitas anteriores está cerca de aquí.';

  @override
  String get productReadFailed => 'No se han podido leer los productos.';

  @override
  String get productScan => 'Escanear un producto';

  @override
  String get productUnknown =>
      'Nadie ha registrado aún este producto. Escanea su etiqueta en «Escanear» para poner el primer precio.';

  @override
  String get productLookupFailed =>
      'No se ha podido buscar el producto. Comprueba la cobertura.';

  @override
  String get productLookingUp => 'Buscando...';

  @override
  String get productTitle => 'Productos';

  @override
  String get productTrends => 'Tendencias';

  @override
  String get productSearch => 'Nombre del producto o UPC';

  @override
  String get productNoneFound => 'No se han encontrado productos.';

  @override
  String get productLoadMore => 'Cargar más';

  @override
  String get productListUpdating =>
      'Actualizando la lista de productos en este teléfono...';

  @override
  String get productListMissing =>
      'La lista de productos aún no está en este teléfono.';

  @override
  String get productListProgress => 'Actualizando la lista de productos';

  @override
  String productListFailed(String error) {
    return 'No se ha podido actualizar la lista de productos. $error';
  }

  @override
  String get trendReadPricesFailed => 'No se han podido leer los precios.';

  @override
  String get trendReadFailed => 'No se ha podido leer la evolución de precios.';

  @override
  String get trendTitle => 'Precios';

  @override
  String get trendNoPrices =>
      'Aún no hay precios de este producto. Escanea su etiqueta en «Escanear» para poner el primero.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · precio habitual';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency por $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Entre $low y $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count precios',
      one: '$count precio',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores tiendas',
      one: '$stores tienda',
    );
    return '$_temp0 de $_temp1, el último: $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo hay $count precios por ahora, así que tómalo con cautela.',
      one: 'Solo hay un precio por ahora, así que puede no ser representativo.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Estos precios tienen $days días.',
      one: 'Estos precios tienen $days día.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count precios',
      one: '$count precio',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Por región (precio por $unit)';
  }

  @override
  String get trendWholeCountry => 'Todo el país';

  @override
  String get trendNoPricesHere => 'Aún no hay precios aquí.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Para ver una tendencia hacen falta precios de dos meses distintos. Por ahora solo hay de $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Precio mediano por $unit cada mes, de $first a $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count precios',
      one: '$count precio',
    );
    return '$_temp0 · envase $size $unit';
  }

  @override
  String get trendPackSmaller => 'El envase se ha reducido.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: evolución del precio por $unit';
  }

  @override
  String get trendMineFailed => 'No se han podido leer tus precios.';

  @override
  String get trendNothingToCompare =>
      'Aún no hay nada que comparar. Un producto aparece aquí cuando tiene precios de dos meses distintos.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cambio mediano en el precio por unidad de los $count productos que has escaneado',
      one:
          'Cambio en el precio por unidad del $count producto que has escaneado',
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
    return 'De $first a $latest $currency por $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return 'De $first a $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count escaneos',
      one: '$count escaneo',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count escaneos que siguen en este teléfono aún no se han contado.',
      one: '$count escaneo que sigue en este teléfono aún no se ha contado.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Aún no hay sesiones de escaneo.';

  @override
  String get sessionLoadMore => 'Cargar más';

  @override
  String get sentFilterTooltip => 'Filtrar por estado';

  @override
  String get sentFilterAll => 'Todos';

  @override
  String get sentLegend => 'Leyenda';

  @override
  String get sentNothing => 'Aún no se ha enviado nada.';

  @override
  String get sentLoadMore => 'Cargar más';

  @override
  String get scanTitle => 'Escanea el código de barras';

  @override
  String get scanBadRead =>
      'El código de barras no se ha leído bien. Sigue intentándolo.';

  @override
  String get scanShopCode =>
      'Ese es un código interno de la tienda, no el código de barras del producto.';

  @override
  String get scanHold => 'Mantén el código de barras dentro del recuadro.';

  @override
  String get scanSkip => 'Omitir';

  @override
  String get scanNoCamera =>
      'La cámara no está disponible. Permite el acceso en los ajustes de la aplicación.';

  @override
  String get scanTorch => 'Linterna';

  @override
  String get awardNoLevel => 'Aún sin nivel';

  @override
  String get awardProgressLabel => 'Progreso hacia el siguiente nivel';

  @override
  String get awardTop => 'Has llegado al nivel más alto.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target escaneos',
      one: '$target escaneo',
    );
    return '$scans de $_temp0. Faltan $remaining para el nivel «$level».';
  }

  @override
  String get awardEarned => 'Conseguido';

  @override
  String get awardNotEarned => 'Aún sin conseguir';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count escaneos',
      one: '$count escaneo',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Mira escaparates';

  @override
  String get awardBargainHunter => 'Cazador de ofertas';

  @override
  String get awardPriceSleuth => 'Detective de precios';

  @override
  String get awardMarketWatcher => 'Vigía del mercado';

  @override
  String get awardInflationOracle => 'Oráculo de la inflación';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count semanas',
      one: 'Racha de $count semana',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Progreso hacia el objetivo semanal';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Objetivo semanal cumplido: $count escaneos.',
      one: 'Objetivo semanal cumplido: $count escaneo.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal escaneos',
      one: '$goal escaneo',
    );
    return '$done de $_temp0 esta semana.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Compilación de depuración: servidor $server';
  }

  @override
  String get meServerLocal => 'Local';

  @override
  String get meServerProduction => 'Producción';

  @override
  String get meServerAddressInvalid =>
      'La dirección del servidor de esta compilación no es válida.';

  @override
  String get meServerAddressInsecure =>
      'Esta compilación necesita una dirección de servidor segura (https).';

  @override
  String get serverPhotoPurged =>
      'La foto se eliminó antes de poder leerla. Introduce los datos y envíalo de nuevo.';

  @override
  String get serverGaveUp =>
      'No se pudo leer este precio. Corrígelo y vuelve a enviarlo.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'El código de la etiqueta es de otro producto.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'En esta cadena, el código de la etiqueta ya es de otro producto.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'En esta tienda, el código de la etiqueta ya es de otro producto.';

  @override
  String get serverNoBarcode =>
      'No se ha escaneado ni leído en la foto ningún código de barras.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'El código de la etiqueta ($tag) y el del producto ($product) son distintos. ¿Cuál es el correcto?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code no es un código de barras válido.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code no es un código de producto. Escanea el del producto.';
  }

  @override
  String get serverNoPrice =>
      'No se ha introducido ni leído en la etiqueta ningún precio.';

  @override
  String get serverPriceNotPositive => 'El precio debe ser mayor que 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'El precio escrito $typed no coincide con el de la etiqueta, $label.';
  }

  @override
  String get serverNoCurrency =>
      'No se ha introducido ni leído en la etiqueta ninguna moneda.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency no es un código de moneda conocido.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'La moneda es $currency, pero los precios de esta tienda están en $local.';
  }

  @override
  String get serverNeedsName => 'Un producto nuevo necesita un nombre.';

  @override
  String get serverNeedsSize => 'Un producto nuevo necesita un tamaño.';

  @override
  String get serverSizeNotPositive => 'El tamaño debe ser mayor que 0.';

  @override
  String get serverNeedsUnit => 'Un producto nuevo necesita una unidad.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'por kilo',
      'litre': 'por litro',
      'piece': 'por pieza',
      'other': 'por unidad',
    });
    return 'Esto se aleja mucho del precio habitual, de unos $median $currency $_temp0. Revísalo y, si es correcto, envíalo de nuevo.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'por kilo',
      'litre': 'por litro',
      'piece': 'por pieza',
      'other': 'por unidad',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'por kilo',
      'litre': 'por litro',
      'piece': 'por pieza',
      'other': 'por unidad',
    });
    return 'El precio por unidad de la etiqueta es $_temp0, pero el tamaño se mide $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'por kilo',
      'litre': 'por litro',
      'piece': 'por pieza',
      'other': 'por unidad',
    });
    return 'El precio dividido entre el tamaño da $actual $_temp0, pero la etiqueta dice $printed.';
  }

  @override
  String get meLanguage => 'Idioma';

  @override
  String get camWhere => '¿Dónde estás?';

  @override
  String get camStripStore => 'Tienda';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Revisar';

  @override
  String get meAutoVerify => 'Verificar automáticamente';

  @override
  String get meAutoVerifyDetail =>
      'Desactivado: revisas cada precio antes de guardarlo. Activado: los precios leídos con claridad se guardan sin preguntar; lo dudoso sigue esperándote.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count precios guardados',
      one: '$count precio guardado',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Actualización necesaria';

  @override
  String get updateBody =>
      'Esta versión de la aplicación es demasiado antigua para los precios más recientes. Actualízala.';

  @override
  String get updateButton => 'Actualizar';

  @override
  String get updateCheckAgain => 'Comprobar de nuevo';

  @override
  String get updateOffer => 'Hay una versión más reciente de la aplicación.';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get meSimulateOldApp => 'Mostrar la pantalla de actualización';

  @override
  String get trendsFailed => 'No se pudieron cargar las tendencias.';

  @override
  String get trendsIndexTitle => '¿Cuánto han subido los precios?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Meses comparados: $months';
  }

  @override
  String get trendsYear => '12 meses';

  @override
  String get trendsEverything => 'Todo';

  @override
  String get trendsAllProducts => 'Todos los productos';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'El primer mes es 100. Toque la línea para ver un mes.';

  @override
  String get trendsMoversTitle => 'Mayores cambios en un año';

  @override
  String get trendsRose => 'Los que más suben';

  @override
  String get trendsFell => 'Los que más bajan';

  @override
  String get trendsNoFallers => 'Ningún precio ha bajado.';

  @override
  String get trendsShrinkTitle => 'Envases más pequeños';

  @override
  String trendsShrinkCount(int count) {
    return 'Productos que encogieron este año: $count';
  }

  @override
  String get trendsShrinkNone => 'No se han encontrado envases más pequeños.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Precio en estante $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change por $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Tiendas: $count';
  }

  @override
  String get trendsShowAll => 'Ver todo';

  @override
  String get trendsChainsTitle => '¿Qué cadenas cuestan menos?';

  @override
  String get trendsChainsHint =>
      'Frente al precio habitual de los mismos productos, últimos 6 meses.';

  @override
  String trendsCheaper(String size) {
    return '$size más barato';
  }

  @override
  String trendsDearer(String size) {
    return '$size más caro';
  }

  @override
  String get trendsTypical => 'Habitual';

  @override
  String get trendsSalesTitle => '¿Con qué frecuencia hay ofertas?';

  @override
  String get trendsNotEnough =>
      'Aún no hay suficientes precios para este gráfico. Añada más para ayudar.';

  @override
  String get trendsMine => 'Mis escaneos';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Precios: $prices · Productos: $products · Tiendas: $stores';
  }

  @override
  String get catDairy => 'Lácteos';

  @override
  String get catBakery => 'Panadería';

  @override
  String get catMeat => 'Carne y pescado';

  @override
  String get catPantry => 'Despensa';

  @override
  String get catFrozen => 'Congelados';

  @override
  String get catDrinks => 'Bebidas';

  @override
  String get catSnacks => 'Aperitivos';

  @override
  String get catHousehold => 'Hogar';

  @override
  String get catPersonal => 'Cuidado personal';

  @override
  String get catBaby => 'Bebé y mascotas';

  @override
  String get catOther => 'Otros';

  @override
  String get meDistanceUnits => 'Unidad de distancia';

  @override
  String get meKilometres => 'Kilómetros';

  @override
  String get meMiles => 'Millas';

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
    return 'Todo listo. $saved.';
  }

  @override
  String get checkBackToScan => 'Volver a escanear';

  @override
  String get goalTitle => 'Nuestro objetivo';

  @override
  String get goalOpenHeading =>
      'Un registro abierto de lo que las cosas cuestan de verdad';

  @override
  String get goalOpenBody =>
      'Price Scout existe para crear entre todos un registro de precios reales de estantería, recogidos por personas como tú, una etiqueta cada vez. Es independiente de cualquier gobierno o empresa.';

  @override
  String get goalIndependentBody =>
      'Las cifras oficiales de inflación proceden de gobiernos y grandes organizaciones, y pueden llegar tarde, estar promediadas o ser difíciles de comprobar. Creemos que todos deberían poder ver lo que hacen de verdad los precios.';

  @override
  String get goalHowHeading => 'Cómo funciona';

  @override
  String get goalHowBody =>
      'Cada precio que escaneas añade una pequeña pieza a una imagen común. Con el tiempo, esas piezas muestran cómo cambia el precio de un mismo producto, tienda tras tienda y mes tras mes.';

  @override
  String get goalAheadHeading => 'Hacia dónde vamos';

  @override
  String get goalAheadWorld => 'Recoger precios de todo el mundo.';

  @override
  String get goalAheadCompare =>
      'Comparar los productos de una misma empresa entre regiones y países.';

  @override
  String get goalAheadMonitor =>
      'Seguir la inflación y la reduflación a lo largo del tiempo, con herramientas que cualquiera pueda usar.';

  @override
  String get goalClosing =>
      'Queremos recoger los menos datos posibles sobre ti. En Privacidad puedes ver exactamente lo que guardamos.';

  @override
  String get storeTagBarcode =>
      'Las etiquetas de precio muestran el código de barras del producto';

  @override
  String get detailTitle => 'Detalles del producto';

  @override
  String get detailBrand => 'Marca';

  @override
  String get detailBarcode => 'Código de barras';

  @override
  String get detailShopCode => 'Código de la tienda';

  @override
  String get detailGrade => 'Categoría';

  @override
  String get detailLowest => 'Mínimo';

  @override
  String get detailHighest => 'Máximo';

  @override
  String get detailLatest => 'Último precio';

  @override
  String get detailStores => 'Tiendas';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Unos $price $currency por $size';
  }

  @override
  String get detailRegularOnly =>
      'Precios normales de los últimos 180 días. No se cuentan ofertas ni precios con tarjeta.';

  @override
  String detailSince(String change, String month) {
    return '$change desde $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Se han revisado tus últimos $count precios guardados.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Precio por unidad en la etiqueta: $price';
  }

  @override
  String get storeWhichOne => '¿En qué tienda está?';

  @override
  String get storeNoneOfThese => 'Ninguna de estas';

  @override
  String get offlineBanner =>
      'Sin conexión. Los escaneos se guardan y se envían más tarde.';

  @override
  String offlineWaiting(int count) {
    return 'Pendientes de envío: $count';
  }

  @override
  String get meDebugging => 'Depuración';

  @override
  String get meDebuggingDetail =>
      'Herramientas adicionales para investigar problemas de la aplicación.';

  @override
  String get fixSavePhoto => 'Guardar la foto en el teléfono';

  @override
  String get fixPhotoSaved => 'Foto guardada en Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'No se ha podido guardar la foto.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency por $size';
  }

  @override
  String get messagesTitle => 'Mensajes';

  @override
  String get messagesIntro =>
      'Escríbenos sobre un problema o una idea. Nuestras respuestas aparecen aquí. La app busca respuestas al iniciarse y una vez por hora mientras está abierta.';

  @override
  String get messagesEmpty => 'Aún no hay mensajes.';

  @override
  String get messagesHint => 'Tu mensaje';

  @override
  String get messagesSend => 'Enviar';

  @override
  String get messagesYou => 'Tú';

  @override
  String get messagesNew => 'Nuevo';

  @override
  String get messagesLimited =>
      'Has enviado muchos mensajes hoy. Espera una respuesta.';

  @override
  String get messagesSendFailed =>
      'No se envió el mensaje. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get privacyMessagesHeading => 'Mensajes para nosotros';

  @override
  String get privacyMessagesBody =>
      'Si nos escribes desde la pantalla Perfil, guardamos tu mensaje y nuestra respuesta junto con tu ID aleatorio, para poder responderte. No pongas en un mensaje tu nombre, datos de contacto ni nada privado. Solo nosotros podemos leerlos; nunca se muestran a otras personas. Los conservamos hasta que borres tus datos.';
}
