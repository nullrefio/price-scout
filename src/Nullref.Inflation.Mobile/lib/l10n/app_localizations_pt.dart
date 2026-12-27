// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDiscard => 'Descartar';

  @override
  String get commonKeep => 'Manter';

  @override
  String get commonDone => 'Concluir';

  @override
  String get commonTryAgain => 'Tentar de novo';

  @override
  String get commonVerify => 'Confirmar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonChange => 'Mudar';

  @override
  String get commonGotIt => 'Percebi';

  @override
  String get commonTakePhoto => 'Ler preço';

  @override
  String get fixNoTagNumber =>
      'Não foi lido nenhum número de código de barras na etiqueta.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'O número $code na etiqueta não é um código de barras completo, por isso não é usado.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'O número $code na etiqueta é da própria loja, não é o código do produto.';
  }

  @override
  String get fixCouldNotDiscard => 'Não foi possível descartar.';

  @override
  String get fixCouldNotRead => 'Não foi possível carregar este preço.';

  @override
  String get fixScanTitle => 'Leia o código de barras do produto';

  @override
  String fixUseShelfCode(String code) {
    return 'Igual ao da etiqueta: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Os códigos na etiqueta e no produto são diferentes. Qual está certo?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Etiqueta: $tag\nProduto: $product';
  }

  @override
  String get fixUseTagCode => 'Usar o da etiqueta';

  @override
  String get fixUseProductCode => 'Usar o do produto';

  @override
  String get fixDecodedFromPhoto => 'Lido da foto';

  @override
  String get fixReadFromDigits => 'Lido a partir dos algarismos impressos';

  @override
  String get fixFromTag => 'Da etiqueta';

  @override
  String get fixCopiedFromShelf => 'Copiado da etiqueta';

  @override
  String get fixScannedFromProduct => 'Lido no produto';

  @override
  String get fixScanToVerify =>
      'Leia o código de barras do produto para confirmar este preço.';

  @override
  String get fixAlreadySent => 'Este preço já foi enviado.';

  @override
  String get fixCouldNotSave => 'Não foi possível guardar.';

  @override
  String get fixTitleVerify => 'Confirmar preço';

  @override
  String get fixTitleEditBarcodes => 'Editar códigos';

  @override
  String fixNextOf(int total, int position) {
    return 'Seguinte: $position de $total';
  }

  @override
  String get fixSaveChanges => 'Guardar';

  @override
  String get fixPhotoLabel => 'Foto da etiqueta';

  @override
  String get fixPhotoError => 'Não é possível mostrar a foto.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count campos a verificar',
      one: '$count campo a verificar',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Este preço já não pode ser alterado.';

  @override
  String fixPhotoTaken(String time) {
    return 'Foto tirada $time';
  }

  @override
  String get fixShelfCodeLabel => 'Código na etiqueta';

  @override
  String get fixProductBarcodeLabel => 'Código no produto';

  @override
  String get fixBarcodesMatch =>
      'Os códigos da etiqueta e da embalagem coincidem';

  @override
  String get fixNoProductCode =>
      'Não foi lido o código do produto. Leia o que está no produto.';

  @override
  String get fixScanProductButton => 'Ler código do produto';

  @override
  String get fixCardLabelPhoto => 'Foto de etiqueta';

  @override
  String get chipWaiting => 'A aguardar envio';

  @override
  String get chipUploading => 'A enviar';

  @override
  String get chipUploadRefused => 'Envio recusado';

  @override
  String get modelStatusUnknown => 'Desconhecido';

  @override
  String get modelStatusPending => 'Em processamento';

  @override
  String get modelStatusAccepted => 'Aceite';

  @override
  String get modelStatusNeedsReview => 'Faltam dados';

  @override
  String get modelStatusRejected => 'Rejeitado';

  @override
  String get modelStatusAwaitingVerification => 'Por confirmar';

  @override
  String get modelPriceTypeUnknown => 'Desconhecido';

  @override
  String get modelPriceTypeRegular => 'Normal';

  @override
  String get modelPriceTypePromotion => 'Promoção';

  @override
  String get modelPriceTypeLoyalty => 'Cartão de fidelização';

  @override
  String tagSale(String now, String regular) {
    return 'Promoção: $now (preço normal $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Data na etiqueta: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Oferta: $count por $total ($each cada). O preço de uma unidade sozinha pode ser mais alto.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Preço válido até $date.';
  }

  @override
  String tagSays(String badge) {
    return 'A etiqueta diz: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Talvez este código: $code';
  }

  @override
  String get tagUseThisCode => 'Usar este código';

  @override
  String get tagDiffers =>
      'Este código de barras é diferente do número na etiqueta.';

  @override
  String tagProbably(String name) {
    return 'Provavelmente: $name';
  }

  @override
  String get tagUseThis => 'Usar este';

  @override
  String get entryMarkConfident => 'Lido da foto';

  @override
  String get entryMarkCheck => 'Verificar';

  @override
  String get entryMarkNotRead => 'Não lido';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Verificar. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Não lido. $note';
  }

  @override
  String get entryAddDeposit => 'Adicionar depósito';

  @override
  String get entryDeposit => 'Depósito';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Na caixa: $total $currency';
  }

  @override
  String get entryPrice => 'Preço';

  @override
  String get entryCurrency => 'Moeda';

  @override
  String get entryUnitPrice => 'Preço por unidade na etiqueta (opcional)';

  @override
  String get entryProductName => 'Nome do produto';

  @override
  String get entryRequired => 'Obrigatório';

  @override
  String get entryEnglishName => 'Nome em inglês';

  @override
  String get entryEnglishNameOptional => 'Nome em inglês (opcional)';

  @override
  String get entryBrand => 'Marca (opcional)';

  @override
  String get entrySize => 'Tamanho';

  @override
  String get entryUnit => 'Unidade';

  @override
  String get entryBadBarcode =>
      'Código de barras inválido. Verifique os algarismos ou limpe o campo.';

  @override
  String get entryShopCode =>
      'Este é um código interno da loja, não um código de barras de produto. Leia o que está no produto.';

  @override
  String get entryUnknownCurrency => 'Código desconhecido';

  @override
  String get entryEnterPrice => 'Introduza o preço';

  @override
  String entryNoDecimals(String currency) {
    return '$currency não tem casas decimais. Escreva apenas algarismos.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Escreva um preço com $decimals casas decimais no máximo',
      one: 'Escreva um preço com $decimals casa decimal no máximo',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted =>
      'Escreva o depósito tal como está impresso';

  @override
  String get entryEnterSize => 'Introduza o tamanho';

  @override
  String get entryDigitsOnly =>
      'Escreva apenas algarismos, sem separadores de milhares';

  @override
  String get entryPickUnit => 'Escolha uma unidade';

  @override
  String get entryUnitPriceAsPrinted =>
      'Escreva o preço por unidade tal como está impresso';

  @override
  String get camStepStore => 'Escolha a sua loja';

  @override
  String get camStepPhotograph => 'Leia as etiquetas';

  @override
  String get camStepCheck => 'Verifique os preços';

  @override
  String get camChooseFromGallery => 'Escolher da galeria';

  @override
  String get camCheckLink => 'Verificar →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count não enviados',
      one: '$count não enviado',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Não foi possível abrir a galeria.';

  @override
  String get camNotAPicture =>
      'Não foi possível ler esse ficheiro como imagem.';

  @override
  String get camCameraUnavailable =>
      'Não foi possível usar a câmara. Verifique a permissão nas definições.';

  @override
  String get camPhotoFailed => 'Não foi possível tirar a foto.';

  @override
  String get camSaveFailed =>
      'Não foi possível guardar neste telemóvel. Verifique o espaço livre.';

  @override
  String get camAlreadySent => 'Essa já foi enviada.';

  @override
  String get camHintPoint =>
      'Aponte para as etiquetas de preço e toque em «Ler preço».';

  @override
  String get camHintShelf =>
      'Uma etiqueta ou uma prateleira inteira: funciona das duas formas.';

  @override
  String get camHintDone =>
      'Toque em «Concluir» quando terminar e depois verifique os preços.';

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
  String get camGallery => 'Galeria';

  @override
  String get camUndoLast => 'Anular';

  @override
  String get checkTitle => 'Verificar preços';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preços a verificar',
      one: '$count preço a verificar',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ainda a ser enviados.',
      one: '$count ainda a ser enviado.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Não foi possível confirmar, puxe para baixo e tente de novo:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Não foi possível confirmar:\n$names';
  }

  @override
  String get checkNoPrice => 'Sem preço';

  @override
  String get checkNeedsBarcode => 'Falta o código do produto';

  @override
  String get checkBarcodesDiffer => 'Códigos diferentes';

  @override
  String get checkNeedsLook => 'Precisa de atenção';

  @override
  String checkProcessingHeading(int count) {
    return 'Ainda não prontas ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Foto tirada às $time';
  }

  @override
  String get checkPhotoSending =>
      'A enviar. Pode verificar o preço mais tarde.';

  @override
  String get checkPhotoProcessing =>
      'A processar. Pode verificar o preço mais tarde.';

  @override
  String get checkNothing =>
      'Ainda não há nada a verificar. As fotos são lidas depois de enviadas; puxe para baixo para atualizar.';

  @override
  String checkNeedHeading(int count) {
    return 'A rever ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Divergência de preço ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Não corresponde ao preço por unidade da etiqueta';

  @override
  String get checkDismissAll => 'Descartar tudo';

  @override
  String checkDismissTitle(int count) {
    return 'Descartar tudo ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Nada disto foi registado. Descartar remove estes preços e as suas fotos para sempre.';

  @override
  String checkDismissFailed(String names) {
    return 'Não foi possível descartar:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Prontos ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Rever $count';
  }

  @override
  String get checkAcceptAll => 'Aceitar tudo';

  @override
  String checkAcceptAllCount(int count) {
    return 'Aceitar tudo ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Todos precisam primeiro de ser revistos: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Aceites: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count a rever',
      one: '$count a rever',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count falharam',
      one: '$count falhou',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aceitar $count preços?',
      one: 'Aceitar $count preço?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ficam na lista: $why.',
      one: '$count fica na lista: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Aceitar $count';
  }

  @override
  String get checkDiscardTitle => 'Descartar este preço?';

  @override
  String get checkDiscardMessage =>
      'Não foi registado. Ao descartar, o preço e a respetiva foto são eliminados definitivamente.';

  @override
  String get checkFlagNotReady => 'não está pronto';

  @override
  String get checkFlagProductBarcode => 'falta o código do produto';

  @override
  String get checkFlagBarcodesDiffer => 'códigos diferentes';

  @override
  String get checkFlagNoPrice => 'sem preço';

  @override
  String get checkFlagNoCurrency => 'sem moeda';

  @override
  String get checkFlagNoName => 'sem nome';

  @override
  String get checkFlagNoSize => 'sem tamanho';

  @override
  String get checkFlagPrice => 'preço a verificar';

  @override
  String get checkFlagCurrency => 'moeda a verificar';

  @override
  String get checkFlagDeposit => 'depósito a verificar';

  @override
  String get checkFlagSize => 'tamanho a verificar';

  @override
  String get checkFlagUnit => 'unidade a verificar';

  @override
  String get checkFlagName => 'nome a verificar';

  @override
  String get checkFlagSaleDate => 'data da promoção a verificar';

  @override
  String get checkFlagReview => 'verifique';

  @override
  String get historyTitle => 'Histórico';

  @override
  String get historyFilterToCheck => 'A verificar';

  @override
  String get historyFilterInProgress => 'Em curso';

  @override
  String get historyFilterProblems => 'Problemas';

  @override
  String get historyFilterAll => 'Todos';

  @override
  String get historyReadFailed => 'Não foi possível ler os seus preços.';

  @override
  String get historyDiscardMessage =>
      'Ainda não foi enviado. Ao descartar, o preço e a foto são apagados deste telemóvel para sempre.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível ler $count preços guardados neste telemóvel.',
      one: 'Não foi possível ler $count preço guardado neste telemóvel.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'A verificar ($count)';
  }

  @override
  String get historyYourPrices => 'Os seus preços';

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
      other: '$count em curso',
      one: '$count em curso',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Ainda não há nada aqui.';

  @override
  String get historyLoadMore => 'Ver mais';

  @override
  String get historyFilterTooltip => 'Filtrar por estado';

  @override
  String get historyLabelPhoto => 'Foto de etiqueta';

  @override
  String get historyRetryNow => 'Reenviar já';

  @override
  String get netBadSignIn =>
      'Não foi possível iniciar sessão. Tente dentro de um minuto.';

  @override
  String get netUnexpectedReply =>
      'Algo correu mal. Tente dentro de um minuto.';

  @override
  String get netTimeout => 'Demorou demasiado. Tente de novo.';

  @override
  String get netUnreachable =>
      'Não foi possível ligar. Verifique o sinal e tente de novo.';

  @override
  String get netRequestFailed => 'Algo correu mal. Tente dentro de um minuto.';

  @override
  String get netServerProblem => 'Algo correu mal. Tente dentro de um minuto.';

  @override
  String get netPhotoMissing => 'Falta a foto deste preço.';

  @override
  String get netUploadFailed => 'O envio falhou.';

  @override
  String get netCatalogFailed =>
      'Não foi possível atualizar a lista de produtos.';

  @override
  String get netLocationOff => 'A localização está desligada.';

  @override
  String get netLocationNeeded =>
      'É necessária permissão de localização para encontrar a loja onde está.';

  @override
  String get netLocationBlocked =>
      'A permissão de localização está bloqueada. Autorize-a nas definições da aplicação.';

  @override
  String get netLocationApproximate =>
      'Só é permitida a localização aproximada. Ative a localização exata nas definições da aplicação.';

  @override
  String get netLocationNoFix =>
      'Não foi possível obter a sua posição. Aproxime-se de uma janela e tente de novo.';

  @override
  String get listUnnamedItem => 'Artigo sem nome';

  @override
  String get listLoading => 'A carregar';

  @override
  String get listRetry => 'Repetir';

  @override
  String get listNavAdd => 'Ler';

  @override
  String get listNavProducts => 'Produtos';

  @override
  String get listNavMe => 'Perfil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Como funciona';

  @override
  String get infoStepsHeading => 'Digitalizar preços, passo a passo';

  @override
  String infoStep1(String scanTab) {
    return 'Abra o separador «$scanTab» e escolha a loja onde está. Escolha sempre a loja, para que os preços fiquem no sítio certo.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Toque em «$scanTags» e fotografe as etiquetas de preço. Tire as fotografias que quiser e depois toque em «$done».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Verifique os preços. Toque em «$verify» para ver um preço ou em «$acceptAll» quando todos os preços estiverem bem legíveis.';
  }

  @override
  String get infoTagHeading => 'Uma etiqueta de preço';

  @override
  String get infoTagBody =>
      'Preencha o enquadramento com a etiqueta para que o preço e o código de barras fiquem nítidos. As lojas que aparecem na lista com o símbolo de código de barras imprimem o código de barras (UPC) do produto na etiqueta de preço. Nessas lojas, a etiqueta sozinha tem tudo o que é preciso e não tem de incluir o produto. Nas outras lojas, inclua o produto para que o seu código apareça.';

  @override
  String get infoShelfHeading => 'Várias etiquetas de preço';

  @override
  String get infoShelfBody =>
      'Fotografe uma prateleira inteira de uma vez. Cada etiqueta passa a ser um preço próprio. Afaste-se até caberem todas as etiquetas e mantenha o telemóvel firme.';

  @override
  String get infoBarcodeHeading => 'Digitalizar um código de barras';

  @override
  String get infoBarcodeBody =>
      'Só é preciso em lojas sem o símbolo de código de barras, onde a etiqueta não tem o código do produto. Digitalize o da embalagem e mantenha-o dentro da moldura.';

  @override
  String get infoTipsHeading => 'Bom saber';

  @override
  String get infoTip1 =>
      'As fotografias ficam no seu telemóvel e são enviadas quando houver ligação.';

  @override
  String get infoTip2 => 'Os preços pouco claros ficam para si verificar.';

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
  String get privacyTitle => 'Privacidade e termos';

  @override
  String get privacyWhoHeading => 'Quem é';

  @override
  String get privacyWhoBody =>
      'Não pedimos o seu nome, e-mail ou número de telefone, e não há conta em que iniciar sessão. A aplicação atribui a cada instalação um ID aleatório para que o servidor saiba que leituras vieram da mesma aplicação. Ao reinstalar é criado um novo.';

  @override
  String get privacyKeepHeading => 'O que guardamos';

  @override
  String get privacyKeepBody =>
      'Para cada leitura: os códigos de barras, o preço e os dados do produto, a loja, a hora e o seu ID aleatório. A partir destes dados, o servidor também agrupa as suas leituras em sessões, pelo que sabe em que lojas esse ID fez leituras, e quando. Os registos técnicos registam o ID em cada pedido. Quando um telemóvel se regista pela primeira vez, o servidor guarda também o seu endereço de internet, para detetar registos em massa. O endereço é apagado ao fim de 30 dias, ou de imediato quando apagas os teus dados.';

  @override
  String get privacyNoAdsHeading => 'Sem anúncios nem rastreio';

  @override
  String get privacyNoAdsBody =>
      'Não há publicidade e não acrescentamos ferramentas de análise nem de rastreio próprias. A aplicação nunca lê a sua localização em segundo plano e deixa de enviar leituras enquanto não está visível.';

  @override
  String get privacyLocationHeading => 'Localização';

  @override
  String get privacyLocationBody =>
      'A localização só é lida enquanto usa a aplicação: quando abre o ecrã «Ler preços», inicia uma leitura, ou escolhe ou adiciona uma loja. É usada para encontrar a loja onde está. O servidor recebe a sua posição para listar as lojas próximas e, quando adiciona uma loja, é guardada como a localização dessa loja. As leituras são guardadas com a loja, não com a sua posição. O telemóvel memoriza as lojas próximas, o local onde as procurou e a última loja que escolheu, com a sua posição nesse momento.';

  @override
  String get privacyPhotosHeading => 'Fotos';

  @override
  String get privacyPhotosBody =>
      'Uma fotografia só é enviada quando o produto ainda não é conhecido ou não confirmou um preço. O servidor retira-lhe os dados ocultos, como onde e quando foi tirada, e apaga-a depois de tratada a etiqueta. Uma limpeza de hora a hora apaga qualquer fotografia com mais de uma hora. Uma fotografia à espera de envio fica no telemóvel até ser enviada ou a descartar. Para poder conferir um preço, o telemóvel guarda também uma cópia até o preço ser verificado, descartado ou registado, e no máximo 7 dias. Para ler a informação da etiqueta, o servidor pode enviar a fotografia a um serviço de IA externo, que tem as suas próprias regras de conservação. Fotografe etiquetas e produtos, não pessoas.';

  @override
  String get privacyCompaniesHeading => 'Outras empresas';

  @override
  String get privacyCompaniesBody =>
      'Os códigos de barras e o texto são lidos no seu telemóvel com o ML Kit da Google. A Google recolhe através dele dados de diagnóstico e de utilização, como o modelo do telemóvel e o seu desempenho, e pode enviá-los quando a aplicação está fechada. Quando adiciona uma loja, é usada a pesquisa de moradas do próprio telemóvel, gerida pelo fabricante ou pela Google. Numa loja Walmart nos EUA, o telefone pode abrir a página de um artigo em walmart.com para encontrar o código de barras. A Walmart vê então o endereço de internet do telefone, como quando navega no site.';

  @override
  String get privacyDeletingHeading => 'Eliminação dos seus dados';

  @override
  String get privacyDeletingBody =>
      '«Eliminar os meus dados», no ecrã de perfil, remove as suas leituras, sessões e ID aleatório do servidor e deste telemóvel. As lojas e os nomes de produtos que adicionou permanecem, sem nada que indique quem os adicionou.';

  @override
  String get privacyContactHeading => 'Contacto';

  @override
  String get privacyContactBody =>
      'Questões sobre este texto ou sobre os dados guardados no servidor: cdavis@nullref.io. Não conseguimos procurar as suas leituras pelo nome, porque o servidor não sabe o seu nome. Use «Eliminar os meus dados» para as remover.';

  @override
  String get privacyTermsHeading => 'Termos de utilização';

  @override
  String get privacyTermsBody =>
      'Os preços que envia podem ser mostrados a outras pessoas e usados em estatísticas de preços, sem o seu ID. Envie apenas o que viu pessoalmente e respeite as regras da loja onde está. Podemos recusar registos ou bloquear uma aplicação que envie registos falsos ou abusivos. Os preços são enviados por compradores e podem estar errados ou desatualizados, por isso não confie neles.';

  @override
  String get privacyStoreDataHeading => 'Dados das lojas';

  @override
  String get privacyStoreDataBody =>
      'Os nomes e localizações das lojas incluem dados do OpenStreetMap, © colaboradores do OpenStreetMap, e da Overture Maps.';

  @override
  String get meDeleteTitle => 'Eliminar os seus dados?';

  @override
  String get meDeleteMessage =>
      'As suas leituras, sessões, níveis e ID são removidos do servidor, e as leituras em espera neste telemóvel são descartadas. Não é possível anular.';

  @override
  String get meDeleteConfirm => 'Eliminar';

  @override
  String get meDeleted => 'Os seus dados foram eliminados.';

  @override
  String get meChangeIdTitle => 'Mudar o ID do dispositivo?';

  @override
  String get meChangeIdMessage =>
      'Isto é o mesmo que criar uma conta nova. Recebe um ID novo, e as suas leituras, sessões e níveis ficam com o ID antigo, que não pode recuperar. Pode fazê-lo uma vez por dia.';

  @override
  String get meChangeIdConfirm => 'Mudar ID';

  @override
  String get meIdChanged => 'Agora tem um novo ID de dispositivo.';

  @override
  String get meIdChangeLimited =>
      'Só pode mudar o ID uma vez por dia. Tente mais tarde.';

  @override
  String meNothingDeleted(String reason) {
    return 'Nada foi eliminado. $reason';
  }

  @override
  String get meAppBuild => 'Versão do aplicativo';

  @override
  String get meAppBuildCopied => 'Versão do aplicativo copiada.';

  @override
  String get meServerBuild => 'Versão do servidor';

  @override
  String get meServerBuildUnknown => 'desconhecida';

  @override
  String get meServerBuildCopied => 'Versão do servidor copiada.';

  @override
  String get meScansSent => 'Leituras enviadas';

  @override
  String get meToCheck => 'A verificar';

  @override
  String get meAccepted => 'Aceites';

  @override
  String get meBeingProcessed => 'Em processamento';

  @override
  String get meDeleteData => 'Eliminar os meus dados';

  @override
  String get meHistory => 'Histórico';

  @override
  String get meAllowUploads => 'Permitir carregar fotos';

  @override
  String get meAllowUploadsDetail =>
      'Desligado: só podem ser enviadas fotos tiradas com a câmara. Ligado: também pode escolher fotos da galeria.';

  @override
  String get meAdvanced => 'Avançado';

  @override
  String get meSentCaptures => 'Envios';

  @override
  String get meDetails => 'Detalhes';

  @override
  String get meAnonymous => 'Colaborador anónimo';

  @override
  String get meNoName => 'Não é guardado nome nem e-mail.';

  @override
  String get meSignedUp => 'Registo';

  @override
  String get meDifferentProducts => 'Produtos diferentes';

  @override
  String get meDifferentStores => 'Lojas diferentes';

  @override
  String get meScansPerSession => 'Leituras por sessão';

  @override
  String get meTimeScanning => 'Tempo de leitura';

  @override
  String get meWaiting => 'Em espera neste telemóvel';

  @override
  String get meDeviceId => 'ID do dispositivo';

  @override
  String get sessionTitle => 'Sessões de leitura';

  @override
  String get lookTitle => 'Aspeto';

  @override
  String get lookTheme => 'Tema';

  @override
  String get lookLight => 'Claro';

  @override
  String get lookDark => 'Escuro';

  @override
  String get lookPhone => 'Telemóvel';

  @override
  String get lookPhoneNote =>
      '«Telemóvel» segue a definição clara ou escura do telemóvel.';

  @override
  String get storeSentLater => 'A loja será enviada com o seu primeiro preço.';

  @override
  String get storeRequired => 'Obrigatório';

  @override
  String get storeAddTitle => 'Adicionar uma loja';

  @override
  String get storeReadingAddress => 'A ler a morada';

  @override
  String get storeName => 'Nome da loja';

  @override
  String get storeChain => 'Cadeia (opcional)';

  @override
  String get storeCity => 'Cidade ou vila';

  @override
  String get storeState => 'Distrito ou estado (opcional)';

  @override
  String get storeRegion => 'Região (opcional)';

  @override
  String get storeCountry => 'Código do país';

  @override
  String get storeCountryHelp => 'Duas letras, como EE ou US';

  @override
  String get storeCountryError => 'Duas letras';

  @override
  String get storeAddButton => 'Adicionar loja';

  @override
  String get storePositionFailed => 'Não foi possível obter a sua posição.';

  @override
  String get storeLoadFailed => 'Não foi possível carregar as lojas.';

  @override
  String storeSeenBefore(String city) {
    return '$city · já vista aqui';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · adicionada neste telemóvel';
  }

  @override
  String get storeWithin => 'Num raio de';

  @override
  String get storeOpenSettings => 'Abrir definições';

  @override
  String get storeFinding => 'A procurar lojas perto de si';

  @override
  String storeNoNameMatch(String distance) {
    return 'Não há nenhuma loja com esse nome num raio de $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Não há nenhuma loja conhecida num raio de $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'Nenhuma loja das suas visitas anteriores fica perto daqui.';

  @override
  String get productReadFailed => 'Não foi possível ler os produtos.';

  @override
  String get productScan => 'Ler um produto';

  @override
  String get productUnknown =>
      'Ainda ninguém registou este produto. Leia a etiqueta em «Ler» para inserir o primeiro preço.';

  @override
  String get productLookupFailed =>
      'Não foi possível procurar o produto. Verifique a rede.';

  @override
  String get productLookingUp => 'A procurar...';

  @override
  String get productTitle => 'Produtos';

  @override
  String get productTrends => 'Tendências';

  @override
  String get productSearch => 'Nome do produto ou UPC';

  @override
  String get productNoneFound => 'Nenhum produto encontrado.';

  @override
  String get productLoadMore => 'Ver mais';

  @override
  String get productListUpdating =>
      'A atualizar a lista de produtos neste telemóvel...';

  @override
  String get productListMissing =>
      'A lista de produtos ainda não está neste telemóvel.';

  @override
  String get productListProgress => 'A atualizar a lista de produtos';

  @override
  String productListFailed(String error) {
    return 'Não foi possível atualizar a lista de produtos. $error';
  }

  @override
  String get trendReadPricesFailed => 'Não foi possível ler os preços.';

  @override
  String get trendReadFailed => 'Não foi possível ler a evolução dos preços.';

  @override
  String get trendTitle => 'Preços';

  @override
  String get trendNoPrices =>
      'Ainda não há preços deste produto. Leia a etiqueta em «Ler» para inserir o primeiro.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · preço habitual';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency por $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Entre $low e $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preços',
      one: '$count preço',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores lojas',
      one: '$stores loja',
    );
    return '$_temp0 de $_temp1, o mais recente: $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Por agora só há $count preços, por isso encare-os com cautela.',
      one: 'Por agora só há um preço, por isso pode não ser representativo.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Estes preços têm $days dias.',
      one: 'Estes preços têm $days dia.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preços',
      one: '$count preço',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Por região (preço por $unit)';
  }

  @override
  String get trendWholeCountry => 'Todo o país';

  @override
  String get trendNoPricesHere => 'Ainda não há preços aqui.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Uma tendência precisa de preços de dois meses diferentes. Por agora só há $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Preço mediano por $unit em cada mês, de $first a $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preços',
      one: '$count preço',
    );
    return '$_temp0 · embalagem $size $unit';
  }

  @override
  String get trendPackSmaller => 'A embalagem ficou mais pequena.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area: evolução do preço por $unit';
  }

  @override
  String get trendMineFailed => 'Não foi possível ler os seus preços.';

  @override
  String get trendNothingToCompare =>
      'Ainda não há nada para comparar. Um produto aparece aqui quando tiver preços em dois meses diferentes.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Variação mediana do preço por unidade nos $count produtos que leu',
      one: 'Variação do preço por unidade do $count produto que leu',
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
      other: '$count leituras',
      one: '$count leitura',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leituras ainda neste telemóvel não estão contadas.',
      one: '$count leitura ainda neste telemóvel não está contada.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Ainda não há sessões de leitura.';

  @override
  String get sessionLoadMore => 'Ver mais';

  @override
  String get sentFilterTooltip => 'Filtrar por estado';

  @override
  String get sentFilterAll => 'Todos';

  @override
  String get sentLegend => 'Legenda';

  @override
  String get sentNothing => 'Ainda nada enviado.';

  @override
  String get sentLoadMore => 'Ver mais';

  @override
  String get scanTitle => 'Leia o código de barras';

  @override
  String get scanBadRead =>
      'Esse código de barras não foi bem lido. Continue a tentar.';

  @override
  String get scanShopCode =>
      'Esse é um código interno da loja, não o código de barras do produto.';

  @override
  String get scanHold => 'Mantenha o código de barras dentro da moldura.';

  @override
  String get scanSkip => 'Ignorar';

  @override
  String get scanNoCamera =>
      'A câmara não está disponível. Autorize o acesso nas definições da aplicação.';

  @override
  String get scanTorch => 'Lanterna';

  @override
  String get awardNoLevel => 'Ainda sem nível';

  @override
  String get awardProgressLabel => 'Progresso para o próximo nível';

  @override
  String get awardTop => 'Chegou ao nível máximo.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target leituras',
      one: '$target leitura',
    );
    return '$scans de $_temp0. Faltam $remaining para o nível «$level».';
  }

  @override
  String get awardEarned => 'Conquistado';

  @override
  String get awardNotEarned => 'Ainda não conquistado';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leituras',
      one: '$count leitura',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Mirone de montras';

  @override
  String get awardBargainHunter => 'Caçador de pechinchas';

  @override
  String get awardPriceSleuth => 'Detetive de preços';

  @override
  String get awardMarketWatcher => 'Vigia do mercado';

  @override
  String get awardInflationOracle => 'Oráculo da inflação';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count semanas',
      one: 'Sequência de $count semana',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Progresso para o objetivo semanal';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Objetivo semanal cumprido: $count leituras.',
      one: 'Objetivo semanal cumprido: $count leitura.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal leituras',
      one: '$goal leitura',
    );
    return '$done de $_temp0 esta semana.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Versão de depuração: servidor $server';
  }

  @override
  String get meServerLocal => 'Local';

  @override
  String get meServerProduction => 'Produção';

  @override
  String get meServerAddressInvalid =>
      'O endereço do servidor nesta versão não é válido.';

  @override
  String get meServerAddressInsecure =>
      'Esta versão precisa de um endereço de servidor seguro (https).';

  @override
  String get serverPhotoPurged =>
      'A foto foi removida antes de poder ser lida. Introduza os dados e envie de novo.';

  @override
  String get serverGaveUp =>
      'Não foi possível ler este preço. Corrija-o e envie de novo.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'O código na etiqueta pertence a outro produto.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Nesta cadeia, o código da etiqueta já é de outro produto.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Nesta loja, o código da etiqueta já é de outro produto.';

  @override
  String get serverNoBarcode =>
      'Nenhum código de barras foi lido, nem pelo leitor nem na foto.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'O código na etiqueta ($tag) e no produto ($product) são diferentes. Qual está certo?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code não é um código de barras válido.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code não é um código de produto. Leia o que está no produto.';
  }

  @override
  String get serverNoPrice =>
      'Não foi introduzido nem lido na etiqueta nenhum preço.';

  @override
  String get serverPriceNotPositive => 'O preço tem de ser superior a 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'O preço escrito $typed é diferente do preço na etiqueta, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Não foi introduzida nem lida na etiqueta nenhuma moeda.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency não é um código de moeda conhecido.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'A moeda é $currency, mas os preços desta loja são em $local.';
  }

  @override
  String get serverNeedsName => 'Um produto novo precisa de um nome.';

  @override
  String get serverNeedsSize => 'Um produto novo precisa de um tamanho.';

  @override
  String get serverSizeNotPositive => 'O tamanho tem de ser superior a 0.';

  @override
  String get serverNeedsUnit => 'Um produto novo precisa de uma unidade.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'por quilo',
      'litre': 'por litro',
      'piece': 'por peça',
      'other': 'por unidade',
    });
    return 'Está longe do preço habitual de cerca de $median $currency $_temp0. Verifique e, se estiver certo, envie de novo.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'por quilo',
      'litre': 'por litro',
      'piece': 'por peça',
      'other': 'por unidade',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'ao quilo',
      'litre': 'ao litro',
      'piece': 'à peça',
      'other': 'à unidade',
    });
    return 'O preço unitário da etiqueta é $_temp0, mas o tamanho é medido $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'por quilo',
      'litre': 'por litro',
      'piece': 'por peça',
      'other': 'por unidade',
    });
    return 'O preço a dividir pelo tamanho dá $actual $_temp0, mas a etiqueta diz $printed.';
  }

  @override
  String get meLanguage => 'Idioma';

  @override
  String get camWhere => 'Onde está?';

  @override
  String get camStripStore => 'Loja';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Rever';

  @override
  String get meAutoVerify => 'Confirmar automaticamente';

  @override
  String get meAutoVerifyDetail =>
      'Desligado: verifica cada preço antes de ser guardado. Ligado: os preços lidos com clareza são guardados sem perguntar; o que não estiver claro espera por si.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preços guardados',
      one: '$count preço guardado',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Atualização necessária';

  @override
  String get updateBody =>
      'Esta versão da aplicação é demasiado antiga para os preços mais recentes. Atualize-a.';

  @override
  String get updateButton => 'Atualizar';

  @override
  String get updateCheckAgain => 'Verificar novamente';

  @override
  String get updateOffer =>
      'Está disponível uma versão mais recente da aplicação.';

  @override
  String get updateLater => 'Mais tarde';

  @override
  String get meSimulateOldApp => 'Mostrar o ecrã de atualização';

  @override
  String get trendsFailed => 'Não foi possível carregar as tendências.';

  @override
  String get trendsIndexTitle => 'Quanto subiram os preços?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Meses comparados: $months';
  }

  @override
  String get trendsYear => '12 meses';

  @override
  String get trendsEverything => 'Tudo';

  @override
  String get trendsAllProducts => 'Todos os produtos';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'O primeiro mês é 100. Toque na linha para ver um mês.';

  @override
  String get trendsMoversTitle => 'Maiores mudanças num ano';

  @override
  String get trendsRose => 'Maiores subidas';

  @override
  String get trendsFell => 'Maiores descidas';

  @override
  String get trendsNoFallers => 'Nenhum preço desceu.';

  @override
  String get trendsShrinkTitle => 'Embalagens menores';

  @override
  String trendsShrinkCount(int count) {
    return 'Produtos que encolheram este ano: $count';
  }

  @override
  String get trendsShrinkNone => 'Nenhuma embalagem menor encontrada.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Preço na prateleira $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change por $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Lojas: $count';
  }

  @override
  String get trendsShowAll => 'Mostrar tudo';

  @override
  String get trendsChainsTitle => 'Que cadeias são mais baratas?';

  @override
  String get trendsChainsHint =>
      'Comparado com o preço habitual dos mesmos produtos, últimos 6 meses.';

  @override
  String trendsCheaper(String size) {
    return '$size mais barato';
  }

  @override
  String trendsDearer(String size) {
    return '$size mais caro';
  }

  @override
  String get trendsTypical => 'Habitual';

  @override
  String get trendsSalesTitle => 'Com que frequência há promoções?';

  @override
  String get trendsNotEnough =>
      'Ainda não há preços suficientes para este gráfico. Adicione mais para ajudar.';

  @override
  String get trendsMine => 'As minhas leituras';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Preços: $prices · Produtos: $products · Lojas: $stores';
  }

  @override
  String get catDairy => 'Laticínios';

  @override
  String get catBakery => 'Padaria';

  @override
  String get catMeat => 'Carne e peixe';

  @override
  String get catPantry => 'Mercearia';

  @override
  String get catFrozen => 'Congelados';

  @override
  String get catDrinks => 'Bebidas';

  @override
  String get catSnacks => 'Aperitivos';

  @override
  String get catHousehold => 'Casa';

  @override
  String get catPersonal => 'Higiene pessoal';

  @override
  String get catBaby => 'Bebé e animais';

  @override
  String get catOther => 'Outros';

  @override
  String get meDistanceUnits => 'Unidade de distância';

  @override
  String get meKilometres => 'Quilómetros';

  @override
  String get meMiles => 'Milhas';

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
    return 'Tudo feito. $saved.';
  }

  @override
  String get checkBackToScan => 'Voltar à leitura';

  @override
  String get goalTitle => 'O nosso objetivo';

  @override
  String get goalOpenHeading =>
      'Um registo aberto do que as coisas custam de verdade';

  @override
  String get goalOpenBody =>
      'O Price Scout existe para construir em conjunto um registo de preços reais de prateleira, recolhidos por pessoas como você, uma etiqueta de cada vez. É independente de qualquer governo ou empresa.';

  @override
  String get goalIndependentBody =>
      'Os números oficiais da inflação vêm de governos e grandes organizações, e podem chegar tarde, ser médias ou difíceis de verificar. Achamos que todos devem poder ver o que os preços estão realmente a fazer.';

  @override
  String get goalHowHeading => 'Como funciona';

  @override
  String get goalHowBody =>
      'Cada preço que lê acrescenta uma pequena peça a um quadro comum. Com o tempo, essas peças mostram como muda o preço do mesmo produto, loja após loja e mês após mês.';

  @override
  String get goalAheadHeading => 'Para onde vamos';

  @override
  String get goalAheadWorld => 'Recolher preços em todo o mundo.';

  @override
  String get goalAheadCompare =>
      'Comparar os produtos da mesma empresa entre regiões e países.';

  @override
  String get goalAheadMonitor =>
      'Acompanhar a inflação e a reduflação ao longo do tempo, com ferramentas que qualquer pessoa possa usar.';

  @override
  String get goalClosing =>
      'Queremos recolher o mínimo possível de dados sobre si. Em Privacidade vê exatamente o que guardamos.';

  @override
  String get storeTagBarcode =>
      'As etiquetas de preço mostram o código de barras do produto';

  @override
  String get detailTitle => 'Detalhes do produto';

  @override
  String get detailBrand => 'Marca';

  @override
  String get detailBarcode => 'Código de barras';

  @override
  String get detailShopCode => 'Código da loja';

  @override
  String get detailGrade => 'Categoria';

  @override
  String get detailLowest => 'Mais baixo';

  @override
  String get detailHighest => 'Mais alto';

  @override
  String get detailLatest => 'Último preço';

  @override
  String get detailStores => 'Lojas';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Cerca de $price $currency por $size';
  }

  @override
  String get detailRegularOnly =>
      'Preços normais dos últimos 180 dias. Promoções e preços com cartão não contam.';

  @override
  String detailSince(String change, String month) {
    return '$change desde $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Foram analisados os seus últimos $count preços guardados.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Preço por unidade na etiqueta: $price';
  }

  @override
  String get storeWhichOne => 'Em que loja está?';

  @override
  String get storeNoneOfThese => 'Nenhuma destas';

  @override
  String get offlineBanner =>
      'Sem ligação. As leituras são guardadas e enviadas mais tarde.';

  @override
  String offlineWaiting(int count) {
    return 'A aguardar envio: $count';
  }

  @override
  String get meDebugging => 'Depuração';

  @override
  String get meDebuggingDetail =>
      'Ferramentas adicionais para investigar problemas da aplicação.';

  @override
  String get fixSavePhoto => 'Guardar a foto no telemóvel';

  @override
  String get fixPhotoSaved => 'Foto guardada em Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Não foi possível guardar a foto.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency por $size';
  }

  @override
  String get messagesTitle => 'Mensagens';

  @override
  String get messagesIntro =>
      'Escreva-nos sobre um problema ou uma ideia. As nossas respostas aparecem aqui. A app procura respostas ao iniciar e uma vez por hora enquanto estiver aberta.';

  @override
  String get messagesEmpty => 'Ainda não há mensagens.';

  @override
  String get messagesHint => 'A sua mensagem';

  @override
  String get messagesSend => 'Enviar';

  @override
  String get messagesYou => 'Você';

  @override
  String get messagesNew => 'Nova';

  @override
  String get messagesLimited =>
      'Enviou muitas mensagens hoje. Aguarde uma resposta.';

  @override
  String get messagesSendFailed =>
      'A mensagem não foi enviada. Verifique a ligação e tente novamente.';

  @override
  String get privacyMessagesHeading => 'Mensagens para nós';

  @override
  String get privacyMessagesBody =>
      'Se nos escrever a partir do ecrã Perfil, guardamos a sua mensagem e a nossa resposta juntamente com o seu ID aleatório, para lhe podermos responder. Não ponha numa mensagem o seu nome, contactos ou algo privado. Só nós as podemos ler; nunca são mostradas a outras pessoas. Guardamo-las até apagar os seus dados.';
}
