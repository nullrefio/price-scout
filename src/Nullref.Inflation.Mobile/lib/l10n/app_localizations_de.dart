// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonDiscard => 'Verwerfen';

  @override
  String get commonKeep => 'Behalten';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonTryAgain => 'Nochmal';

  @override
  String get commonVerify => 'Bestätigen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonChange => 'Ändern';

  @override
  String get commonGotIt => 'Alles klar';

  @override
  String get commonTakePhoto => 'Preis scannen';

  @override
  String get fixNoTagNumber =>
      'Vom Preisschild wurde keine Barcodenummer gelesen.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Die Nummer $code auf dem Schild ist kein vollständiger Barcode und wird nicht verwendet.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Die Nummer $code auf dem Schild ist eine Nummer des Geschäfts, kein Produktbarcode.';
  }

  @override
  String get fixCouldNotDiscard => 'Verwerfen nicht möglich.';

  @override
  String get fixCouldNotRead => 'Dieser Preis konnte nicht geladen werden.';

  @override
  String get fixScanTitle => 'Produktbarcode scannen';

  @override
  String fixUseShelfCode(String code) {
    return 'Wie auf dem Schild: $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Die Barcodes auf Schild und Produkt sind verschieden. Welcher stimmt?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Schild: $tag\nProdukt: $product';
  }

  @override
  String get fixUseTagCode => 'Code vom Schild nehmen';

  @override
  String get fixUseProductCode => 'Code vom Produkt nehmen';

  @override
  String get fixDecodedFromPhoto => 'Aus dem Foto gelesen';

  @override
  String get fixReadFromDigits => 'Von den gedruckten Ziffern gelesen';

  @override
  String get fixFromTag => 'Vom Preisschild';

  @override
  String get fixCopiedFromShelf => 'Vom Preisschild übernommen';

  @override
  String get fixScannedFromProduct => 'Vom Produkt gescannt';

  @override
  String get fixScanToVerify =>
      'Scanne den Barcode des Produkts, um diesen Preis zu bestätigen.';

  @override
  String get fixAlreadySent => 'Dieser Preis wurde schon gesendet.';

  @override
  String get fixCouldNotSave => 'Speichern nicht möglich.';

  @override
  String get fixTitleVerify => 'Preis bestätigen';

  @override
  String get fixTitleEditBarcodes => 'Barcodes bearbeiten';

  @override
  String fixNextOf(int total, int position) {
    return 'Als Nächstes: $position von $total';
  }

  @override
  String get fixSaveChanges => 'Speichern';

  @override
  String get fixPhotoLabel => 'Foto des Preisschilds';

  @override
  String get fixPhotoError => 'Das Foto kann nicht angezeigt werden.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder prüfen',
      one: '1 Feld prüfen',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Dieser Preis kann nicht mehr geändert werden.';

  @override
  String fixPhotoTaken(String time) {
    return 'Foto aufgenommen: $time';
  }

  @override
  String get fixShelfCodeLabel => 'Barcode auf dem Schild';

  @override
  String get fixProductBarcodeLabel => 'Barcode auf dem Produkt';

  @override
  String get fixBarcodesMatch =>
      'Barcodes von Schild und Packung stimmen überein';

  @override
  String get fixNoProductCode =>
      'Kein Produktbarcode gelesen. Scanne den auf dem Produkt.';

  @override
  String get fixScanProductButton => 'Produktbarcode scannen';

  @override
  String get fixCardLabelPhoto => 'Schildfoto';

  @override
  String get chipWaiting => 'Wartet auf Upload';

  @override
  String get chipUploading => 'Wird hochgeladen';

  @override
  String get chipUploadRefused => 'Upload abgelehnt';

  @override
  String get modelStatusUnknown => 'Unbekannt';

  @override
  String get modelStatusPending => 'In Arbeit';

  @override
  String get modelStatusAccepted => 'Übernommen';

  @override
  String get modelStatusNeedsReview => 'Angaben fehlen';

  @override
  String get modelStatusRejected => 'Abgelehnt';

  @override
  String get modelStatusAwaitingVerification => 'Bitte bestätigen';

  @override
  String get modelPriceTypeUnknown => 'Unbekannt';

  @override
  String get modelPriceTypeRegular => 'Normal';

  @override
  String get modelPriceTypePromotion => 'Aktion';

  @override
  String get modelPriceTypeLoyalty => 'Kundenkarte';

  @override
  String tagSale(String now, String regular) {
    return 'Angebot: $now (normal $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Datum auf dem Schild: $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Aktion: $count für $total (je $each). Einzeln kann der Preis höher sein.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Preis gültig bis $date.';
  }

  @override
  String tagSays(String badge) {
    return 'Auf dem Schild: $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Vielleicht dieser Barcode: $code';
  }

  @override
  String get tagUseThisCode => 'Diesen Barcode verwenden';

  @override
  String get tagDiffers =>
      'Dieser Barcode weicht von der Nummer auf dem Schild ab.';

  @override
  String tagProbably(String name) {
    return 'Wahrscheinlich: $name';
  }

  @override
  String get tagUseThis => 'Verwenden';

  @override
  String get entryMarkConfident => 'Aus dem Foto gelesen';

  @override
  String get entryMarkCheck => 'Prüfen';

  @override
  String get entryMarkNotRead => 'Nicht gelesen';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'Prüfen. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Nicht gelesen. $note';
  }

  @override
  String get entryAddDeposit => 'Pfand ergänzen';

  @override
  String get entryDeposit => 'Pfand';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'An der Kasse: $total $currency';
  }

  @override
  String get entryPrice => 'Preis';

  @override
  String get entryCurrency => 'Währung';

  @override
  String get entryUnitPrice => 'Grundpreis auf dem Schild (optional)';

  @override
  String get entryProductName => 'Produktname';

  @override
  String get entryRequired => 'Pflichtfeld';

  @override
  String get entryEnglishName => 'Englischer Name';

  @override
  String get entryEnglishNameOptional => 'Englischer Name (optional)';

  @override
  String get entryBrand => 'Marke (optional)';

  @override
  String get entrySize => 'Größe';

  @override
  String get entryUnit => 'Einheit';

  @override
  String get entryBadBarcode =>
      'Kein gültiger Barcode. Prüfe die Ziffern oder leere das Feld.';

  @override
  String get entryShopCode =>
      'Das ist ein geschäftseigener Code, kein Produktbarcode. Scanne den auf dem Produkt.';

  @override
  String get entryUnknownCurrency => 'Unbekannter Code';

  @override
  String get entryEnterPrice => 'Preis eingeben';

  @override
  String entryNoDecimals(String currency) {
    return '$currency hat keine Nachkommastellen. Gib nur Ziffern ein.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Preis mit höchstens $decimals Nachkommastellen eingeben',
      one: 'Preis mit höchstens 1 Nachkommastelle eingeben',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Pfand wie gedruckt eingeben';

  @override
  String get entryEnterSize => 'Größe eingeben';

  @override
  String get entryDigitsOnly =>
      'Nur Ziffern eingeben, ohne Tausendertrennzeichen';

  @override
  String get entryPickUnit => 'Einheit wählen';

  @override
  String get entryUnitPriceAsPrinted => 'Grundpreis wie gedruckt eingeben';

  @override
  String get camStepStore => 'Geschäft wählen';

  @override
  String get camStepPhotograph => 'Preisschilder scannen';

  @override
  String get camStepCheck => 'Preise prüfen';

  @override
  String get camChooseFromGallery => 'Aus Galerie wählen';

  @override
  String get camCheckLink => 'Prüfen →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nicht gesendet',
      one: '$count nicht gesendet',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Die Galerie konnte nicht geöffnet werden.';

  @override
  String get camNotAPicture =>
      'Diese Datei konnte nicht als Bild gelesen werden.';

  @override
  String get camCameraUnavailable =>
      'Kamera nicht nutzbar. Prüfe die Berechtigung in den Einstellungen.';

  @override
  String get camPhotoFailed => 'Foto konnte nicht aufgenommen werden.';

  @override
  String get camSaveFailed =>
      'Speichern auf diesem Handy nicht möglich. Prüfe den freien Speicher.';

  @override
  String get camAlreadySent => 'Das wurde schon gesendet.';

  @override
  String get camHintPoint =>
      'Auf die Preisschilder richten und „Preis scannen“ tippen.';

  @override
  String get camHintShelf => 'Ein Schild oder ein ganzes Regal, beides geht.';

  @override
  String get camHintDone =>
      'Zum Schluss „Fertig“ tippen und die Preise prüfen.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos',
      one: '1 Foto',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerie';

  @override
  String get camUndoLast => 'Rückgängig';

  @override
  String get checkTitle => 'Preise prüfen';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Preise zu prüfen',
      one: '1 Preis zu prüfen',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count werden noch gesendet.',
      one: '$count wird noch gesendet.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Bestätigen fehlgeschlagen, zum Wiederholen nach unten ziehen:\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Bestätigen fehlgeschlagen:\n$names';
  }

  @override
  String get checkNoPrice => 'Kein Preis';

  @override
  String get checkNeedsBarcode => 'Produktbarcode fehlt';

  @override
  String get checkBarcodesDiffer => 'Barcodes weichen ab';

  @override
  String get checkNeedsLook => 'Bitte ansehen';

  @override
  String checkProcessingHeading(int count) {
    return 'Noch nicht bereit ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Foto um $time aufgenommen';
  }

  @override
  String get checkPhotoSending =>
      'Wird gesendet. Den Preis kannst du später prüfen.';

  @override
  String get checkPhotoProcessing =>
      'Wird verarbeitet. Den Preis kannst du später prüfen.';

  @override
  String get checkNothing =>
      'Noch nichts zu prüfen. Fotos werden nach dem Senden gelesen; zieh nach unten, um neu zu laden.';

  @override
  String checkNeedHeading(int count) {
    return 'Bitte ansehen ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Preisabweichung ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Passt nicht zum Grundpreis auf dem Etikett';

  @override
  String get checkDismissAll => 'Alle verwerfen';

  @override
  String checkDismissTitle(int count) {
    return 'Alle verwerfen ($count)?';
  }

  @override
  String get checkDismissMessage =>
      'Nichts davon wurde gespeichert. Beim Verwerfen werden diese Preise und ihre Fotos endgültig gelöscht.';

  @override
  String checkDismissFailed(String names) {
    return 'Konnte nicht verworfen werden:\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Bereit ($count)';
  }

  @override
  String checkLookAt(int count) {
    return '$count ansehen';
  }

  @override
  String get checkAcceptAll => 'Alle übernehmen';

  @override
  String checkAcceptAllCount(int count) {
    return 'Alle übernehmen ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Bitte erst jeden einzeln ansehen: $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return '$count übernommen';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bitte ansehen',
      one: '$count bitte ansehen',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fehlgeschlagen',
      one: '$count fehlgeschlagen',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Preise übernehmen?',
      one: '1 Preis übernehmen?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bleiben in der Liste: $why.',
      one: '$count bleibt in der Liste: $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return '$count übernehmen';
  }

  @override
  String get checkDiscardTitle => 'Preis verwerfen?';

  @override
  String get checkDiscardMessage =>
      'Er wurde nicht erfasst. Beim Verwerfen werden er und sein Foto endgültig gelöscht.';

  @override
  String get checkFlagNotReady => 'nicht bereit';

  @override
  String get checkFlagProductBarcode => 'Produktbarcode nötig';

  @override
  String get checkFlagBarcodesDiffer => 'Barcodes weichen ab';

  @override
  String get checkFlagNoPrice => 'kein Preis';

  @override
  String get checkFlagNoCurrency => 'keine Währung';

  @override
  String get checkFlagNoName => 'kein Name';

  @override
  String get checkFlagNoSize => 'keine Größe';

  @override
  String get checkFlagPrice => 'Preis prüfen';

  @override
  String get checkFlagCurrency => 'Währung prüfen';

  @override
  String get checkFlagDeposit => 'Pfand prüfen';

  @override
  String get checkFlagSize => 'Größe prüfen';

  @override
  String get checkFlagUnit => 'Einheit prüfen';

  @override
  String get checkFlagName => 'Name prüfen';

  @override
  String get checkFlagSaleDate => 'Aktionsdatum prüfen';

  @override
  String get checkFlagReview => 'bitte prüfen';

  @override
  String get historyTitle => 'Verlauf';

  @override
  String get historyFilterToCheck => 'Zu prüfen';

  @override
  String get historyFilterInProgress => 'In Arbeit';

  @override
  String get historyFilterProblems => 'Probleme';

  @override
  String get historyFilterAll => 'Alle';

  @override
  String get historyReadFailed => 'Deine Preise konnten nicht gelesen werden.';

  @override
  String get historyDiscardMessage =>
      'Er wurde noch nicht gesendet. Verwerfen löscht ihn und sein Foto endgültig von diesem Handy.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count gespeicherte Preise auf diesem Handy konnten nicht gelesen werden.',
      one:
          '$count gespeicherter Preis auf diesem Handy konnte nicht gelesen werden.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'Zu prüfen ($count)';
  }

  @override
  String get historyYourPrices => 'Deine Preise';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Probleme',
      one: '1 Problem',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in Arbeit',
      one: '$count in Arbeit',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Noch nichts hier.';

  @override
  String get historyLoadMore => 'Mehr laden';

  @override
  String get historyFilterTooltip => 'Nach Status filtern';

  @override
  String get historyLabelPhoto => 'Schildfoto';

  @override
  String get historyRetryNow => 'Jetzt senden';

  @override
  String get netBadSignIn =>
      'Anmeldung fehlgeschlagen. Versuche es in einer Minute erneut.';

  @override
  String get netUnexpectedReply =>
      'Etwas ist schiefgelaufen. Versuche es in einer Minute erneut.';

  @override
  String get netTimeout => 'Das hat zu lange gedauert. Versuche es erneut.';

  @override
  String get netUnreachable =>
      'Keine Verbindung. Prüfe den Empfang und versuche es erneut.';

  @override
  String get netRequestFailed =>
      'Etwas ist schiefgelaufen. Versuche es in einer Minute erneut.';

  @override
  String get netServerProblem =>
      'Etwas ist schiefgelaufen. Versuche es in einer Minute erneut.';

  @override
  String get netPhotoMissing => 'Das Foto zu diesem Preis fehlt.';

  @override
  String get netUploadFailed => 'Das Hochladen ist fehlgeschlagen.';

  @override
  String get netCatalogFailed =>
      'Die Produktliste konnte nicht aktualisiert werden.';

  @override
  String get netLocationOff => 'Der Standort ist ausgeschaltet.';

  @override
  String get netLocationNeeded =>
      'Um dein Geschäft zu finden, ist die Standortberechtigung nötig.';

  @override
  String get netLocationBlocked =>
      'Die Standortberechtigung ist blockiert. Erlaube sie in den App-Einstellungen.';

  @override
  String get netLocationApproximate =>
      'Nur der ungefähre Standort ist erlaubt. Aktiviere den genauen Standort in den App-Einstellungen.';

  @override
  String get netLocationNoFix =>
      'Deine Position konnte nicht ermittelt werden. Geh näher ans Fenster und versuch es erneut.';

  @override
  String get listUnnamedItem => 'Ohne Namen';

  @override
  String get listLoading => 'Wird geladen';

  @override
  String get listRetry => 'Nochmal';

  @override
  String get listNavAdd => 'Scannen';

  @override
  String get listNavProducts => 'Produkte';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Info';

  @override
  String get infoTitle => 'So funktioniert es';

  @override
  String get infoStepsHeading => 'Preise scannen, Schritt für Schritt';

  @override
  String infoStep1(String scanTab) {
    return 'Öffnen Sie den Tab „$scanTab“ und wählen Sie das Geschäft, in dem Sie sind. Wählen Sie immer das Geschäft, damit die Preise dem richtigen Laden zugeordnet werden.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Tippen Sie auf „$scanTags“ und fotografieren Sie die Preisschilder. Machen Sie so viele Fotos, wie Sie möchten, und tippen Sie dann auf „$done“.';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Prüfen Sie die Preise. Tippen Sie auf „$verify“, um sich einen Preis anzusehen, oder auf „$acceptAll“, wenn alle Preise klar lesbar sind.';
  }

  @override
  String get infoTagHeading => 'Ein Preisschild';

  @override
  String get infoTagBody =>
      'Füllen Sie den Bildausschnitt mit dem Schild, damit Preis und Barcode scharf sind. Geschäfte, die in der Geschäftsliste mit dem Barcode-Symbol angezeigt werden, drucken den Barcode (UPC) des Produkts auf das Preisschild. Dort enthält das Schild allein alles Nötige, das Produkt muss nicht mit ins Bild. Bei anderen Geschäften nehmen Sie das Produkt mit auf, damit auch dessen Barcode zu sehen ist.';

  @override
  String get infoShelfHeading => 'Mehrere Preisschilder';

  @override
  String get infoShelfBody =>
      'Fotografieren Sie ein ganzes Regal auf einmal. Jedes Schild wird zu einem eigenen Preis. Gehen Sie so weit zurück, dass alle Schilder passen, und halten Sie das Handy ruhig.';

  @override
  String get infoBarcodeHeading => 'Einen Barcode scannen';

  @override
  String get infoBarcodeBody =>
      'Nur nötig in Geschäften ohne Barcode-Symbol, wo das Preisschild keinen Produkt-Barcode trägt. Scannen Sie den Barcode auf der Verpackung und halten Sie ihn in den Rahmen.';

  @override
  String get infoTipsHeading => 'Gut zu wissen';

  @override
  String get infoTip1 =>
      'Fotos bleiben auf Ihrem Handy und werden gesendet, sobald eine Verbindung besteht.';

  @override
  String get infoTip2 => 'Unklare Preise bleiben zur Ansicht für Sie liegen.';

  @override
  String get utilUnderMinute => 'unter 1 Min.';

  @override
  String utilMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String utilHours(int hours) {
    return '$hours Std.';
  }

  @override
  String utilHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get privacyTitle => 'Datenschutz und Bedingungen';

  @override
  String get privacyWhoHeading => 'Wer du bist';

  @override
  String get privacyWhoBody =>
      'Wir fragen weder nach deinem Namen noch nach E-Mail-Adresse oder Telefonnummer, und es gibt kein Konto zum Anmelden. Die App gibt jeder Installation eine zufällige ID, damit der Server weiß, welche Scans von derselben App stammen. Bei einer Neuinstallation entsteht eine neue.';

  @override
  String get privacyKeepHeading => 'Was wir speichern';

  @override
  String get privacyKeepBody =>
      'Zu jedem Scan: die Barcodes, Preis- und Produktangaben, das Geschäft, die Uhrzeit und deine zufällige ID. Daraus fasst der Server deine Scans auch zu Sitzungen zusammen, er weiß also, in welchen Geschäften diese ID gescannt hat und wann. Technische Protokolle halten die ID bei jeder Anfrage fest. Wenn sich ein Telefon zum ersten Mal registriert, speichert der Server auch dessen Internetadresse, um Massenanmeldungen zu erkennen. Die Adresse wird nach 30 Tagen gelöscht, oder sofort, wenn du deine Daten löschst.';

  @override
  String get privacyNoAdsHeading => 'Keine Werbung, kein Tracking';

  @override
  String get privacyNoAdsBody =>
      'Es gibt keine Werbung, und wir fügen keine eigenen Analyse- oder Tracking-Funktionen hinzu. Die App liest deinen Standort nie im Hintergrund, und sie sendet keine Scans, während sie nicht sichtbar ist.';

  @override
  String get privacyLocationHeading => 'Standort';

  @override
  String get privacyLocationBody =>
      'Der Standort wird nur gelesen, während du die App nutzt: wenn du den Bildschirm „Scannen“ öffnest, einen Scan startest oder ein Geschäft auswählst oder hinzufügst. Er dient dazu, das Geschäft zu finden, in dem du bist. Der Server erhält deine Position, um Geschäfte in der Nähe aufzulisten, und wenn du ein Geschäft hinzufügst, wird sie als Standort dieses Geschäfts gespeichert. Scans werden mit dem Geschäft gespeichert, nicht mit deiner Position. Das Handy merkt sich Geschäfte in der Nähe, wo du nach ihnen gesucht hast, und das zuletzt gewählte Geschäft samt deiner damaligen Position.';

  @override
  String get privacyPhotosHeading => 'Fotos';

  @override
  String get privacyPhotosBody =>
      'Ein Foto wird nur gesendet, wenn das Produkt noch nicht bekannt ist oder Sie keinen Preis bestätigt haben. Der Server entfernt verborgene Angaben wie Ort und Zeit der Aufnahme und löscht das Foto, sobald das Etikett verarbeitet ist. Eine stündliche Bereinigung löscht jedes Foto, das älter als eine Stunde ist. Ein noch nicht gesendetes Foto bleibt auf Ihrem Telefon, bis es gesendet wird oder Sie es verwerfen. Damit Sie einen Preis damit vergleichen können, behält Ihr Telefon außerdem eine Kopie, bis der Preis geprüft, verworfen oder erfasst ist, höchstens 7 Tage. Um die Angaben vom Etikett zu lesen, kann der Server das Foto an einen externen KI-Dienst senden, der eigene Speicherregeln hat. Fotografieren Sie Preisschilder und Produkte, keine Menschen.';

  @override
  String get privacyCompaniesHeading => 'Andere Unternehmen';

  @override
  String get privacyCompaniesBody =>
      'Barcodes und Text werden auf deinem Handy mit ML Kit von Google gelesen. Google erhebt damit Diagnose- und Nutzungsdaten, etwa dein Handymodell und wie gut es funktioniert hat, und kann sie senden, wenn die App geschlossen ist. Wenn du ein Geschäft hinzufügst, wird die Adresssuche deines Handys genutzt, die vom Hersteller oder von Google betrieben wird. In einem Walmart in den USA kann dein Telefon die Artikelseite auf walmart.com öffnen, um den Barcode zu finden. Walmart sieht dann die Internetadresse deines Telefons, so wie beim Surfen auf der Website.';

  @override
  String get privacyDeletingHeading => 'Deine Daten löschen';

  @override
  String get privacyDeletingBody =>
      '„Meine Daten löschen“ auf dem Profilbildschirm entfernt deine Scans, Sitzungen und zufällige ID vom Server und von diesem Handy. Von dir hinzugefügte Geschäfte und Produktnamen bleiben erhalten, ohne jeden Hinweis darauf, wer sie hinzugefügt hat.';

  @override
  String get privacyContactHeading => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Fragen zu diesem Text oder zu Daten auf dem Server: cdavis@nullref.io. Wir können deine Scans nicht nach Namen suchen, weil der Server deinen Namen nicht kennt. Nutze „Meine Daten löschen“, um sie zu entfernen.';

  @override
  String get privacyTermsHeading => 'Nutzungsbedingungen';

  @override
  String get privacyTermsBody =>
      'Von dir gesendete Preise können anderen angezeigt und in Preisstatistiken verwendet werden, ohne deine ID. Sende nur, was du selbst gesehen hast, und befolge die Regeln des Geschäfts, in dem du bist. Wir können Einträge ablehnen oder eine App sperren, die falsche oder missbräuchliche Einträge sendet. Die Preise stammen von Kunden und können falsch oder veraltet sein, verlass dich also nicht darauf.';

  @override
  String get privacyStoreDataHeading => 'Geschäftsdaten';

  @override
  String get privacyStoreDataBody =>
      'Namen und Standorte der Geschäfte enthalten Daten von OpenStreetMap, © OpenStreetMap-Mitwirkende, und von Overture Maps.';

  @override
  String get meDeleteTitle => 'Daten löschen?';

  @override
  String get meDeleteMessage =>
      'Deine Scans, Sitzungen, Level und ID werden vom Server entfernt, und auf diesem Handy wartende Scans werden verworfen. Das lässt sich nicht rückgängig machen.';

  @override
  String get meDeleteConfirm => 'Löschen';

  @override
  String get meDeleted => 'Deine Daten wurden gelöscht.';

  @override
  String get meChangeIdTitle => 'Geräte-ID ändern?';

  @override
  String get meChangeIdMessage =>
      'Das ist dasselbe wie ein neues Konto anzulegen. Sie erhalten eine neue ID, und Ihre Scans, Sitzungen und Stufen bleiben bei der alten ID, die Sie nicht zurückerhalten. Das ist einmal pro Tag möglich.';

  @override
  String get meChangeIdConfirm => 'ID ändern';

  @override
  String get meIdChanged => 'Sie haben jetzt eine neue Geräte-ID.';

  @override
  String get meIdChangeLimited =>
      'Die ID kann einmal pro Tag geändert werden. Versuchen Sie es später erneut.';

  @override
  String meNothingDeleted(String reason) {
    return 'Es wurde nichts gelöscht. $reason';
  }

  @override
  String get meAppBuild => 'App-Build';

  @override
  String get meAppBuildCopied => 'App-Build kopiert.';

  @override
  String get meServerBuild => 'Server-Build';

  @override
  String get meServerBuildUnknown => 'unbekannt';

  @override
  String get meServerBuildCopied => 'Server-Build kopiert.';

  @override
  String get meScansSent => 'Gesendete Scans';

  @override
  String get meToCheck => 'Zu prüfen';

  @override
  String get meAccepted => 'Übernommen';

  @override
  String get meBeingProcessed => 'In Arbeit';

  @override
  String get meDeleteData => 'Meine Daten löschen';

  @override
  String get meHistory => 'Verlauf';

  @override
  String get meAllowUploads => 'Foto-Upload erlauben';

  @override
  String get meAllowUploadsDetail =>
      'Aus: Nur mit der Kamera aufgenommene Fotos können gesendet werden. Ein: Du kannst auch Fotos aus deiner Galerie wählen.';

  @override
  String get meAdvanced => 'Erweitert';

  @override
  String get meSentCaptures => 'Gesendete Aufnahmen';

  @override
  String get meDetails => 'Details';

  @override
  String get meAnonymous => 'Anonym dabei';

  @override
  String get meNoName => 'Weder Name noch E-Mail-Adresse werden gespeichert.';

  @override
  String get meSignedUp => 'Dabei seit';

  @override
  String get meDifferentProducts => 'Verschiedene Produkte';

  @override
  String get meDifferentStores => 'Verschiedene Geschäfte';

  @override
  String get meScansPerSession => 'Scans pro Sitzung';

  @override
  String get meTimeScanning => 'Zeit beim Scannen';

  @override
  String get meWaiting => 'Wartet auf diesem Handy';

  @override
  String get meDeviceId => 'Geräte-ID';

  @override
  String get sessionTitle => 'Scan-Sitzungen';

  @override
  String get lookTitle => 'Darstellung';

  @override
  String get lookTheme => 'Design';

  @override
  String get lookLight => 'Hell';

  @override
  String get lookDark => 'Dunkel';

  @override
  String get lookPhone => 'Handy';

  @override
  String get lookPhoneNote =>
      '„Handy“ folgt der Hell- oder Dunkel-Einstellung des Handys.';

  @override
  String get storeSentLater =>
      'Das Geschäft wird mit deinem ersten Preis gesendet.';

  @override
  String get storeRequired => 'Pflichtfeld';

  @override
  String get storeAddTitle => 'Geschäft hinzufügen';

  @override
  String get storeReadingAddress => 'Adresse wird gelesen';

  @override
  String get storeName => 'Name des Geschäfts';

  @override
  String get storeChain => 'Kette (optional)';

  @override
  String get storeCity => 'Ort oder Stadt';

  @override
  String get storeState => 'Bundesland oder Kreis (optional)';

  @override
  String get storeRegion => 'Region (optional)';

  @override
  String get storeCountry => 'Ländercode';

  @override
  String get storeCountryHelp => 'Zwei Buchstaben, z. B. EE oder US';

  @override
  String get storeCountryError => 'Zwei Buchstaben';

  @override
  String get storeAddButton => 'Hinzufügen';

  @override
  String get storePositionFailed =>
      'Deine Position konnte nicht ermittelt werden.';

  @override
  String get storeLoadFailed => 'Geschäfte konnten nicht geladen werden.';

  @override
  String storeSeenBefore(String city) {
    return '$city · schon hier gewesen';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · auf diesem Handy hinzugefügt';
  }

  @override
  String get storeWithin => 'Umkreis';

  @override
  String get storeOpenSettings => 'Einstellungen öffnen';

  @override
  String get storeFinding => 'Geschäfte in deiner Nähe werden gesucht';

  @override
  String storeNoNameMatch(String distance) {
    return 'Kein Geschäft mit diesem Namen im Umkreis von $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Im Umkreis von $distance ist kein Geschäft bekannt.';
  }

  @override
  String get storeNoneRemembered =>
      'Kein Geschäft aus früheren Besuchen ist in der Nähe.';

  @override
  String get productReadFailed => 'Die Produkte konnten nicht gelesen werden.';

  @override
  String get productScan => 'Produkt scannen';

  @override
  String get productUnknown =>
      'Dieses Produkt hat noch niemand erfasst. Scanne sein Preisschild unter „Scannen“, um den ersten Preis hinzuzufügen.';

  @override
  String get productLookupFailed =>
      'Produkt konnte nicht gesucht werden. Prüfe deinen Empfang.';

  @override
  String get productLookingUp => 'Suche...';

  @override
  String get productTitle => 'Produkte';

  @override
  String get productTrends => 'Trends';

  @override
  String get productSearch => 'Produktname oder UPC';

  @override
  String get productNoneFound => 'Keine Produkte gefunden.';

  @override
  String get productLoadMore => 'Mehr laden';

  @override
  String get productListUpdating =>
      'Die Produktliste auf diesem Handy wird aktualisiert...';

  @override
  String get productListMissing =>
      'Die Produktliste ist noch nicht auf diesem Handy.';

  @override
  String get productListProgress => 'Produktliste wird aktualisiert';

  @override
  String productListFailed(String error) {
    return 'Die Produktliste konnte nicht aktualisiert werden. $error';
  }

  @override
  String get trendReadPricesFailed =>
      'Die Preise konnten nicht gelesen werden.';

  @override
  String get trendReadFailed => 'Der Preistrend konnte nicht gelesen werden.';

  @override
  String get trendTitle => 'Preise';

  @override
  String get trendNoPrices =>
      'Für dieses Produkt sind noch keine Preise erfasst. Scanne sein Preisschild unter „Scannen“, um den ersten hinzuzufügen.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · typischer Preis';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency pro $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'Von $low bis $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Preise',
      one: '1 Preis',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores Geschäften',
      one: '1 Geschäft',
    );
    return '$_temp0 aus $_temp1, zuletzt $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bisher nur $count Preise, also mit Vorsicht genießen.',
      one: 'Bisher nur ein Preis, er ist vielleicht nicht typisch.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Diese Preise sind $days Tage alt.',
      one: 'Diese Preise sind 1 Tag alt.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Preise',
      one: '1 Preis',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Nach Region, pro $unit';
  }

  @override
  String get trendWholeCountry => 'Ganzes Land';

  @override
  String get trendNoPricesHere => 'Hier gibt es noch keine Preise.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Für einen Trend braucht es Preise aus zwei verschiedenen Monaten. Bisher gibt es nur $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Medianpreis pro $unit je Monat, von $first bis $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Preise',
      one: '1 Preis',
    );
    return '$_temp0 · Packung $size $unit';
  }

  @override
  String get trendPackSmaller => 'Die Packung ist kleiner geworden.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area im Zeitverlauf, pro $unit';
  }

  @override
  String get trendMineFailed => 'Deine Preise konnten nicht gelesen werden.';

  @override
  String get trendNothingToCompare =>
      'Noch nichts zu vergleichen. Ein Produkt erscheint hier, sobald es Preise aus zwei verschiedenen Monaten hat.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mittlere Änderung des Grundpreises über $count von dir gescannte Produkte',
      one: 'Änderung des Grundpreises beim 1 Produkt, das du gescannt hast',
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
    return '$first bis $latest $currency pro $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return '$first bis $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Scans',
      one: '1 Scan',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Scans auf diesem Handy sind noch nicht mitgezählt.',
      one: '$count Scan auf diesem Handy ist noch nicht mitgezählt.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Noch keine Scan-Sitzungen.';

  @override
  String get sessionLoadMore => 'Mehr laden';

  @override
  String get sentFilterTooltip => 'Nach Status filtern';

  @override
  String get sentFilterAll => 'Alle';

  @override
  String get sentLegend => 'Legende';

  @override
  String get sentNothing => 'Noch nichts gesendet.';

  @override
  String get sentLoadMore => 'Mehr laden';

  @override
  String get scanTitle => 'Barcode scannen';

  @override
  String get scanBadRead =>
      'Der Barcode wurde nicht richtig gelesen. Versuch es weiter.';

  @override
  String get scanShopCode =>
      'Das ist ein geschäftseigener Code, nicht der Produktbarcode.';

  @override
  String get scanHold => 'Halte den Barcode in den Rahmen.';

  @override
  String get scanSkip => 'Überspringen';

  @override
  String get scanNoCamera =>
      'Die Kamera ist nicht verfügbar. Erlaube den Kamerazugriff in den App-Einstellungen.';

  @override
  String get scanTorch => 'Taschenlampe';

  @override
  String get awardNoLevel => 'Noch kein Level';

  @override
  String get awardProgressLabel => 'Fortschritt zum nächsten Level';

  @override
  String get awardTop => 'Du hast das höchste Level erreicht.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target Scans',
      one: '1 Scan',
    );
    return '$scans von $_temp0. Noch $remaining bis $level.';
  }

  @override
  String get awardEarned => 'Erreicht';

  @override
  String get awardNotEarned => 'Noch nicht erreicht';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Scans',
      one: '1 Scan',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Schaufensterbummler';

  @override
  String get awardBargainHunter => 'Schnäppchenjäger';

  @override
  String get awardPriceSleuth => 'Preisdetektiv';

  @override
  String get awardMarketWatcher => 'Marktbeobachter';

  @override
  String get awardInflationOracle => 'Inflationsorakel';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen in Folge',
      one: '1 Woche in Folge',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel => 'Fortschritt zum Wochenziel';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wochenziel erreicht: $count Scans.',
      one: 'Wochenziel erreicht: 1 Scan.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal Scans',
      one: '1 Scan',
    );
    return '$done von $_temp0 diese Woche.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Debug-Build: Server $server';
  }

  @override
  String get meServerLocal => 'Lokal';

  @override
  String get meServerProduction => 'Produktion';

  @override
  String get meServerAddressInvalid =>
      'Die Serveradresse in diesem Build ist ungültig.';

  @override
  String get meServerAddressInsecure =>
      'Dieser Build braucht eine sichere (https) Serveradresse.';

  @override
  String get serverPhotoPurged =>
      'Das Foto wurde entfernt, bevor es gelesen werden konnte. Gib die Angaben ein und sende es erneut.';

  @override
  String get serverGaveUp =>
      'Dieser Preis konnte nicht gelesen werden. Korrigiere ihn und sende ihn erneut.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Der Barcode auf dem Schild gehört zu einem anderen Produkt.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'In dieser Kette steht der Barcode vom Schild schon für ein anderes Produkt.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'In diesem Geschäft steht der Barcode vom Schild schon für ein anderes Produkt.';

  @override
  String get serverNoBarcode =>
      'Es wurde kein Barcode gescannt oder aus dem Foto gelesen.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Der Barcode auf dem Schild ($tag) und auf dem Produkt ($product) sind verschieden. Welcher stimmt?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code ist kein gültiger Barcode.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code ist kein Produktbarcode. Scanne den auf dem Produkt.';
  }

  @override
  String get serverNoPrice =>
      'Es wurde kein Preis eingegeben oder vom Preisschild gelesen.';

  @override
  String get serverPriceNotPositive => 'Der Preis muss größer als 0 sein.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Der eingegebene Preis $typed weicht vom Preis auf dem Schild ab: $label.';
  }

  @override
  String get serverNoCurrency =>
      'Es wurde keine Währung eingegeben oder vom Preisschild gelesen.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency ist kein bekannter Währungscode.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'Die Währung ist $currency, aber die Preise in diesem Geschäft sind in $local.';
  }

  @override
  String get serverNeedsName => 'Ein neues Produkt braucht einen Namen.';

  @override
  String get serverNeedsSize => 'Ein neues Produkt braucht eine Größe.';

  @override
  String get serverSizeNotPositive => 'Die Größe muss größer als 0 sein.';

  @override
  String get serverNeedsUnit => 'Ein neues Produkt braucht eine Einheit.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'pro Kilogramm',
      'litre': 'pro Liter',
      'piece': 'pro Stück',
      'other': 'pro Einheit',
    });
    return 'Das weicht stark vom üblichen Preis von etwa $median $currency $_temp0 ab. Prüfe es und sende es erneut, wenn es stimmt.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'pro Kilogramm',
      'litre': 'pro Liter',
      'piece': 'pro Stück',
      'other': 'pro Einheit',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'in Kilogramm',
      'litre': 'in Litern',
      'piece': 'in Stück',
      'other': 'in einer anderen Einheit',
    });
    return 'Der Grundpreis auf dem Schild gilt $_temp0, die Größe ist aber $_temp1 angegeben.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'pro Kilogramm',
      'litre': 'pro Liter',
      'piece': 'pro Stück',
      'other': 'pro Einheit',
    });
    return 'Preis geteilt durch Größe ergibt $actual $_temp0, auf dem Schild steht aber $printed.';
  }

  @override
  String get meLanguage => 'Sprache';

  @override
  String get camWhere => 'Wo bist du?';

  @override
  String get camStripStore => 'Geschäft';

  @override
  String get camStripPhoto => 'Foto';

  @override
  String get camStripCheck => 'Prüfen';

  @override
  String get meAutoVerify => 'Automatisch bestätigen';

  @override
  String get meAutoVerifyDetail =>
      'Aus: Du prüfst jeden Preis, bevor er gespeichert wird. An: Klar gelesene Preise werden ohne Rückfrage gespeichert; alles Unklare wartet weiter auf dich.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Preise gespeichert',
      one: '$count Preis gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Update erforderlich';

  @override
  String get updateBody =>
      'Diese Version der App ist zu alt für die neuesten Preise. Bitte aktualisiere sie.';

  @override
  String get updateButton => 'Aktualisieren';

  @override
  String get updateCheckAgain => 'Erneut prüfen';

  @override
  String get updateOffer => 'Eine neuere Version der App ist verfügbar.';

  @override
  String get updateLater => 'Später';

  @override
  String get meSimulateOldApp => 'Update-Bildschirm anzeigen';

  @override
  String get trendsFailed => 'Trends konnten nicht geladen werden.';

  @override
  String get trendsIndexTitle => 'Wie stark sind die Preise gestiegen?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Verglichene Monate: $months';
  }

  @override
  String get trendsYear => '12 Monate';

  @override
  String get trendsEverything => 'Alle';

  @override
  String get trendsAllProducts => 'Alle Produkte';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Der erste Monat ist 100. Tippen Sie auf die Linie, um einen Monat zu sehen.';

  @override
  String get trendsMoversTitle => 'Größte Änderungen in einem Jahr';

  @override
  String get trendsRose => 'Am stärksten gestiegen';

  @override
  String get trendsFell => 'Am stärksten gefallen';

  @override
  String get trendsNoFallers => 'Kein Preis ist gesunken.';

  @override
  String get trendsShrinkTitle => 'Kleinere Packungen';

  @override
  String trendsShrinkCount(int count) {
    return 'Dieses Jahr kleiner gewordene Produkte: $count';
  }

  @override
  String get trendsShrinkNone => 'Keine kleineren Packungen gefunden.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Regalpreis $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change je $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Geschäfte: $count';
  }

  @override
  String get trendsShowAll => 'Alle anzeigen';

  @override
  String get trendsChainsTitle => 'Welche Ketten sind günstiger?';

  @override
  String get trendsChainsHint =>
      'Verglichen mit dem üblichen Preis derselben Produkte, letzte 6 Monate.';

  @override
  String trendsCheaper(String size) {
    return '$size günstiger';
  }

  @override
  String trendsDearer(String size) {
    return '$size teurer';
  }

  @override
  String get trendsTypical => 'Üblich';

  @override
  String get trendsSalesTitle => 'Wie oft ist etwas im Angebot?';

  @override
  String get trendsNotEnough =>
      'Noch nicht genug Preise für dieses Diagramm. Helfen Sie mit weiteren Preisen.';

  @override
  String get trendsMine => 'Meine Scans';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Preise: $prices · Produkte: $products · Geschäfte: $stores';
  }

  @override
  String get catDairy => 'Milchprodukte';

  @override
  String get catBakery => 'Backwaren';

  @override
  String get catMeat => 'Fleisch und Fisch';

  @override
  String get catPantry => 'Vorratskammer';

  @override
  String get catFrozen => 'Tiefkühlkost';

  @override
  String get catDrinks => 'Getränke';

  @override
  String get catSnacks => 'Snacks';

  @override
  String get catHousehold => 'Haushalt';

  @override
  String get catPersonal => 'Körperpflege';

  @override
  String get catBaby => 'Baby und Haustier';

  @override
  String get catOther => 'Sonstiges';

  @override
  String get meDistanceUnits => 'Entfernungseinheit';

  @override
  String get meKilometres => 'Kilometer';

  @override
  String get meMiles => 'Meilen';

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
    return 'Alles erledigt. $saved.';
  }

  @override
  String get checkBackToScan => 'Zurück zum Scannen';

  @override
  String get goalTitle => 'Unser Ziel';

  @override
  String get goalOpenHeading =>
      'Offene Aufzeichnungen darüber, was Dinge wirklich kosten';

  @override
  String get goalOpenBody =>
      'Price Scout soll gemeinsam eine Sammlung echter Regalpreise aufbauen, erfasst von Menschen wie Ihnen, ein Preisschild nach dem anderen. Es ist unabhängig von jeder Regierung und jedem Unternehmen.';

  @override
  String get goalIndependentBody =>
      'Offizielle Inflationszahlen stammen von Regierungen und großen Organisationen und können spät kommen, gemittelt oder schwer zu prüfen sein. Wir finden, jeder sollte sehen können, was die Preise wirklich tun.';

  @override
  String get goalHowHeading => 'So funktioniert es';

  @override
  String get goalHowBody =>
      'Jeder gescannte Preis fügt einem gemeinsamen Bild ein kleines Stück hinzu. Mit der Zeit zeigen diese Stücke, wie sich der Preis desselben Produkts ändert, von Geschäft zu Geschäft und von Monat zu Monat.';

  @override
  String get goalAheadHeading => 'Wohin wir wollen';

  @override
  String get goalAheadWorld => 'Preise aus der ganzen Welt sammeln.';

  @override
  String get goalAheadCompare =>
      'Produkte desselben Unternehmens über Regionen und Länder hinweg vergleichen.';

  @override
  String get goalAheadMonitor =>
      'Inflation und Shrinkflation im Zeitverlauf beobachten, mit Werkzeugen, die jeder nutzen kann.';

  @override
  String get goalClosing =>
      'Wir wollen so wenig Daten über Sie wie möglich erheben. Was genau wir speichern, steht unter Datenschutz.';

  @override
  String get storeTagBarcode => 'Preisschilder zeigen den Produktbarcode';

  @override
  String get detailTitle => 'Produktdetails';

  @override
  String get detailBrand => 'Marke';

  @override
  String get detailBarcode => 'Strichcode';

  @override
  String get detailShopCode => 'Ladencode';

  @override
  String get detailGrade => 'Klasse';

  @override
  String get detailLowest => 'Niedrigster';

  @override
  String get detailHighest => 'Höchster';

  @override
  String get detailLatest => 'Neuester Preis';

  @override
  String get detailStores => 'Läden';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Etwa $price $currency für $size';
  }

  @override
  String get detailRegularOnly =>
      'Normalpreise der letzten 180 Tage. Aktions- und Kartenpreise zählen nicht.';

  @override
  String detailSince(String change, String month) {
    return '$change seit $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Deine letzten $count gespeicherten Preise wurden durchsucht.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Grundpreis auf dem Etikett: $price';
  }

  @override
  String get storeWhichOne => 'In welchem Laden sind Sie?';

  @override
  String get storeNoneOfThese => 'Keiner davon';

  @override
  String get offlineBanner =>
      'Keine Verbindung. Scans werden gespeichert und später gesendet.';

  @override
  String offlineWaiting(int count) {
    return 'Noch zu senden: $count';
  }

  @override
  String get meDebugging => 'Debugging';

  @override
  String get meDebuggingDetail =>
      'Zusätzliche Werkzeuge, um Problemen mit der App nachzugehen.';

  @override
  String get fixSavePhoto => 'Foto auf dem Telefon speichern';

  @override
  String get fixPhotoSaved => 'Foto unter Pictures/Price Scout gespeichert.';

  @override
  String get fixPhotoNotSaved => 'Das Foto konnte nicht gespeichert werden.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency für $size';
  }

  @override
  String get messagesTitle => 'Nachrichten';

  @override
  String get messagesIntro =>
      'Schreiben Sie uns zu einem Problem oder einer Idee. Unsere Antworten erscheinen hier. Die App sucht beim Start und danach einmal pro Stunde nach Antworten, solange sie geöffnet ist.';

  @override
  String get messagesEmpty => 'Noch keine Nachrichten.';

  @override
  String get messagesHint => 'Ihre Nachricht';

  @override
  String get messagesSend => 'Senden';

  @override
  String get messagesYou => 'Sie';

  @override
  String get messagesNew => 'Neu';

  @override
  String get messagesLimited =>
      'Sie haben heute viele Nachrichten gesendet. Bitte warten Sie auf eine Antwort.';

  @override
  String get messagesSendFailed =>
      'Die Nachricht wurde nicht gesendet. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get privacyMessagesHeading => 'Nachrichten an uns';

  @override
  String get privacyMessagesBody =>
      'Wenn Sie uns über den Profilbildschirm schreiben, speichern wir Ihre Nachricht und unsere Antwort zusammen mit Ihrer zufälligen ID, damit wir Ihnen antworten können. Bitte geben Sie in einer Nachricht weder Ihren Namen noch Kontaktdaten oder Privates an. Nur wir können sie lesen; anderen Personen werden sie nie angezeigt. Wir speichern sie, bis Sie Ihre Daten löschen.';
}
