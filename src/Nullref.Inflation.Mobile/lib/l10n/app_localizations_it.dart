// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonDiscard => 'Scarta';

  @override
  String get commonKeep => 'Tieni';

  @override
  String get commonDone => 'Fine';

  @override
  String get commonTryAgain => 'Riprova';

  @override
  String get commonVerify => 'Conferma';

  @override
  String get commonEdit => 'Modifica';

  @override
  String get commonChange => 'Cambia';

  @override
  String get commonGotIt => 'Ho capito';

  @override
  String get commonTakePhoto => 'Scansiona prezzo';

  @override
  String get fixNoTagNumber =>
      'Sul cartellino non è stato letto nessun numero di codice a barre.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Il numero $code sul cartellino non è un codice a barre completo, quindi non viene usato.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Il numero $code sul cartellino è del negozio, non è il codice del prodotto.';
  }

  @override
  String get fixCouldNotDiscard => 'Impossibile scartarlo.';

  @override
  String get fixCouldNotRead => 'Impossibile caricare questo prezzo.';

  @override
  String get fixScanTitle => 'Scansiona il codice del prodotto';

  @override
  String fixUseShelfCode(String code) {
    return 'Come sul cartellino: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'I codici sul cartellino e sul prodotto sono diversi. Qual è giusto?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Cartellino: $tag\nProdotto: $product';
  }

  @override
  String get fixUseTagCode => 'Usa quello del cartellino';

  @override
  String get fixUseProductCode => 'Usa quello del prodotto';

  @override
  String get fixDecodedFromPhoto => 'Letto dalla foto';

  @override
  String get fixReadFromDigits => 'Letto dalle cifre stampate';

  @override
  String get fixFromTag => 'Dal cartellino';

  @override
  String get fixCopiedFromShelf => 'Copiato dal cartellino';

  @override
  String get fixScannedFromProduct => 'Scansionato dal prodotto';

  @override
  String get fixScanToVerify =>
      'Scansiona il codice a barre del prodotto per confermare questo prezzo.';

  @override
  String get fixAlreadySent => 'Questo prezzo è già stato inviato.';

  @override
  String get fixCouldNotSave => 'Impossibile salvare.';

  @override
  String get fixTitleVerify => 'Conferma prezzo';

  @override
  String get fixTitleEditBarcodes => 'Modifica codici';

  @override
  String fixNextOf(int total, int position) {
    return 'Prossimo: $position di $total';
  }

  @override
  String get fixSaveChanges => 'Salva';

  @override
  String get fixPhotoLabel => 'Foto del cartellino';

  @override
  String get fixPhotoError => 'Impossibile mostrare la foto.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count campi da controllare',
      one: '$count campo da controllare',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Questo prezzo non si può più modificare.';

  @override
  String fixPhotoTaken(String time) {
    return 'Foto scattata $time';
  }

  @override
  String get fixShelfCodeLabel => 'Codice sul cartellino';

  @override
  String get fixProductBarcodeLabel => 'Codice sul prodotto';

  @override
  String get fixBarcodesMatch =>
      'I codici di cartellino e confezione coincidono';

  @override
  String get fixNoProductCode =>
      'Nessun codice del prodotto letto. Scansiona quello sul prodotto.';

  @override
  String get fixScanProductButton => 'Scansiona prodotto';

  @override
  String get fixCardLabelPhoto => 'Foto cartellino';

  @override
  String get chipWaiting => 'In attesa di invio';

  @override
  String get chipUploading => 'Invio in corso';

  @override
  String get chipUploadRefused => 'Invio rifiutato';

  @override
  String get modelStatusUnknown => 'Sconosciuto';

  @override
  String get modelStatusPending => 'In elaborazione';

  @override
  String get modelStatusAccepted => 'Accettato';

  @override
  String get modelStatusNeedsReview => 'Mancano dati';

  @override
  String get modelStatusRejected => 'Rifiutato';

  @override
  String get modelStatusAwaitingVerification => 'Da confermare';

  @override
  String get modelPriceTypeUnknown => 'Sconosciuto';

  @override
  String get modelPriceTypeRegular => 'Normale';

  @override
  String get modelPriceTypePromotion => 'Offerta';

  @override
  String get modelPriceTypeLoyalty => 'Carta fedeltà';

  @override
  String tagSale(String now, String regular) {
    return 'Offerta: $now (prezzo normale $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Data sul cartellino: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Promo: $count a $total ($each l’uno). Il prezzo di un singolo pezzo può essere più alto.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Prezzo valido fino al $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Sul cartellino: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Forse questo codice: $code';
  }

  @override
  String get tagUseThisCode => 'Usa questo codice';

  @override
  String get tagDiffers =>
      'Questo codice a barre è diverso dal numero sul cartellino.';

  @override
  String tagProbably(String name) {
    return 'Probabilmente: $name';
  }

  @override
  String get tagUseThis => 'Usa questo';

  @override
  String get entryMarkConfident => 'Letto dalla foto';

  @override
  String get entryMarkCheck => 'Da controllare';

  @override
  String get entryMarkNotRead => 'Non letto';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Da controllare. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Non letto. $note';
  }

  @override
  String get entryAddDeposit => 'Aggiungi cauzione';

  @override
  String get entryDeposit => 'Cauzione';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'Alla cassa: $total $currency';
  }

  @override
  String get entryPrice => 'Prezzo';

  @override
  String get entryCurrency => 'Valuta';

  @override
  String get entryUnitPrice => 'Prezzo unitario sul cartellino (facoltativo)';

  @override
  String get entryProductName => 'Nome del prodotto';

  @override
  String get entryRequired => 'Obbligatorio';

  @override
  String get entryEnglishName => 'Nome in inglese';

  @override
  String get entryEnglishNameOptional => 'Nome in inglese (facoltativo)';

  @override
  String get entryBrand => 'Marca (facoltativo)';

  @override
  String get entrySize => 'Formato';

  @override
  String get entryUnit => 'Unità';

  @override
  String get entryBadBarcode =>
      'Codice a barre non valido. Controlla le cifre o svuota il campo.';

  @override
  String get entryShopCode =>
      'Questo è un codice interno del negozio, non un codice a barre di prodotto. Scansiona quello sul prodotto.';

  @override
  String get entryUnknownCurrency => 'Codice sconosciuto';

  @override
  String get entryEnterPrice => 'Inserisci il prezzo';

  @override
  String entryNoDecimals(String currency) {
    return '$currency non ha decimali. Scrivi solo cifre.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Scrivi un prezzo con al massimo $decimals decimali',
      one: 'Scrivi un prezzo con al massimo $decimals decimale',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Scrivi la cauzione come stampata';

  @override
  String get entryEnterSize => 'Inserisci il formato';

  @override
  String get entryDigitsOnly =>
      'Scrivi solo cifre, senza separatori delle migliaia';

  @override
  String get entryPickUnit => 'Scegli un’unità';

  @override
  String get entryUnitPriceAsPrinted =>
      'Scrivi il prezzo unitario come stampato';

  @override
  String get camStepStore => 'Scegli il negozio';

  @override
  String get camStepPhotograph => 'Scansiona i cartellini';

  @override
  String get camStepCheck => 'Controlla i prezzi';

  @override
  String get camChooseFromGallery => 'Scegli dalla galleria';

  @override
  String get camCheckLink => 'Controlla →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non inviati',
      one: '$count non inviato',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Impossibile aprire la galleria.';

  @override
  String get camNotAPicture =>
      'Non è stato possibile leggere il file come immagine.';

  @override
  String get camCameraUnavailable =>
      'Impossibile usare la fotocamera. Controlla l’autorizzazione nelle impostazioni.';

  @override
  String get camPhotoFailed => 'Impossibile scattare la foto.';

  @override
  String get camSaveFailed =>
      'Impossibile salvare su questo telefono. Controlla lo spazio libero.';

  @override
  String get camAlreadySent => 'Quella è già stata inviata.';

  @override
  String get camHintPoint =>
      'Inquadra i cartellini dei prezzi e tocca «Scansiona prezzo».';

  @override
  String get camHintShelf =>
      'Un cartellino o un intero scaffale: va bene in entrambi i casi.';

  @override
  String get camHintDone =>
      'Quando hai finito tocca «Fine», poi controlla i prezzi.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galleria';

  @override
  String get camUndoLast => 'Annulla';

  @override
  String get checkTitle => 'Controlla prezzi';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prezzi da controllare',
      one: '$count prezzo da controllare',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ancora in invio.',
      one: '$count ancora in invio.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Conferma non riuscita, trascina giù e riprova:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Conferma non riuscita:\n$names';
  }

  @override
  String get checkNoPrice => 'Nessun prezzo';

  @override
  String get checkNeedsBarcode => 'Serve il codice del prodotto';

  @override
  String get checkBarcodesDiffer => 'Codici diversi';

  @override
  String get checkNeedsLook => 'Da rivedere';

  @override
  String checkProcessingHeading(int count) {
    return 'Non ancora pronte ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Foto scattata alle $time';
  }

  @override
  String get checkPhotoSending =>
      'Invio in corso. Potrai controllare il prezzo più tardi.';

  @override
  String get checkPhotoProcessing =>
      'Elaborazione in corso. Potrai controllare il prezzo più tardi.';

  @override
  String get checkNothing =>
      'Ancora niente da controllare. Le foto vengono lette dopo l’invio; trascina giù per aggiornare.';

  @override
  String checkNeedHeading(int count) {
    return 'Da rivedere ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Prezzo discordante ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Non corrisponde al prezzo unitario dell\'etichetta';

  @override
  String get checkDismissAll => 'Scarta tutto';

  @override
  String checkDismissTitle(int count) {
    return 'Scartare tutto ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Niente di questo è stato registrato. Scartare elimina questi prezzi e le loro foto per sempre.';

  @override
  String checkDismissFailed(String names) {
    return 'Impossibile scartare:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Pronti ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Rivedi $count';
  }

  @override
  String get checkAcceptAll => 'Accetta tutti';

  @override
  String checkAcceptAllCount(int count) {
    return 'Accetta tutti ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Prima vanno rivisti tutti: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Accettati: $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count da rivedere',
      one: '$count da rivedere',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non riusciti',
      one: '$count non riuscito',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accettare $count prezzi?',
      one: 'Accettare $count prezzo?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count restano nell’elenco: $why.',
      one: '$count resta nell’elenco: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Accetta $count';
  }

  @override
  String get checkDiscardTitle => 'Scartare questo prezzo?';

  @override
  String get checkDiscardMessage =>
      'Non è stato registrato. Scartandolo, il prezzo e la sua foto vengono eliminati per sempre.';

  @override
  String get checkFlagNotReady => 'non pronto';

  @override
  String get checkFlagProductBarcode => 'serve il codice del prodotto';

  @override
  String get checkFlagBarcodesDiffer => 'codici diversi';

  @override
  String get checkFlagNoPrice => 'senza prezzo';

  @override
  String get checkFlagNoCurrency => 'senza valuta';

  @override
  String get checkFlagNoName => 'senza nome';

  @override
  String get checkFlagNoSize => 'senza formato';

  @override
  String get checkFlagPrice => 'prezzo da controllare';

  @override
  String get checkFlagCurrency => 'valuta da controllare';

  @override
  String get checkFlagDeposit => 'cauzione da controllare';

  @override
  String get checkFlagSize => 'formato da controllare';

  @override
  String get checkFlagUnit => 'unità da controllare';

  @override
  String get checkFlagName => 'nome da controllare';

  @override
  String get checkFlagSaleDate => 'data dell’offerta da controllare';

  @override
  String get checkFlagReview => 'da controllare';

  @override
  String get historyTitle => 'Cronologia';

  @override
  String get historyFilterToCheck => 'Da controllare';

  @override
  String get historyFilterInProgress => 'In corso';

  @override
  String get historyFilterProblems => 'Problemi';

  @override
  String get historyFilterAll => 'Tutti';

  @override
  String get historyReadFailed => 'Impossibile leggere i tuoi prezzi.';

  @override
  String get historyDiscardMessage =>
      'Non è ancora stato inviato. Scartandolo, il prezzo e la foto vengono eliminati per sempre da questo telefono.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prezzi salvati su questo telefono sono illeggibili.',
      one: '$count prezzo salvato su questo telefono è illeggibile.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Da controllare ($count)';
  }

  @override
  String get historyYourPrices => 'I tuoi prezzi';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemi',
      one: '$count problema',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in corso',
      one: '$count in corso',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Ancora niente qui.';

  @override
  String get historyLoadMore => 'Carica altri';

  @override
  String get historyFilterTooltip => 'Filtra per stato';

  @override
  String get historyLabelPhoto => 'Foto cartellino';

  @override
  String get historyRetryNow => 'Riprova ora';

  @override
  String get netBadSignIn => 'Accesso non riuscito. Riprova tra un minuto.';

  @override
  String get netUnexpectedReply =>
      'Qualcosa è andato storto. Riprova tra un minuto.';

  @override
  String get netTimeout => 'Ci è voluto troppo. Riprova.';

  @override
  String get netUnreachable =>
      'Impossibile collegarsi. Controlla il segnale e riprova.';

  @override
  String get netRequestFailed =>
      'Qualcosa è andato storto. Riprova tra un minuto.';

  @override
  String get netServerProblem =>
      'Qualcosa è andato storto. Riprova tra un minuto.';

  @override
  String get netPhotoMissing => 'Manca la foto di questo prezzo.';

  @override
  String get netUploadFailed => 'Invio non riuscito.';

  @override
  String get netCatalogFailed =>
      'Impossibile aggiornare l’elenco dei prodotti.';

  @override
  String get netLocationOff => 'La geolocalizzazione è disattivata.';

  @override
  String get netLocationNeeded =>
      'Serve l’autorizzazione alla posizione per trovare il negozio in cui ti trovi.';

  @override
  String get netLocationBlocked =>
      'L’autorizzazione alla posizione è bloccata. Consentila nelle impostazioni dell’app.';

  @override
  String get netLocationApproximate =>
      'È consentita solo la posizione approssimativa. Attiva la posizione precisa nelle impostazioni dell’app.';

  @override
  String get netLocationNoFix =>
      'Impossibile rilevare la posizione. Avvicinati a una finestra e riprova.';

  @override
  String get listUnnamedItem => 'Articolo senza nome';

  @override
  String get listLoading => 'Caricamento';

  @override
  String get listRetry => 'Riprova';

  @override
  String get listNavAdd => 'Scansiona';

  @override
  String get listNavProducts => 'Prodotti';

  @override
  String get listNavMe => 'Profilo';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'Come funziona';

  @override
  String get infoStepsHeading => 'Scansionare i prezzi, passo dopo passo';

  @override
  String infoStep1(String scanTab) {
    return 'Apri la scheda «$scanTab» e scegli il negozio in cui ti trovi. Scegli sempre il negozio, così i prezzi finiscono nel posto giusto.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Tocca «$scanTags» e fotografa i cartellini dei prezzi. Scatta quante foto vuoi, poi tocca «$done».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Controlla i prezzi. Tocca «$verify» per vedere un prezzo, oppure «$acceptAll» quando tutti i prezzi si leggono chiaramente.';
  }

  @override
  String get infoTagHeading => 'Un cartellino del prezzo';

  @override
  String get infoTagBody =>
      'Riempi l’inquadratura con il cartellino, così prezzo e codice a barre sono nitidi. I negozi mostrati con il simbolo del codice a barre nell’elenco stampano il codice a barre (UPC) del prodotto sul cartellino. Per questi negozi il cartellino da solo ha tutto il necessario e non serve includere il prodotto. Per gli altri negozi, includi il prodotto in modo che si veda il suo codice.';

  @override
  String get infoShelfHeading => 'Più cartellini dei prezzi';

  @override
  String get infoShelfBody =>
      'Fotografa un intero scaffale in una volta. Ogni cartellino diventa un prezzo a sé. Allontanati finché ci stanno tutti i cartellini e tieni fermo il telefono.';

  @override
  String get infoBarcodeHeading => 'Scansionare un codice a barre';

  @override
  String get infoBarcodeBody =>
      'Serve solo nei negozi senza il simbolo del codice a barre, dove il cartellino non riporta il codice del prodotto. Scansiona quello sulla confezione e tienilo dentro l’inquadratura.';

  @override
  String get infoTipsHeading => 'Da sapere';

  @override
  String get infoTip1 =>
      'Le foto restano sul telefono e vengono inviate quando c’è connessione.';

  @override
  String get infoTip2 => 'I prezzi poco chiari restano a te da controllare.';

  @override
  String get utilUnderMinute => 'meno di 1 min';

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
  String get privacyTitle => 'Privacy e condizioni';

  @override
  String get privacyWhoHeading => 'Chi sei';

  @override
  String get privacyWhoBody =>
      'Non ti chiediamo nome, email o numero di telefono e non c’è nessun account a cui accedere. L’app assegna a ogni installazione un ID casuale, così il server sa quali scansioni provengono dalla stessa app. Reinstallandola se ne crea uno nuovo.';

  @override
  String get privacyKeepHeading => 'Cosa conserviamo';

  @override
  String get privacyKeepBody =>
      'Per ogni scansione: i codici a barre, il prezzo e i dati del prodotto, il negozio, l’ora e il tuo ID casuale. A partire da questi dati il server raggruppa anche le tue scansioni in sessioni, quindi sa in quali negozi quell’ID ha fatto scansioni, e quando. I registri tecnici annotano l’ID a ogni richiesta. Quando un telefono si registra per la prima volta, il server registra anche il suo indirizzo internet, per individuare le registrazioni di massa. L\'indirizzo viene eliminato dopo 30 giorni, o subito quando elimini i tuoi dati.';

  @override
  String get privacyNoAdsHeading => 'Niente pubblicità, niente tracciamento';

  @override
  String get privacyNoAdsBody =>
      'Non c’è pubblicità e non aggiungiamo strumenti di analisi o di tracciamento nostri. L’app non legge mai la tua posizione in background e smette di inviare scansioni quando non è visibile.';

  @override
  String get privacyLocationHeading => 'Posizione';

  @override
  String get privacyLocationBody =>
      'La posizione viene letta solo mentre usi l’app: quando apri la schermata «Scansiona prezzi», avvii una scansione, oppure scegli o aggiungi un negozio. Serve a trovare il negozio in cui ti trovi. Il server riceve la tua posizione per elencare i negozi vicini e, quando aggiungi un negozio, la salva come posizione di quel negozio. Le scansioni vengono salvate con il negozio, non con la tua posizione. Il telefono ricorda i negozi vicini, il punto in cui li hai cercati e l’ultimo negozio che hai scelto, con la tua posizione di quel momento.';

  @override
  String get privacyPhotosHeading => 'Foto';

  @override
  String get privacyPhotosBody =>
      'Una foto viene inviata solo se il prodotto non è già noto o se non hai confermato un prezzo. Il server ne rimuove i dati nascosti, come luogo e ora dello scatto, e la elimina una volta elaborata l\'etichetta. Una pulizia oraria elimina ogni foto più vecchia di un\'ora. Una foto in attesa di invio resta sul telefono finché non viene inviata o la scarti. Perché tu possa controllare un prezzo, il telefono ne conserva anche una copia finché il prezzo non è verificato, scartato o registrato, e per non più di 7 giorni. Per leggere le informazioni dell\'etichetta, il server può inviare la foto a un servizio di IA esterno, che ha le proprie regole di conservazione. Fotografa cartellini e prodotti, non persone.';

  @override
  String get privacyCompaniesHeading => 'Altre aziende';

  @override
  String get privacyCompaniesBody =>
      'I codici a barre e il testo vengono letti sul telefono con ML Kit di Google. Google raccoglie da esso dati diagnostici e di utilizzo, come il modello del telefono e le sue prestazioni, e può inviarli quando l’app è chiusa. Quando aggiungi un negozio viene usata la ricerca indirizzi del tuo telefono, gestita dal suo produttore o da Google. In un Walmart negli Stati Uniti, il telefono può aprire la pagina di un articolo su walmart.com per trovarne il codice a barre. Walmart vede quindi l\'indirizzo internet del telefono, come quando navighi sul suo sito.';

  @override
  String get privacyDeletingHeading => 'Eliminazione dei tuoi dati';

  @override
  String get privacyDeletingBody =>
      '«Elimina i miei dati», nella schermata del profilo, rimuove le tue scansioni, le sessioni e l’ID casuale dal server e da questo telefono. I negozi e i nomi dei prodotti che hai aggiunto restano, senza nulla che indichi chi li ha aggiunti.';

  @override
  String get privacyContactHeading => 'Contatti';

  @override
  String get privacyContactBody =>
      'Domande su questo testo o sui dati conservati sul server: cdavis@nullref.io. Non possiamo cercare le tue scansioni per nome, perché il server non conosce il tuo nome. Usa «Elimina i miei dati» per rimuoverle.';

  @override
  String get privacyTermsHeading => 'Condizioni d’uso';

  @override
  String get privacyTermsBody =>
      'I prezzi che invii possono essere mostrati ad altri e usati in statistiche sui prezzi, senza il tuo ID. Invia solo ciò che hai visto di persona e rispetta le regole del negozio in cui ti trovi. Possiamo rifiutare inserimenti o bloccare un’app che ne invia di falsi o abusivi. I prezzi provengono dagli acquirenti e possono essere errati o non aggiornati, quindi non farvi affidamento.';

  @override
  String get privacyStoreDataHeading => 'Dati sui negozi';

  @override
  String get privacyStoreDataBody =>
      'I nomi e le posizioni dei negozi includono dati di OpenStreetMap, © i contributori di OpenStreetMap, e di Overture Maps.';

  @override
  String get meDeleteTitle => 'Eliminare i tuoi dati?';

  @override
  String get meDeleteMessage =>
      'Scansioni, sessioni, livelli e ID vengono rimossi dal server e le scansioni in attesa su questo telefono vengono scartate. L’operazione non si può annullare.';

  @override
  String get meDeleteConfirm => 'Elimina';

  @override
  String get meDeleted => 'I tuoi dati sono stati eliminati.';

  @override
  String get meChangeIdTitle => 'Cambiare l\'ID del dispositivo?';

  @override
  String get meChangeIdMessage =>
      'È come creare un nuovo account. Ricevi un nuovo ID, mentre scansioni, sessioni e livelli restano con il vecchio ID, che non potrai recuperare. Puoi farlo una volta al giorno.';

  @override
  String get meChangeIdConfirm => 'Cambia ID';

  @override
  String get meIdChanged => 'Ora hai un nuovo ID del dispositivo.';

  @override
  String get meIdChangeLimited =>
      'Puoi cambiare l\'ID una volta al giorno. Riprova più tardi.';

  @override
  String meNothingDeleted(String reason) {
    return 'Non è stato eliminato nulla. $reason';
  }

  @override
  String get meAppBuild => 'Versione app';

  @override
  String get meAppBuildCopied => 'Versione app copiata.';

  @override
  String get meServerBuild => 'Versione server';

  @override
  String get meServerBuildUnknown => 'sconosciuta';

  @override
  String get meServerBuildCopied => 'Versione server copiata.';

  @override
  String get meScansSent => 'Scansioni inviate';

  @override
  String get meToCheck => 'Da controllare';

  @override
  String get meAccepted => 'Accettate';

  @override
  String get meBeingProcessed => 'In elaborazione';

  @override
  String get meDeleteData => 'Elimina i miei dati';

  @override
  String get meHistory => 'Cronologia';

  @override
  String get meAllowUploads => 'Consenti caricamento foto';

  @override
  String get meAllowUploadsDetail =>
      'Disattivato: si possono inviare solo foto scattate con la fotocamera. Attivato: puoi anche scegliere foto dalla galleria.';

  @override
  String get meAdvanced => 'Avanzate';

  @override
  String get meSentCaptures => 'Invii';

  @override
  String get meDetails => 'Dettagli';

  @override
  String get meAnonymous => 'Contributore anonimo';

  @override
  String get meNoName => 'Non vengono memorizzati nome o email.';

  @override
  String get meSignedUp => 'Iscrizione';

  @override
  String get meDifferentProducts => 'Prodotti diversi';

  @override
  String get meDifferentStores => 'Negozi diversi';

  @override
  String get meScansPerSession => 'Scansioni per sessione';

  @override
  String get meTimeScanning => 'Tempo di scansione';

  @override
  String get meWaiting => 'In attesa su questo telefono';

  @override
  String get meDeviceId => 'ID dispositivo';

  @override
  String get sessionTitle => 'Sessioni di scansione';

  @override
  String get lookTitle => 'Aspetto';

  @override
  String get lookTheme => 'Tema';

  @override
  String get lookLight => 'Chiaro';

  @override
  String get lookDark => 'Scuro';

  @override
  String get lookPhone => 'Telefono';

  @override
  String get lookPhoneNote =>
      '«Telefono» segue l’impostazione chiara o scura del telefono.';

  @override
  String get storeSentLater =>
      'Il negozio verrà inviato con il tuo primo prezzo.';

  @override
  String get storeRequired => 'Obbligatorio';

  @override
  String get storeAddTitle => 'Aggiungi un negozio';

  @override
  String get storeReadingAddress => 'Lettura dell’indirizzo';

  @override
  String get storeName => 'Nome del negozio';

  @override
  String get storeChain => 'Catena (facoltativo)';

  @override
  String get storeCity => 'Città o paese';

  @override
  String get storeState => 'Provincia o stato (facoltativo)';

  @override
  String get storeRegion => 'Regione (facoltativo)';

  @override
  String get storeCountry => 'Codice paese';

  @override
  String get storeCountryHelp => 'Due lettere, ad esempio EE o US';

  @override
  String get storeCountryError => 'Due lettere';

  @override
  String get storeAddButton => 'Aggiungi';

  @override
  String get storePositionFailed => 'Impossibile rilevare la posizione.';

  @override
  String get storeLoadFailed => 'Impossibile caricare i negozi.';

  @override
  String storeSeenBefore(String city) {
    return '$city · già visto qui';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · aggiunto su questo telefono';
  }

  @override
  String get storeWithin => 'Entro';

  @override
  String get storeOpenSettings => 'Impostazioni';

  @override
  String get storeFinding => 'Ricerca dei negozi vicini';

  @override
  String storeNoNameMatch(String distance) {
    return 'Nessun negozio con questo nome entro $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Nessun negozio noto entro $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'Qui vicino non c’è nessun negozio delle tue visite precedenti.';

  @override
  String get productReadFailed => 'Impossibile leggere i prodotti.';

  @override
  String get productScan => 'Scansiona un prodotto';

  @override
  String get productUnknown =>
      'Nessuno ha ancora registrato questo prodotto. Scansiona il suo cartellino da «Scansiona» per inserire il primo prezzo.';

  @override
  String get productLookupFailed =>
      'Impossibile cercare il prodotto. Controlla il segnale.';

  @override
  String get productLookingUp => 'Ricerca...';

  @override
  String get productTitle => 'Prodotti';

  @override
  String get productTrends => 'Andamenti';

  @override
  String get productSearch => 'Nome del prodotto o UPC';

  @override
  String get productNoneFound => 'Nessun prodotto trovato.';

  @override
  String get productLoadMore => 'Carica altri';

  @override
  String get productListUpdating =>
      'Aggiornamento dell’elenco prodotti su questo telefono...';

  @override
  String get productListMissing =>
      'L’elenco prodotti non è ancora su questo telefono.';

  @override
  String get productListProgress => 'Aggiornamento dell’elenco prodotti';

  @override
  String productListFailed(String error) {
    return 'Impossibile aggiornare l’elenco prodotti. $error';
  }

  @override
  String get trendReadPricesFailed => 'Impossibile leggere i prezzi.';

  @override
  String get trendReadFailed => 'Impossibile leggere l’andamento dei prezzi.';

  @override
  String get trendTitle => 'Prezzi';

  @override
  String get trendNoPrices =>
      'Ancora nessun prezzo per questo prodotto. Scansiona il suo cartellino da «Scansiona» per inserire il primo.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · prezzo tipico';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency per $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Da $low a $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prezzi',
      one: '$count prezzo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores negozi',
      one: '$stores negozio',
    );
    return '$_temp0 da $_temp1, ultimo: $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Finora solo $count prezzi, quindi valutalo con cautela.',
      one: 'Finora un solo prezzo, quindi potrebbe non essere tipico.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Questi prezzi hanno $days giorni.',
      one: 'Questi prezzi hanno $days giorno.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prezzi',
      one: '$count prezzo',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Per regione (prezzo per $unit)';
  }

  @override
  String get trendWholeCountry => 'Tutto il paese';

  @override
  String get trendNoPricesHere => 'Ancora nessun prezzo qui.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Per un andamento servono prezzi di due mesi diversi. Finora c’è solo $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Prezzo mediano per $unit al mese, da $first a $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prezzi',
      one: '$count prezzo',
    );
    return '$_temp0 · confezione $size $unit';
  }

  @override
  String get trendPackSmaller => 'La confezione si è rimpicciolita.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area nel tempo, per $unit';
  }

  @override
  String get trendMineFailed => 'Impossibile leggere i tuoi prezzi.';

  @override
  String get trendNothingToCompare =>
      'Ancora niente da confrontare. Un prodotto compare qui quando ha prezzi in due mesi diversi.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Variazione mediana del prezzo unitario su $count prodotti che hai scansionato',
      one:
          'Variazione del prezzo unitario del $count prodotto che hai scansionato',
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
    return 'Da $first a $latest $currency per $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return 'Da $first a $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scansioni',
      one: '$count scansione',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scansioni ancora su questo telefono non sono conteggiate.',
      one: '$count scansione ancora su questo telefono non è conteggiata.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Ancora nessuna sessione di scansione.';

  @override
  String get sessionLoadMore => 'Carica altre';

  @override
  String get sentFilterTooltip => 'Filtra per stato';

  @override
  String get sentFilterAll => 'Tutti';

  @override
  String get sentLegend => 'Legenda';

  @override
  String get sentNothing => 'Ancora niente di inviato.';

  @override
  String get sentLoadMore => 'Carica altri';

  @override
  String get scanTitle => 'Scansiona il codice a barre';

  @override
  String get scanBadRead =>
      'Il codice a barre non è stato letto bene. Continua a provare.';

  @override
  String get scanShopCode =>
      'Questo è un codice interno del negozio, non il codice a barre del prodotto.';

  @override
  String get scanHold => 'Tieni il codice a barre dentro il riquadro.';

  @override
  String get scanSkip => 'Salta';

  @override
  String get scanNoCamera =>
      'La fotocamera non è disponibile. Consenti l’accesso nelle impostazioni dell’app.';

  @override
  String get scanTorch => 'Torcia';

  @override
  String get awardNoLevel => 'Ancora nessun livello';

  @override
  String get awardProgressLabel => 'Avanzamento verso il livello successivo';

  @override
  String get awardTop => 'Hai raggiunto il livello massimo.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target scansioni',
      one: '$target scansione',
    );
    return '$scans di $_temp0. Ne mancano $remaining per il livello «$level».';
  }

  @override
  String get awardEarned => 'Ottenuto';

  @override
  String get awardNotEarned => 'Non ancora ottenuto';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scansioni',
      one: '$count scansione',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Guardavetrine';

  @override
  String get awardBargainHunter => 'Cacciatore di offerte';

  @override
  String get awardPriceSleuth => 'Detective dei prezzi';

  @override
  String get awardMarketWatcher => 'Osservatore del mercato';

  @override
  String get awardInflationOracle => 'Oracolo dell’inflazione';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie di $count settimane',
      one: 'Serie di $count settimana',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel =>
      'Avanzamento verso l’obiettivo settimanale';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obiettivo settimanale raggiunto: $count scansioni.',
      one: 'Obiettivo settimanale raggiunto: $count scansione.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal scansioni',
      one: '$goal scansione',
    );
    return '$done di $_temp0 questa settimana.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Build di debug: server $server';
  }

  @override
  String get meServerLocal => 'Locale';

  @override
  String get meServerProduction => 'Produzione';

  @override
  String get meServerAddressInvalid =>
      'L’indirizzo del server in questa build non è valido.';

  @override
  String get meServerAddressInsecure =>
      'Questa build richiede un indirizzo server sicuro (https).';

  @override
  String get serverPhotoPurged =>
      'La foto è stata rimossa prima che potesse essere letta. Inserisci i dati e invia di nuovo.';

  @override
  String get serverGaveUp =>
      'Non è stato possibile leggere questo prezzo. Correggilo e invialo di nuovo.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Il codice sul cartellino appartiene a un altro prodotto.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'In questa catena il codice del cartellino indica già un altro prodotto.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'In questo negozio il codice del cartellino indica già un altro prodotto.';

  @override
  String get serverNoBarcode =>
      'Nessun codice a barre scansionato o letto dalla foto.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Il codice sul cartellino ($tag) e quello sul prodotto ($product) sono diversi. Qual è giusto?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code non è un codice a barre valido.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code non è il codice di un prodotto. Scansiona quello sul prodotto.';
  }

  @override
  String get serverNoPrice => 'Nessun prezzo inserito o letto dal cartellino.';

  @override
  String get serverPriceNotPositive => 'Il prezzo deve essere maggiore di 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Il prezzo digitato $typed è diverso da quello sul cartellino, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Nessuna valuta inserita o letta dal cartellino.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency non è un codice di valuta noto.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'La valuta è $currency, ma i prezzi in questo negozio sono in $local.';
  }

  @override
  String get serverNeedsName => 'Un nuovo prodotto richiede un nome.';

  @override
  String get serverNeedsSize => 'Un nuovo prodotto richiede un formato.';

  @override
  String get serverSizeNotPositive => 'Il formato deve essere maggiore di 0.';

  @override
  String get serverNeedsUnit => 'Un nuovo prodotto richiede un’unità.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'al chilo',
      'litre': 'al litro',
      'piece': 'al pezzo',
      'other': 'per unità',
    });
    return 'È molto diverso dal prezzo abituale di circa $median $currency $_temp0. Controllalo e, se è giusto, invialo di nuovo.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'al chilo',
      'litre': 'al litro',
      'piece': 'al pezzo',
      'other': 'per unità',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'al chilo',
      'litre': 'al litro',
      'piece': 'al pezzo',
      'other': 'per unità',
    });
    return 'Il prezzo unitario sul cartellino è $_temp0, ma il formato è misurato $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'al chilo',
      'litre': 'al litro',
      'piece': 'al pezzo',
      'other': 'per unità',
    });
    return 'Il prezzo diviso per il formato è $actual $_temp0, ma il cartellino indica $printed.';
  }

  @override
  String get meLanguage => 'Lingua';

  @override
  String get camWhere => 'Dove sei?';

  @override
  String get camStripStore => 'Negozio';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Controllo';

  @override
  String get meAutoVerify => 'Verifica automatica';

  @override
  String get meAutoVerifyDetail =>
      'Disattivata: controlli ogni prezzo prima che venga salvato. Attivata: i prezzi letti chiaramente vengono salvati senza chiedere; ciò che non è chiaro ti aspetta.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prezzi salvati',
      one: '$count prezzo salvato',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Aggiornamento necessario';

  @override
  String get updateBody =>
      'Questa versione dell’app è troppo vecchia per funzionare con i prezzi più recenti. Aggiornala.';

  @override
  String get updateButton => 'Aggiorna';

  @override
  String get updateCheckAgain => 'Controlla di nuovo';

  @override
  String get updateOffer => 'È disponibile una versione più recente dell’app.';

  @override
  String get updateLater => 'Più tardi';

  @override
  String get meSimulateOldApp => 'Mostra la schermata di aggiornamento';

  @override
  String get trendsFailed => 'Impossibile caricare le tendenze.';

  @override
  String get trendsIndexTitle => 'Di quanto sono saliti i prezzi?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Mesi confrontati: $months';
  }

  @override
  String get trendsYear => '12 mesi';

  @override
  String get trendsEverything => 'Tutto';

  @override
  String get trendsAllProducts => 'Tutti i prodotti';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Il primo mese vale 100. Tocca la linea per vedere un mese.';

  @override
  String get trendsMoversTitle => 'Maggiori variazioni in un anno';

  @override
  String get trendsRose => 'Aumenti maggiori';

  @override
  String get trendsFell => 'Cali maggiori';

  @override
  String get trendsNoFallers => 'Nessun prezzo è diminuito.';

  @override
  String get trendsShrinkTitle => 'Confezioni più piccole';

  @override
  String trendsShrinkCount(int count) {
    return 'Prodotti rimpiccioliti quest’anno: $count';
  }

  @override
  String get trendsShrinkNone => 'Nessuna confezione ridotta trovata.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Prezzo a scaffale $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change al $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Negozi: $count';
  }

  @override
  String get trendsShowAll => 'Mostra tutto';

  @override
  String get trendsChainsTitle => 'Quali catene costano meno?';

  @override
  String get trendsChainsHint =>
      'Rispetto al prezzo tipico degli stessi prodotti, ultimi 6 mesi.';

  @override
  String trendsCheaper(String size) {
    return '$size più economico';
  }

  @override
  String trendsDearer(String size) {
    return '$size più caro';
  }

  @override
  String get trendsTypical => 'Nella media';

  @override
  String get trendsSalesTitle => 'Quanto spesso è in offerta?';

  @override
  String get trendsNotEnough =>
      'Non ci sono ancora abbastanza prezzi per questo grafico. Aggiungine altri.';

  @override
  String get trendsMine => 'Le mie scansioni';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Prezzi: $prices · Prodotti: $products · Negozi: $stores';
  }

  @override
  String get catDairy => 'Latticini';

  @override
  String get catBakery => 'Panetteria';

  @override
  String get catMeat => 'Carne e pesce';

  @override
  String get catPantry => 'Dispensa';

  @override
  String get catFrozen => 'Surgelati';

  @override
  String get catDrinks => 'Bevande';

  @override
  String get catSnacks => 'Snack';

  @override
  String get catHousehold => 'Casa';

  @override
  String get catPersonal => 'Cura personale';

  @override
  String get catBaby => 'Bimbi e animali';

  @override
  String get catOther => 'Altro';

  @override
  String get meDistanceUnits => 'Unità di distanza';

  @override
  String get meKilometres => 'Chilometri';

  @override
  String get meMiles => 'Miglia';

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
    return 'Tutto fatto. $saved.';
  }

  @override
  String get checkBackToScan => 'Torna alla scansione';

  @override
  String get goalTitle => 'Il nostro obiettivo';

  @override
  String get goalOpenHeading =>
      'Un registro aperto di quanto costano davvero le cose';

  @override
  String get goalOpenBody =>
      'Price Scout esiste per costruire insieme un registro dei prezzi reali sugli scaffali, raccolti da persone come te, un cartellino alla volta. È indipendente da qualsiasi governo o azienda.';

  @override
  String get goalIndependentBody =>
      'I dati ufficiali sull\'inflazione vengono da governi e grandi organizzazioni e possono essere lenti, mediati o difficili da verificare. Pensiamo che tutti debbano poter vedere cosa fanno davvero i prezzi.';

  @override
  String get goalHowHeading => 'Come funziona';

  @override
  String get goalHowBody =>
      'Ogni prezzo che scansioni aggiunge un piccolo pezzo a un quadro comune. Col tempo questi pezzi mostrano come cambia il prezzo dello stesso prodotto, negozio dopo negozio e mese dopo mese.';

  @override
  String get goalAheadHeading => 'Dove vogliamo arrivare';

  @override
  String get goalAheadWorld => 'Raccogliere prezzi in tutto il mondo.';

  @override
  String get goalAheadCompare =>
      'Confrontare i prodotti di una stessa azienda tra regioni e paesi.';

  @override
  String get goalAheadMonitor =>
      'Seguire nel tempo inflazione e sgrammatura, con strumenti che chiunque possa usare.';

  @override
  String get goalClosing =>
      'Vogliamo raccogliere su di te il minor numero possibile di dati. In Privacy trovi esattamente cosa conserviamo.';

  @override
  String get storeTagBarcode =>
      'I cartellini dei prezzi riportano il codice a barre del prodotto';

  @override
  String get detailTitle => 'Dettagli prodotto';

  @override
  String get detailBrand => 'Marca';

  @override
  String get detailBarcode => 'Codice a barre';

  @override
  String get detailShopCode => 'Codice del negozio';

  @override
  String get detailGrade => 'Categoria';

  @override
  String get detailLowest => 'Minimo';

  @override
  String get detailHighest => 'Massimo';

  @override
  String get detailLatest => 'Ultimo prezzo';

  @override
  String get detailStores => 'Negozi';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Circa $price $currency per $size';
  }

  @override
  String get detailRegularOnly =>
      'Prezzi normali degli ultimi 180 giorni. Offerte e prezzi con carta non sono contati.';

  @override
  String detailSince(String change, String month) {
    return '$change da $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Controllati i tuoi ultimi $count prezzi salvati.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Prezzo unitario sull’etichetta: $price';
  }

  @override
  String get storeWhichOne => 'In quale negozio ti trovi?';

  @override
  String get storeNoneOfThese => 'Nessuno di questi';

  @override
  String get offlineBanner =>
      'Nessuna connessione. Le scansioni vengono salvate e inviate più tardi.';

  @override
  String offlineWaiting(int count) {
    return 'In attesa di invio: $count';
  }

  @override
  String get meDebugging => 'Debug';

  @override
  String get meDebuggingDetail =>
      'Strumenti aggiuntivi per analizzare i problemi dell’app.';

  @override
  String get fixSavePhoto => 'Salva la foto sul telefono';

  @override
  String get fixPhotoSaved => 'Foto salvata in Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Impossibile salvare la foto.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency per $size';
  }

  @override
  String get messagesTitle => 'Messaggi';

  @override
  String get messagesIntro =>
      'Scrivici per segnalare un problema o proporre un’idea. Le nostre risposte compaiono qui. L’app cerca le risposte all’avvio e poi una volta all’ora finché è aperta.';

  @override
  String get messagesEmpty => 'Ancora nessun messaggio.';

  @override
  String get messagesHint => 'Il tuo messaggio';

  @override
  String get messagesSend => 'Invia';

  @override
  String get messagesYou => 'Tu';

  @override
  String get messagesNew => 'Nuovo';

  @override
  String get messagesLimited =>
      'Hai inviato molti messaggi oggi. Attendi una risposta.';

  @override
  String get messagesSendFailed =>
      'Il messaggio non è stato inviato. Controlla la connessione e riprova.';

  @override
  String get privacyMessagesHeading => 'Messaggi per noi';

  @override
  String get privacyMessagesBody =>
      'Se ci scrivi dalla schermata Profilo, conserviamo il tuo messaggio e la nostra risposta insieme al tuo ID casuale, per poterti rispondere. Non inserire nel messaggio il tuo nome, i tuoi contatti o nulla di privato. Solo noi possiamo leggerli; non vengono mai mostrati ad altre persone. Li conserviamo finché non elimini i tuoi dati.';
}
