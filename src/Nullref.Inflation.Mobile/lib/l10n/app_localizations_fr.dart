// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonDiscard => 'Supprimer';

  @override
  String get commonKeep => 'Garder';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonTryAgain => 'Réessayer';

  @override
  String get commonVerify => 'Valider';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonChange => 'Changer';

  @override
  String get commonGotIt => 'Compris';

  @override
  String get commonTakePhoto => 'Scanner un prix';

  @override
  String get fixNoTagNumber =>
      'Aucun numéro de code-barres n’a été lu sur l’étiquette.';

  @override
  String fixShelfCodeBadCheckDigit(String code) {
    return 'Le numéro $code de l’étiquette n’est pas un code-barres complet : il n’est pas utilisé.';
  }

  @override
  String fixShelfCodeShopNumber(String code) {
    return 'Le numéro $code de l’étiquette est propre au magasin, ce n’est pas le code-barres du produit.';
  }

  @override
  String get fixCouldNotDiscard => 'Suppression impossible.';

  @override
  String get fixCouldNotRead => 'Impossible de charger ce prix.';

  @override
  String get fixScanTitle => 'Scannez le code-barres du produit';

  @override
  String fixUseShelfCode(String code) {
    return 'Comme sur l’étiquette : $code';
  }

  @override
  String get fixBarcodesDiffer =>
      'Les codes-barres de l’étiquette et du produit sont différents. Lequel est le bon ?';

  @override
  String fixBothCodes(String tag, String product) {
    return 'Étiquette : $tag\nProduit : $product';
  }

  @override
  String get fixUseTagCode => 'Code de l’étiquette';

  @override
  String get fixUseProductCode => 'Code du produit';

  @override
  String get fixDecodedFromPhoto => 'Lu sur la photo';

  @override
  String get fixReadFromDigits => 'Lu à partir des chiffres imprimés';

  @override
  String get fixFromTag => 'Depuis l’étiquette';

  @override
  String get fixCopiedFromShelf => 'Copié de l’étiquette';

  @override
  String get fixScannedFromProduct => 'Scanné sur le produit';

  @override
  String get fixScanToVerify =>
      'Scannez le code-barres du produit pour valider ce prix.';

  @override
  String get fixAlreadySent => 'Ce prix a déjà été envoyé.';

  @override
  String get fixCouldNotSave => 'Enregistrement impossible.';

  @override
  String get fixTitleVerify => 'Valider le prix';

  @override
  String get fixTitleEditBarcodes => 'Modifier les codes';

  @override
  String fixNextOf(int total, int position) {
    return 'Suivant : $position sur $total';
  }

  @override
  String get fixSaveChanges => 'Enregistrer';

  @override
  String get fixPhotoLabel => 'Photo de l’étiquette';

  @override
  String get fixPhotoError => 'Impossible d’afficher la photo.';

  @override
  String fixFieldsToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count champs à vérifier',
      one: '$count champ à vérifier',
    );
    return '$_temp0';
  }

  @override
  String get fixNotEditable => 'Ce prix ne peut plus être modifié.';

  @override
  String fixPhotoTaken(String time) {
    return 'Photo prise $time';
  }

  @override
  String get fixShelfCodeLabel => 'Code-barres de l’étiquette';

  @override
  String get fixProductBarcodeLabel => 'Code-barres du produit';

  @override
  String get fixBarcodesMatch =>
      'Les codes-barres étiquette et emballage concordent';

  @override
  String get fixNoProductCode =>
      'Aucun code-barres de produit lu. Scannez celui du produit.';

  @override
  String get fixScanProductButton => 'Scanner le produit';

  @override
  String get fixCardLabelPhoto => 'Photo d’étiquette';

  @override
  String get chipWaiting => 'En attente d’envoi';

  @override
  String get chipUploading => 'Envoi en cours';

  @override
  String get chipUploadRefused => 'Envoi refusé';

  @override
  String get modelStatusUnknown => 'Inconnu';

  @override
  String get modelStatusPending => 'En traitement';

  @override
  String get modelStatusAccepted => 'Accepté';

  @override
  String get modelStatusNeedsReview => 'À compléter';

  @override
  String get modelStatusRejected => 'Refusé';

  @override
  String get modelStatusAwaitingVerification => 'À valider';

  @override
  String get modelPriceTypeUnknown => 'Inconnu';

  @override
  String get modelPriceTypeRegular => 'Normal';

  @override
  String get modelPriceTypePromotion => 'Promotion';

  @override
  String get modelPriceTypeLoyalty => 'Carte de fidélité';

  @override
  String tagSale(String now, String regular) {
    return 'Promo : $now (prix normal $regular)';
  }

  @override
  String tagDate(String date) {
    return 'Date sur l’étiquette : $date';
  }

  @override
  String tagDeal(int count, String total, String each) {
    return 'Offre : $count pour $total ($each pièce). Le prix à l’unité seule peut être plus élevé.';
  }

  @override
  String tagValidUntil(String date) {
    return 'Prix valable jusqu’au $date.';
  }

  @override
  String tagSays(String badge) {
    return 'L’étiquette indique : $badge';
  }

  @override
  String tagDerived(String code) {
    return 'Peut-être ce code-barres : $code';
  }

  @override
  String get tagUseThisCode => 'Utiliser ce code-barres';

  @override
  String get tagDiffers => 'Ce code-barres diffère du numéro sur l’étiquette.';

  @override
  String tagProbably(String name) {
    return 'Probablement : $name';
  }

  @override
  String get tagUseThis => 'Utiliser';

  @override
  String get entryMarkConfident => 'Lu sur la photo';

  @override
  String get entryMarkCheck => 'À vérifier';

  @override
  String get entryMarkNotRead => 'Non lu';

  @override
  String entryMarkCheckWithNote(String note) {
    return 'À vérifier. $note';
  }

  @override
  String entryMarkNotReadWithNote(String note) {
    return 'Non lu. $note';
  }

  @override
  String get entryAddDeposit => 'Ajouter la consigne';

  @override
  String get entryDeposit => 'Consigne';

  @override
  String entryAtCheckout(String total, String currency) {
    return 'En caisse : $total $currency';
  }

  @override
  String get entryPrice => 'Prix';

  @override
  String get entryCurrency => 'Devise';

  @override
  String get entryUnitPrice => 'Prix unitaire sur l’étiquette (facultatif)';

  @override
  String get entryProductName => 'Nom du produit';

  @override
  String get entryRequired => 'Obligatoire';

  @override
  String get entryEnglishName => 'Nom en anglais';

  @override
  String get entryEnglishNameOptional => 'Nom en anglais (facultatif)';

  @override
  String get entryBrand => 'Marque (facultatif)';

  @override
  String get entrySize => 'Format';

  @override
  String get entryUnit => 'Unité';

  @override
  String get entryBadBarcode =>
      'Code-barres non valide. Vérifiez les chiffres ou videz le champ.';

  @override
  String get entryShopCode =>
      'C’est un code interne du magasin, pas un code-barres de produit. Scannez celui du produit.';

  @override
  String get entryUnknownCurrency => 'Code inconnu';

  @override
  String get entryEnterPrice => 'Saisissez le prix';

  @override
  String entryNoDecimals(String currency) {
    return 'La devise $currency n’a pas de décimales. Saisissez uniquement des chiffres.';
  }

  @override
  String entryTooManyDecimals(int decimals) {
    String _temp0 = intl.Intl.pluralLogic(
      decimals,
      locale: localeName,
      other: 'Saisissez un prix avec $decimals décimales au maximum',
      one: 'Saisissez un prix avec $decimals décimale au maximum',
    );
    return '$_temp0';
  }

  @override
  String get entryDepositAsPrinted => 'Saisissez la consigne telle qu’imprimée';

  @override
  String get entryEnterSize => 'Saisissez le format';

  @override
  String get entryDigitsOnly =>
      'Uniquement des chiffres, sans séparateur de milliers';

  @override
  String get entryPickUnit => 'Choisissez une unité';

  @override
  String get entryUnitPriceAsPrinted =>
      'Saisissez le prix unitaire tel qu’imprimé';

  @override
  String get camStepStore => 'Choisissez votre magasin';

  @override
  String get camStepPhotograph => 'Scannez les étiquettes';

  @override
  String get camStepCheck => 'Vérifiez les prix';

  @override
  String get camChooseFromGallery => 'Choisir dans la galerie';

  @override
  String get camCheckLink => 'Vérifier →';

  @override
  String camNotSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count envois impossibles',
      one: '$count envoi impossible',
    );
    return '$_temp0';
  }

  @override
  String get camGalleryFailed => 'Impossible d’ouvrir la galerie.';

  @override
  String get camNotAPicture => 'Ce fichier n’a pas pu être lu comme une image.';

  @override
  String get camCameraUnavailable =>
      'Impossible d’utiliser l’appareil photo. Vérifiez son autorisation dans les réglages.';

  @override
  String get camPhotoFailed => 'Impossible de prendre la photo.';

  @override
  String get camSaveFailed =>
      'Enregistrement sur ce téléphone impossible. Vérifiez l’espace libre.';

  @override
  String get camAlreadySent => 'Celle-ci a déjà été envoyée.';

  @override
  String get camHintPoint =>
      'Visez les étiquettes de prix et touchez « Scanner un prix ».';

  @override
  String get camHintShelf =>
      'Une étiquette ou tout un rayon, les deux fonctionnent.';

  @override
  String get camHintDone =>
      'Touchez « Terminé » quand vous avez fini, puis vérifiez les prix.';

  @override
  String camPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '$count photo',
    );
    return '$_temp0';
  }

  @override
  String get camGallery => 'Galerie';

  @override
  String get camUndoLast => 'Annuler';

  @override
  String get checkTitle => 'Vérifier les prix';

  @override
  String checkPricesToCheck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prix à vérifier',
      one: '$count prix à vérifier',
    );
    return '$_temp0';
  }

  @override
  String checkStillSending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count envois en cours.',
      one: '$count envoi en cours.',
    );
    return '$_temp0';
  }

  @override
  String checkVerifyFailedRetry(String names) {
    return 'Validation impossible, tirez vers le bas et réessayez :\n$names';
  }

  @override
  String checkVerifyFailed(String names) {
    return 'Validation impossible :\n$names';
  }

  @override
  String get checkNoPrice => 'Pas de prix';

  @override
  String get checkNeedsBarcode => 'Code-barres du produit requis';

  @override
  String get checkBarcodesDiffer => 'Codes-barres différents';

  @override
  String get checkNeedsLook => 'À regarder';

  @override
  String checkProcessingHeading(int count) {
    return 'Pas encore prêts ($count)';
  }

  @override
  String checkPhotoTaken(String time) {
    return 'Photo prise à $time';
  }

  @override
  String get checkPhotoSending =>
      'Envoi en cours. Vous pourrez vérifier le prix plus tard.';

  @override
  String get checkPhotoProcessing =>
      'Traitement en cours. Vous pourrez vérifier le prix plus tard.';

  @override
  String get checkNothing =>
      'Rien à vérifier pour le moment. Les photos sont lues après leur envoi ; tirez vers le bas pour actualiser.';

  @override
  String checkNeedHeading(int count) {
    return 'À regarder ($count)';
  }

  @override
  String checkDiscrepancyHeading(int count) {
    return 'Écart de prix ($count)';
  }

  @override
  String get checkNeedsDiscrepancy =>
      'Ne correspond pas au prix unitaire de l\'étiquette';

  @override
  String get checkDismissAll => 'Tout écarter';

  @override
  String checkDismissTitle(int count) {
    return 'Tout écarter ($count) ?';
  }

  @override
  String get checkDismissMessage =>
      'Rien de tout cela n\'a été enregistré. Écarter supprime ces prix et leurs photos définitivement.';

  @override
  String checkDismissFailed(String names) {
    return 'Impossible d\'écarter :\n$names';
  }

  @override
  String checkReadyHeading(int count) {
    return 'Prêts ($count)';
  }

  @override
  String checkLookAt(int count) {
    return 'Voir les $count';
  }

  @override
  String get checkAcceptAll => 'Tout accepter';

  @override
  String checkAcceptAllCount(int count) {
    return 'Tout accepter ($count)';
  }

  @override
  String checkEachNeedsLook(String flags) {
    return 'Chacun doit d’abord être regardé : $flags.';
  }

  @override
  String checkSummaryAccepted(int count) {
    return 'Acceptés : $count';
  }

  @override
  String checkSummaryNeedLook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count à regarder',
      one: '$count à regarder',
    );
    return '$_temp0';
  }

  @override
  String checkSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count échecs',
      one: '$count échec',
    );
    return '$_temp0';
  }

  @override
  String checkConfirmAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Accepter $count prix ?',
      one: 'Accepter $count prix ?',
    );
    return '$_temp0';
  }

  @override
  String checkStayInList(int count, String why) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count restent dans la liste : $why.',
      one: '$count reste dans la liste : $why.',
    );
    return '$_temp0';
  }

  @override
  String checkAcceptCount(int count) {
    return 'Accepter $count';
  }

  @override
  String get checkDiscardTitle => 'Supprimer ce prix ?';

  @override
  String get checkDiscardMessage =>
      'Il n’a pas été enregistré. Le supprimer l’efface définitivement, avec sa photo.';

  @override
  String get checkFlagNotReady => 'pas prêt';

  @override
  String get checkFlagProductBarcode => 'code-barres du produit requis';

  @override
  String get checkFlagBarcodesDiffer => 'codes-barres différents';

  @override
  String get checkFlagNoPrice => 'pas de prix';

  @override
  String get checkFlagNoCurrency => 'pas de devise';

  @override
  String get checkFlagNoName => 'pas de nom';

  @override
  String get checkFlagNoSize => 'pas de format';

  @override
  String get checkFlagPrice => 'prix à vérifier';

  @override
  String get checkFlagCurrency => 'devise à vérifier';

  @override
  String get checkFlagDeposit => 'consigne à vérifier';

  @override
  String get checkFlagSize => 'format à vérifier';

  @override
  String get checkFlagUnit => 'unité à vérifier';

  @override
  String get checkFlagName => 'nom à vérifier';

  @override
  String get checkFlagSaleDate => 'date de promo à vérifier';

  @override
  String get checkFlagReview => 'à vérifier';

  @override
  String get historyTitle => 'Historique';

  @override
  String get historyFilterToCheck => 'À vérifier';

  @override
  String get historyFilterInProgress => 'En cours';

  @override
  String get historyFilterProblems => 'Problèmes';

  @override
  String get historyFilterAll => 'Tout';

  @override
  String get historyReadFailed => 'Impossible de lire vos prix.';

  @override
  String get historyDiscardMessage =>
      'Il n’a pas encore été envoyé. L’abandonner le supprime définitivement de ce téléphone, avec sa photo.';

  @override
  String historyUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prix enregistrés sur ce téléphone sont illisibles.',
      one: '$count prix enregistré sur ce téléphone est illisible.',
    );
    return '$_temp0';
  }

  @override
  String historyToCheckHeading(int count) {
    return 'À vérifier ($count)';
  }

  @override
  String get historyYourPrices => 'Vos prix';

  @override
  String historyProblemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problèmes',
      one: '$count problème',
    );
    return '$_temp0';
  }

  @override
  String historyInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en cours',
      one: '$count en cours',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Rien ici pour le moment.';

  @override
  String get historyLoadMore => 'Voir plus';

  @override
  String get historyFilterTooltip => 'Filtrer par état';

  @override
  String get historyLabelPhoto => 'Photo d’étiquette';

  @override
  String get historyRetryNow => 'Réessayer';

  @override
  String get netBadSignIn => 'Connexion impossible. Réessayez dans une minute.';

  @override
  String get netUnexpectedReply =>
      'Un problème est survenu. Réessayez dans une minute.';

  @override
  String get netTimeout => 'Cela a pris trop de temps. Réessayez.';

  @override
  String get netUnreachable =>
      'Connexion impossible. Vérifiez le réseau et réessayez.';

  @override
  String get netRequestFailed =>
      'Un problème est survenu. Réessayez dans une minute.';

  @override
  String get netServerProblem =>
      'Un problème est survenu. Réessayez dans une minute.';

  @override
  String get netPhotoMissing => 'La photo de ce prix est introuvable.';

  @override
  String get netUploadFailed => 'L’envoi a échoué.';

  @override
  String get netCatalogFailed =>
      'Impossible de mettre à jour la liste des produits.';

  @override
  String get netLocationOff => 'La localisation est désactivée.';

  @override
  String get netLocationNeeded =>
      'L’autorisation de localisation est nécessaire pour trouver le magasin où vous êtes.';

  @override
  String get netLocationBlocked =>
      'L’autorisation de localisation est bloquée. Autorisez-la dans les réglages de l’application.';

  @override
  String get netLocationApproximate =>
      'Seule la position approximative est autorisée. Activez la position exacte dans les réglages de l’application.';

  @override
  String get netLocationNoFix =>
      'Position introuvable. Approchez-vous d’une fenêtre et réessayez.';

  @override
  String get listUnnamedItem => 'Article sans nom';

  @override
  String get listLoading => 'Chargement';

  @override
  String get listRetry => 'Réessayer';

  @override
  String get listNavAdd => 'Scanner';

  @override
  String get listNavProducts => 'Produits';

  @override
  String get listNavMe => 'Profil';

  @override
  String get listNavInfo => 'Infos';

  @override
  String get infoTitle => 'Comment ça marche';

  @override
  String get infoStepsHeading => 'Scanner les prix, pas à pas';

  @override
  String infoStep1(String scanTab) {
    return 'Ouvrez l’onglet « $scanTab » et choisissez le magasin où vous êtes. Choisissez toujours le magasin, pour que les prix soient classés au bon endroit.';
  }

  @override
  String infoStep2(String scanTags, String done) {
    return 'Touchez « $scanTags » et photographiez les étiquettes de prix. Prenez autant de photos que vous voulez, puis touchez « $done ».';
  }

  @override
  String infoStep3(String verify, String acceptAll) {
    return 'Vérifiez les prix. Touchez « $verify » pour voir un prix, ou « $acceptAll » quand tous les prix sont bien lisibles.';
  }

  @override
  String get infoTagHeading => 'Une étiquette de prix';

  @override
  String get infoTagBody =>
      'Remplissez le cadre avec l’étiquette pour que le prix et le code-barres soient nets. Les magasins affichés avec le symbole de code-barres dans la liste impriment le code-barres (UPC) du produit sur l’étiquette de prix. Pour ceux-là, l’étiquette seule contient tout le nécessaire : inutile d’inclure le produit. Pour les autres magasins, incluez le produit pour que son code-barres soit visible.';

  @override
  String get infoShelfHeading => 'Plusieurs étiquettes de prix';

  @override
  String get infoShelfBody =>
      'Photographiez tout un rayon d’un coup. Chaque étiquette devient un prix distinct. Reculez jusqu’à ce que toutes les étiquettes tiennent, et gardez le téléphone stable.';

  @override
  String get infoBarcodeHeading => 'Scanner un code-barres';

  @override
  String get infoBarcodeBody =>
      'Nécessaire seulement dans les magasins sans symbole de code-barres, où l’étiquette n’a pas le code-barres du produit. Scannez celui de l’emballage et tenez-le dans le cadre.';

  @override
  String get infoTipsHeading => 'Bon à savoir';

  @override
  String get infoTip1 =>
      'Les photos restent sur votre téléphone et sont envoyées dès qu’il y a une connexion.';

  @override
  String get infoTip2 => 'Les prix peu clairs vous sont laissés à examiner.';

  @override
  String get utilUnderMinute => 'moins d’1 min';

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
  String get privacyTitle => 'Confidentialité et conditions';

  @override
  String get privacyWhoHeading => 'Qui vous êtes';

  @override
  String get privacyWhoBody =>
      'Nous ne vous demandons ni votre nom, ni votre adresse e-mail, ni votre numéro de téléphone, et il n’y a aucun compte auquel se connecter. L’application attribue à chaque installation un identifiant aléatoire afin que le serveur sache quels scans proviennent de la même application. Une réinstallation en crée un nouveau.';

  @override
  String get privacyKeepHeading => 'Ce que nous conservons';

  @override
  String get privacyKeepBody =>
      'Pour chaque scan : les codes-barres, le prix et les informations sur le produit, le magasin, l’heure et votre identifiant aléatoire. À partir de ces données, le serveur regroupe aussi vos scans en sessions ; il sait donc dans quels magasins cet identifiant a scanné, et quand. Les journaux techniques enregistrent l’identifiant avec chaque requête. Quand un téléphone s\'enregistre pour la première fois, le serveur note aussi son adresse internet, afin de repérer les inscriptions en masse. L\'adresse est supprimée après 30 jours, ou tout de suite quand tu supprimes tes données.';

  @override
  String get privacyNoAdsHeading => 'Ni publicité ni suivi';

  @override
  String get privacyNoAdsBody =>
      'Il n’y a pas de publicité, et nous n’ajoutons aucun outil d’analyse ou de suivi de notre part. L’application ne lit jamais votre position en arrière-plan, et elle cesse d’envoyer des scans lorsqu’elle n’est pas visible.';

  @override
  String get privacyLocationHeading => 'Localisation';

  @override
  String get privacyLocationBody =>
      'La position n’est lue que pendant que vous utilisez l’application : lorsque vous ouvrez l’écran « Scanner des prix », lancez un scan, ou choisissez ou ajoutez un magasin. Elle sert à trouver le magasin où vous êtes. Le serveur reçoit votre position pour lister les magasins à proximité, et lorsque vous ajoutez un magasin, elle est enregistrée comme emplacement de ce magasin. Les scans sont enregistrés avec le magasin, pas avec votre position. Le téléphone garde en mémoire les magasins proches, l’endroit où vous les avez cherchés, et le dernier magasin choisi avec votre position à ce moment-là.';

  @override
  String get privacyPhotosHeading => 'Photos';

  @override
  String get privacyPhotosBody =>
      'Une photo n\'est envoyée que si le produit n\'est pas encore connu ou si vous n\'avez pas confirmé de prix. Le serveur en retire les informations cachées, comme le lieu et la date de prise de vue, et la supprime une fois l\'étiquette traitée. Un nettoyage horaire supprime toute photo de plus d\'une heure. Une photo en attente d\'envoi reste sur votre téléphone jusqu\'à son envoi ou jusqu\'à ce que vous l\'abandonniez. Pour que vous puissiez vérifier un prix, votre téléphone en garde aussi une copie jusqu\'à ce que le prix soit vérifié, abandonné ou enregistré, et au plus 7 jours. Pour lire les informations de l\'étiquette, le serveur peut envoyer la photo à un service d\'IA externe, qui a ses propres règles de conservation. Photographiez les étiquettes et les produits, pas les personnes.';

  @override
  String get privacyCompaniesHeading => 'Autres entreprises';

  @override
  String get privacyCompaniesBody =>
      'Les codes-barres et le texte sont lus sur votre téléphone avec ML Kit de Google. Google collecte par ce biais des données de diagnostic et d’utilisation, comme le modèle de votre téléphone et ses performances, et peut les envoyer lorsque l’application est fermée. La recherche d’adresse de votre téléphone, assurée par son fabricant ou par Google, est utilisée lorsque vous ajoutez un magasin. Dans un Walmart aux États-Unis, votre téléphone peut ouvrir la page d\'un article sur walmart.com pour trouver son code-barres. Walmart voit alors l\'adresse internet de votre téléphone, comme lorsque vous consultez son site.';

  @override
  String get privacyDeletingHeading => 'Suppression de vos données';

  @override
  String get privacyDeletingBody =>
      '« Supprimer mes données », sur l’écran de profil, efface vos scans, vos sessions et votre identifiant aléatoire du serveur et de ce téléphone. Les magasins et les noms de produits que vous avez ajoutés restent, sans rien qui indique qui les a ajoutés.';

  @override
  String get privacyContactHeading => 'Contact';

  @override
  String get privacyContactBody =>
      'Questions sur ce texte, ou sur les données conservées sur le serveur : cdavis@nullref.io. Nous ne pouvons pas retrouver vos scans par votre nom, car le serveur ne connaît pas votre nom. Utilisez « Supprimer mes données » pour les effacer.';

  @override
  String get privacyTermsHeading => 'Conditions d’utilisation';

  @override
  String get privacyTermsBody =>
      'Les prix que vous envoyez peuvent être montrés à d’autres et utilisés dans des statistiques de prix, sans votre identifiant. N’envoyez que ce que vous avez vu vous-même, et respectez le règlement du magasin où vous êtes. Nous pouvons refuser des saisies ou bloquer une application qui en envoie de fausses ou d’abusives. Les prix viennent de clients et peuvent être erronés ou périmés ; ne vous y fiez donc pas.';

  @override
  String get privacyStoreDataHeading => 'Données des magasins';

  @override
  String get privacyStoreDataBody =>
      'Les noms et emplacements des magasins comprennent des données d’OpenStreetMap, © contributeurs d’OpenStreetMap, et d’Overture Maps.';

  @override
  String get meDeleteTitle => 'Supprimer vos données ?';

  @override
  String get meDeleteMessage =>
      'Vos scans, sessions, niveaux et identifiant sont supprimés du serveur, et les scans en attente sur ce téléphone sont abandonnés. Cette action est irréversible.';

  @override
  String get meDeleteConfirm => 'Supprimer';

  @override
  String get meDeleted => 'Vos données ont été supprimées.';

  @override
  String get meChangeIdTitle => 'Changer l\'identifiant de l\'appareil ?';

  @override
  String get meChangeIdMessage =>
      'Cela revient à créer un nouveau compte. Vous recevez un nouvel identifiant, et vos scans, sessions et niveaux restent liés à l\'ancien, que vous ne pourrez pas récupérer. Vous pouvez le faire une fois par jour.';

  @override
  String get meChangeIdConfirm => 'Changer l\'identifiant';

  @override
  String get meIdChanged =>
      'Vous avez maintenant un nouvel identifiant d\'appareil.';

  @override
  String get meIdChangeLimited =>
      'L\'identifiant ne peut être changé qu\'une fois par jour. Réessayez plus tard.';

  @override
  String meNothingDeleted(String reason) {
    return 'Rien n’a été supprimé. $reason';
  }

  @override
  String get meAppBuild => 'Version de l’application';

  @override
  String get meAppBuildCopied => 'Version de l’application copiée.';

  @override
  String get meServerBuild => 'Version du serveur';

  @override
  String get meServerBuildUnknown => 'inconnue';

  @override
  String get meServerBuildCopied => 'Version du serveur copiée.';

  @override
  String get meScansSent => 'Scans envoyés';

  @override
  String get meToCheck => 'À vérifier';

  @override
  String get meAccepted => 'Acceptés';

  @override
  String get meBeingProcessed => 'En traitement';

  @override
  String get meDeleteData => 'Supprimer mes données';

  @override
  String get meHistory => 'Historique';

  @override
  String get meAllowUploads => 'Autoriser l’envoi de photos';

  @override
  String get meAllowUploadsDetail =>
      'Désactivé : seules les photos prises avec l’appareil photo peuvent être envoyées. Activé : vous pouvez aussi choisir des photos dans votre galerie.';

  @override
  String get meAdvanced => 'Avancé';

  @override
  String get meSentCaptures => 'Envois';

  @override
  String get meDetails => 'Détails';

  @override
  String get meAnonymous => 'Contributeur anonyme';

  @override
  String get meNoName => 'Aucun nom ni e-mail n’est enregistré.';

  @override
  String get meSignedUp => 'Inscription';

  @override
  String get meDifferentProducts => 'Produits différents';

  @override
  String get meDifferentStores => 'Magasins différents';

  @override
  String get meScansPerSession => 'Scans par session';

  @override
  String get meTimeScanning => 'Temps passé à scanner';

  @override
  String get meWaiting => 'En attente sur ce téléphone';

  @override
  String get meDeviceId => 'ID de l’appareil';

  @override
  String get sessionTitle => 'Sessions de scan';

  @override
  String get lookTitle => 'Apparence';

  @override
  String get lookTheme => 'Thème';

  @override
  String get lookLight => 'Clair';

  @override
  String get lookDark => 'Sombre';

  @override
  String get lookPhone => 'Téléphone';

  @override
  String get lookPhoneNote =>
      '« Téléphone » suit le réglage clair ou sombre du téléphone.';

  @override
  String get storeSentLater =>
      'Le magasin sera envoyé avec votre premier prix.';

  @override
  String get storeRequired => 'Obligatoire';

  @override
  String get storeAddTitle => 'Ajouter un magasin';

  @override
  String get storeReadingAddress => 'Lecture de l’adresse';

  @override
  String get storeName => 'Nom du magasin';

  @override
  String get storeChain => 'Enseigne (facultatif)';

  @override
  String get storeCity => 'Ville';

  @override
  String get storeState => 'Département ou État (facultatif)';

  @override
  String get storeRegion => 'Région (facultatif)';

  @override
  String get storeCountry => 'Code pays';

  @override
  String get storeCountryHelp => 'Deux lettres, par exemple EE ou US';

  @override
  String get storeCountryError => 'Deux lettres';

  @override
  String get storeAddButton => 'Ajouter';

  @override
  String get storePositionFailed => 'Position introuvable.';

  @override
  String get storeLoadFailed => 'Impossible de charger les magasins.';

  @override
  String storeSeenBefore(String city) {
    return '$city · déjà vu ici';
  }

  @override
  String storeAddedHere(String city) {
    return '$city · ajouté sur ce téléphone';
  }

  @override
  String get storeWithin => 'Rayon de';

  @override
  String get storeOpenSettings => 'Réglages';

  @override
  String get storeFinding => 'Recherche des magasins proches';

  @override
  String storeNoNameMatch(String distance) {
    return 'Aucun magasin de ce nom à moins de $distance.';
  }

  @override
  String storeNoneKnown(String distance) {
    return 'Aucun magasin connu à moins de $distance.';
  }

  @override
  String get storeNoneRemembered =>
      'Aucun magasin de vos visites précédentes n’est près d’ici.';

  @override
  String get productReadFailed => 'Impossible de lire les produits.';

  @override
  String get productScan => 'Scanner un produit';

  @override
  String get productUnknown =>
      'Personne n’a encore enregistré ce produit. Scannez son étiquette via « Scanner » pour saisir le premier prix.';

  @override
  String get productLookupFailed =>
      'Recherche du produit impossible. Vérifiez votre réseau.';

  @override
  String get productLookingUp => 'Recherche...';

  @override
  String get productTitle => 'Produits';

  @override
  String get productTrends => 'Tendances';

  @override
  String get productSearch => 'Nom du produit ou UPC';

  @override
  String get productNoneFound => 'Aucun produit trouvé.';

  @override
  String get productLoadMore => 'Voir plus';

  @override
  String get productListUpdating =>
      'Mise à jour de la liste des produits sur ce téléphone...';

  @override
  String get productListMissing =>
      'La liste des produits n’est pas encore sur ce téléphone.';

  @override
  String get productListProgress => 'Mise à jour de la liste des produits';

  @override
  String productListFailed(String error) {
    return 'Impossible de mettre à jour la liste des produits. $error';
  }

  @override
  String get trendReadPricesFailed => 'Impossible de lire les prix.';

  @override
  String get trendReadFailed => 'Impossible de lire l’évolution des prix.';

  @override
  String get trendTitle => 'Prix';

  @override
  String get trendNoPrices =>
      'Aucun prix enregistré pour ce produit. Scannez son étiquette via « Scanner » pour saisir le premier.';

  @override
  String trendTypicalPrice(String country) {
    return '$country · prix habituel';
  }

  @override
  String trendPricePerUnit(String price, String currency, String unit) {
    return '$price $currency par $unit';
  }

  @override
  String trendRange(String low, String high) {
    return 'De $low à $high';
  }

  @override
  String trendBasis(int count, int stores, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prix',
      one: '$count prix',
    );
    String _temp1 = intl.Intl.pluralLogic(
      stores,
      locale: localeName,
      other: '$stores magasins',
      one: '$stores magasin',
    );
    return '$_temp0 dans $_temp1, le dernier : $date';
  }

  @override
  String trendFewPrices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seulement $count prix pour l’instant, à prendre avec prudence.',
      one: 'Un seul prix pour l’instant, il n’est peut-être pas représentatif.',
    );
    return '$_temp0';
  }

  @override
  String trendOldPrices(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ces prix datent de $days jours.',
      one: 'Ces prix datent de $days jour.',
    );
    return '$_temp0';
  }

  @override
  String trendPriceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prix',
      one: '$count prix',
    );
    return '$_temp0';
  }

  @override
  String trendByRegion(String unit) {
    return 'Par région (prix par $unit)';
  }

  @override
  String get trendWholeCountry => 'Tout le pays';

  @override
  String get trendNoPricesHere => 'Pas encore de prix ici.';

  @override
  String trendNeedsTwoMonths(String month) {
    return 'Une tendance demande des prix de deux mois différents. Pour l’instant, il n’y a que $month.';
  }

  @override
  String trendChartLabel(String unit, String first, String last) {
    return 'Prix médian par $unit et par mois, de $first à $last';
  }

  @override
  String trendMonthDetail(int count, String size, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prix',
      one: '$count prix',
    );
    return '$_temp0 · format $size $unit';
  }

  @override
  String get trendPackSmaller => 'Le paquet a rétréci.';

  @override
  String trendOverTime(String area, String unit) {
    return '$area : évolution du prix par $unit';
  }

  @override
  String get trendMineFailed => 'Impossible de lire vos prix.';

  @override
  String get trendNothingToCompare =>
      'Rien à comparer pour le moment. Un produit apparaît ici dès qu’il a des prix sur deux mois différents.';

  @override
  String trendMedianChange(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Variation médiane du prix unitaire sur les $count produits que vous avez scannés',
      one: 'Variation du prix unitaire du $count produit que vous avez scanné',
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
    return 'De $first à $latest $currency par $unit';
  }

  @override
  String trendItemMonths(String first, String latest) {
    return 'De $first à $latest';
  }

  @override
  String sessionScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans',
      one: '$count scan',
    );
    return '$_temp0';
  }

  @override
  String sessionOnPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans encore sur ce téléphone ne sont pas comptés.',
      one: '$count scan encore sur ce téléphone n’est pas compté.',
    );
    return '$_temp0';
  }

  @override
  String get sessionNone => 'Aucune session de scan pour le moment.';

  @override
  String get sessionLoadMore => 'Voir plus';

  @override
  String get sentFilterTooltip => 'Filtrer par état';

  @override
  String get sentFilterAll => 'Tout';

  @override
  String get sentLegend => 'Légende';

  @override
  String get sentNothing => 'Rien d’envoyé pour l’instant.';

  @override
  String get sentLoadMore => 'Voir plus';

  @override
  String get scanTitle => 'Scannez le code-barres';

  @override
  String get scanBadRead => 'Ce code-barres a été mal lu. Essayez encore.';

  @override
  String get scanShopCode =>
      'C’est un code interne du magasin, pas le code-barres du produit.';

  @override
  String get scanHold => 'Placez le code-barres dans le cadre.';

  @override
  String get scanSkip => 'Passer';

  @override
  String get scanNoCamera =>
      'L’appareil photo n’est pas disponible. Autorisez-le dans les réglages de l’application.';

  @override
  String get scanTorch => 'Lampe torche';

  @override
  String get awardNoLevel => 'Pas encore de niveau';

  @override
  String get awardProgressLabel => 'Progression vers le niveau suivant';

  @override
  String get awardTop => 'Vous avez atteint le niveau maximal.';

  @override
  String awardProgress(int scans, int target, int remaining, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target scans',
      one: '$target scan',
    );
    return '$scans sur $_temp0. Encore $remaining pour le niveau « $level ».';
  }

  @override
  String get awardEarned => 'Obtenu';

  @override
  String get awardNotEarned => 'Pas encore obtenu';

  @override
  String awardScans(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scans',
      one: '$count scan',
    );
    return '$_temp0';
  }

  @override
  String get awardWindowShopper => 'Lèche-vitrine';

  @override
  String get awardBargainHunter => 'Chasseur de bonnes affaires';

  @override
  String get awardPriceSleuth => 'Détective des prix';

  @override
  String get awardMarketWatcher => 'Veilleur du marché';

  @override
  String get awardInflationOracle => 'Oracle de l’inflation';

  @override
  String awardStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count semaines',
      one: 'Série de $count semaine',
    );
    return '$_temp0';
  }

  @override
  String get awardWeekProgressLabel =>
      'Progression vers l’objectif de la semaine';

  @override
  String awardGoalMet(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Objectif de la semaine atteint : $count scans.',
      one: 'Objectif de la semaine atteint : $count scan.',
    );
    return '$_temp0';
  }

  @override
  String awardWeekProgress(int done, int goal) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$goal scans',
      one: '$goal scan',
    );
    return '$done sur $_temp0 cette semaine.';
  }

  @override
  String meDebugBuild(String server) {
    return 'Version de débogage : serveur $server';
  }

  @override
  String get meServerLocal => 'Local';

  @override
  String get meServerProduction => 'Production';

  @override
  String get meServerAddressInvalid =>
      'L’adresse du serveur dans cette version n’est pas valide.';

  @override
  String get meServerAddressInsecure =>
      'Cette version nécessite une adresse de serveur sécurisée (https).';

  @override
  String get serverPhotoPurged =>
      'La photo a été supprimée avant de pouvoir être lue. Saisissez les informations et renvoyez.';

  @override
  String get serverGaveUp =>
      'Ce prix n’a pas pu être lu. Corrigez-le et renvoyez-le.';

  @override
  String get serverShelfCodeIsAnotherProduct =>
      'Le code-barres de l’étiquette correspond à un autre produit.';

  @override
  String get serverShelfCodeLinkedAtChain =>
      'Dans cette enseigne, ce code-barres d’étiquette désigne déjà un autre produit.';

  @override
  String get serverShelfCodeLinkedAtStore =>
      'Dans ce magasin, ce code-barres d’étiquette désigne déjà un autre produit.';

  @override
  String get serverNoBarcode =>
      'Aucun code-barres n’a été scanné ni lu sur la photo.';

  @override
  String serverBarcodesDiffer(String tag, String product) {
    return 'Le code-barres de l’étiquette ($tag) et celui du produit ($product) sont différents. Lequel est le bon ?';
  }

  @override
  String serverInvalidProductBarcode(String code) {
    return '$code n’est pas un code-barres valide.';
  }

  @override
  String serverUnknownShelfCode(String code) {
    return '$code n’est pas un code-barres de produit. Scannez celui du produit.';
  }

  @override
  String get serverNoPrice => 'Aucun prix n’a été saisi ni lu sur l’étiquette.';

  @override
  String get serverPriceNotPositive => 'Le prix doit être supérieur à 0.';

  @override
  String serverPriceDiffers(String typed, String label) {
    return 'Le prix saisi $typed diffère du prix sur l’étiquette, $label.';
  }

  @override
  String get serverNoCurrency =>
      'Aucune devise n’a été saisie ni lue sur l’étiquette.';

  @override
  String serverUnknownCurrency(String currency) {
    return '$currency n’est pas un code de devise connu.';
  }

  @override
  String serverForeignCurrency(String currency, String local) {
    return 'La devise est $currency, mais les prix de ce magasin sont en $local.';
  }

  @override
  String get serverNeedsName => 'Un nouveau produit doit avoir un nom.';

  @override
  String get serverNeedsSize => 'Un nouveau produit doit avoir un format.';

  @override
  String get serverSizeNotPositive => 'Le format doit être supérieur à 0.';

  @override
  String get serverNeedsUnit => 'Un nouveau produit doit avoir une unité.';

  @override
  String serverFarFromUsual(String median, String currency, String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'le kilo',
      'litre': 'le litre',
      'piece': 'la pièce',
      'other': 'l’unité',
    });
    return 'C’est loin du prix habituel d’environ $median $currency $_temp0. Vérifiez, et renvoyez si c’est correct.';
  }

  @override
  String serverUnitMismatch(String basis, String unit) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'kilogram': 'au kilo',
      'litre': 'au litre',
      'piece': 'à la pièce',
      'other': 'à l’unité',
    });
    String _temp1 = intl.Intl.selectLogic(unit, {
      'kilogram': 'au kilo',
      'litre': 'au litre',
      'piece': 'à la pièce',
      'other': 'à l’unité',
    });
    return 'Le prix unitaire de l’étiquette est $_temp0, mais le format est exprimé $_temp1.';
  }

  @override
  String serverUnitPriceMismatch(String actual, String unit, String printed) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'kilogram': 'le kilo',
      'litre': 'le litre',
      'piece': 'la pièce',
      'other': 'l’unité',
    });
    return 'Le prix divisé par le format donne $actual $_temp0, mais l’étiquette indique $printed.';
  }

  @override
  String get meLanguage => 'Langue';

  @override
  String get camWhere => 'Où êtes-vous ?';

  @override
  String get camStripStore => 'Magasin';

  @override
  String get camStripPhoto => 'Photo';

  @override
  String get camStripCheck => 'Vérifier';

  @override
  String get meAutoVerify => 'Validation automatique';

  @override
  String get meAutoVerifyDetail =>
      'Désactivé : vous vérifiez chaque prix avant son enregistrement. Activé : les prix lus clairement sont enregistrés sans demander ; tout ce qui est incertain vous attend.';

  @override
  String checkSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prix enregistrés',
      one: '$count prix enregistré',
    );
    return '$_temp0';
  }

  @override
  String get updateTitle => 'Mise à jour requise';

  @override
  String get updateBody =>
      'Cette version de l’application est trop ancienne pour les prix les plus récents. Veuillez la mettre à jour.';

  @override
  String get updateButton => 'Mettre à jour';

  @override
  String get updateCheckAgain => 'Vérifier à nouveau';

  @override
  String get updateOffer =>
      'Une version plus récente de l’application est disponible.';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get meSimulateOldApp => 'Afficher l’écran de mise à jour';

  @override
  String get trendsFailed => 'Impossible de charger les tendances.';

  @override
  String get trendsIndexTitle => 'De combien les prix ont-ils augmenté ?';

  @override
  String trendsMonthsCompared(int months) {
    return 'Mois comparés : $months';
  }

  @override
  String get trendsYear => '12 mois';

  @override
  String get trendsEverything => 'Tout';

  @override
  String get trendsAllProducts => 'Tous les produits';

  @override
  String trendsMonthValue(String month, String value) {
    return '$month: $value';
  }

  @override
  String get trendsIndexHint =>
      'Le premier mois vaut 100. Touchez la courbe pour voir un mois.';

  @override
  String get trendsMoversTitle => 'Plus fortes variations sur un an';

  @override
  String get trendsRose => 'Plus fortes hausses';

  @override
  String get trendsFell => 'Plus fortes baisses';

  @override
  String get trendsNoFallers => 'Aucun prix n’a baissé.';

  @override
  String get trendsShrinkTitle => 'Paquets plus petits';

  @override
  String trendsShrinkCount(int count) {
    return 'Produits devenus plus petits cette année : $count';
  }

  @override
  String get trendsShrinkNone => 'Aucun paquet réduit trouvé.';

  @override
  String trendsShelfPrice(String before, String after) {
    return 'Prix en rayon $before → $after';
  }

  @override
  String trendsPerUnit(String change, String unit) {
    return '$change par $unit';
  }

  @override
  String trendsStoreCount(int count) {
    return 'Magasins : $count';
  }

  @override
  String get trendsShowAll => 'Tout afficher';

  @override
  String get trendsChainsTitle => 'Quelles enseignes sont moins chères ?';

  @override
  String get trendsChainsHint =>
      'Par rapport au prix habituel des mêmes produits, 6 derniers mois.';

  @override
  String trendsCheaper(String size) {
    return '$size moins cher';
  }

  @override
  String trendsDearer(String size) {
    return '$size plus cher';
  }

  @override
  String get trendsTypical => 'Dans la moyenne';

  @override
  String get trendsSalesTitle => 'À quelle fréquence est-ce en promo ?';

  @override
  String get trendsNotEnough =>
      'Pas encore assez de prix pour ce graphique. Ajoutez des prix pour aider.';

  @override
  String get trendsMine => 'Mes scans';

  @override
  String trendsBasedOn(int prices, int products, int stores) {
    return 'Prix : $prices · Produits : $products · Magasins : $stores';
  }

  @override
  String get catDairy => 'Laitages';

  @override
  String get catBakery => 'Boulangerie';

  @override
  String get catMeat => 'Viande et poisson';

  @override
  String get catPantry => 'Épicerie';

  @override
  String get catFrozen => 'Surgelés';

  @override
  String get catDrinks => 'Boissons';

  @override
  String get catSnacks => 'En-cas';

  @override
  String get catHousehold => 'Entretien';

  @override
  String get catPersonal => 'Hygiène';

  @override
  String get catBaby => 'Bébé et animaux';

  @override
  String get catOther => 'Autres';

  @override
  String get meDistanceUnits => 'Unité de distance';

  @override
  String get meKilometres => 'Kilomètres';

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
    return 'Terminé. $saved.';
  }

  @override
  String get checkBackToScan => 'Retour au scan';

  @override
  String get goalTitle => 'Notre objectif';

  @override
  String get goalOpenHeading =>
      'Un relevé ouvert de ce que les choses coûtent vraiment';

  @override
  String get goalOpenBody =>
      'Price Scout sert à constituer un relevé collaboratif de vrais prix en rayon, collectés par des gens comme vous, une étiquette à la fois. Il est indépendant de tout gouvernement et de toute entreprise.';

  @override
  String get goalIndependentBody =>
      'Les chiffres officiels de l\'inflation viennent des gouvernements et de grandes organisations, et peuvent être tardifs, lissés ou difficiles à vérifier. Nous pensons que chacun devrait pouvoir voir ce que font réellement les prix.';

  @override
  String get goalHowHeading => 'Comment ça marche';

  @override
  String get goalHowBody =>
      'Chaque prix que vous scannez ajoute un petit élément à une image commune. Avec le temps, ces éléments montrent comment le prix d\'un même produit évolue, de magasin en magasin et de mois en mois.';

  @override
  String get goalAheadHeading => 'Où nous allons';

  @override
  String get goalAheadWorld => 'Collecter des prix dans le monde entier.';

  @override
  String get goalAheadCompare =>
      'Comparer les produits d\'une même entreprise entre régions et pays.';

  @override
  String get goalAheadMonitor =>
      'Suivre l\'inflation et la réduflation dans le temps, avec des outils que chacun peut utiliser.';

  @override
  String get goalClosing =>
      'Nous voulons collecter le moins possible de données sur vous. La rubrique Confidentialité dit exactement ce que nous conservons.';

  @override
  String get storeTagBarcode =>
      'Les étiquettes de prix affichent le code-barres du produit';

  @override
  String get detailTitle => 'Détails du produit';

  @override
  String get detailBrand => 'Marque';

  @override
  String get detailBarcode => 'Code-barres';

  @override
  String get detailShopCode => 'Code magasin';

  @override
  String get detailGrade => 'Catégorie';

  @override
  String get detailLowest => 'Le plus bas';

  @override
  String get detailHighest => 'Le plus haut';

  @override
  String get detailLatest => 'Dernier prix';

  @override
  String get detailStores => 'Magasins';

  @override
  String detailPerPack(String price, String currency, String size) {
    return 'Environ $price $currency pour $size';
  }

  @override
  String get detailRegularOnly =>
      'Prix normaux des 180 derniers jours. Les promotions et prix avec carte ne comptent pas.';

  @override
  String detailSince(String change, String month) {
    return '$change depuis $month';
  }

  @override
  String detailScansNote(int count) {
    return 'Vos $count derniers prix enregistrés ont été parcourus.';
  }

  @override
  String detailLabelUnitPrice(String price) {
    return 'Prix à l’unité sur l’étiquette : $price';
  }

  @override
  String get storeWhichOne => 'Dans quel magasin êtes-vous ?';

  @override
  String get storeNoneOfThese => 'Aucun de ceux-ci';

  @override
  String get offlineBanner =>
      'Connexion impossible. Les scans sont enregistrés et envoyés plus tard.';

  @override
  String offlineWaiting(int count) {
    return 'En attente d’envoi : $count';
  }

  @override
  String get meDebugging => 'Débogage';

  @override
  String get meDebuggingDetail =>
      'Outils supplémentaires pour étudier les problèmes de l’application.';

  @override
  String get fixSavePhoto => 'Enregistrer la photo sur le téléphone';

  @override
  String get fixPhotoSaved => 'Photo enregistrée dans Pictures/Price Scout.';

  @override
  String get fixPhotoNotSaved => 'Impossible d’enregistrer la photo.';

  @override
  String detailShelfFor(String price, String currency, String size) {
    return '$price $currency pour $size';
  }

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesIntro =>
      'Écrivez-nous pour signaler un problème ou proposer une idée. Nos réponses apparaissent ici. L’appli cherche des réponses au démarrage, puis une fois par heure tant qu’elle est ouverte.';

  @override
  String get messagesEmpty => 'Aucun message pour le moment.';

  @override
  String get messagesHint => 'Votre message';

  @override
  String get messagesSend => 'Envoyer';

  @override
  String get messagesYou => 'Vous';

  @override
  String get messagesNew => 'Nouveau';

  @override
  String get messagesLimited =>
      'Vous avez envoyé beaucoup de messages aujourd’hui. Merci d’attendre une réponse.';

  @override
  String get messagesSendFailed =>
      'Le message n’a pas été envoyé. Vérifiez votre connexion et réessayez.';

  @override
  String get privacyMessagesHeading => 'Messages que vous nous écrivez';

  @override
  String get privacyMessagesBody =>
      'Si vous nous écrivez depuis l’écran Profil, nous conservons votre message et notre réponse avec votre identifiant aléatoire, afin de pouvoir vous répondre. N’indiquez dans un message ni votre nom, ni vos coordonnées, ni rien de privé. Nous seuls pouvons les lire ; elles ne sont jamais montrées à d’autres personnes. Nous les conservons jusqu’à ce que vous supprimiez vos données.';
}
