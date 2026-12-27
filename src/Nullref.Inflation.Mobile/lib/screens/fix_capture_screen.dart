import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../services/api_client.dart';
import '../services/camera_service.dart';
import '../services/capture_queue.dart';
import '../services/device_prefs.dart';
import '../services/inflation_api.dart';
import '../services/photo_saver.dart';
import '../services/waiting_captures.dart';
import '../utils/server_text.dart';
import '../utils/batch_review.dart';
import '../theme/app_theme.dart';
import '../utils/entry_validation.dart';
import '../utils/formatters.dart';
import '../utils/gtin.dart';
import '../widgets/discard.dart';
import '../widgets/entry_form.dart';
import '../widgets/field_mark.dart';
import '../widgets/tag_details.dart';
import '../widgets/state_views.dart';
import '../widgets/action_row.dart';

/// [Capture.productGtin] as it was scanned, when it came from the shelf tag.
String? _verifiedCode(Capture c) {
  final gtin = c.productGtin;
  if (gtin == null) return null;
  final shelf = c.scannedBarcode;
  return shelf != null && validGtin(shelf) == gtin ? shelf : gtin;
}

/// The tag's code standing in as the product's: the chain's tags are trusted
/// to print it, it is a product code, and none was read from the package.
String? _codeFromTrustedTag(Capture c) =>
    c.productBarcode == null &&
        c.tagBarcodeIsProductCode &&
        isProductCode(c.scannedBarcode ?? '')
    ? c.scannedBarcode
    : null;

/// The entered fields of a server capture, as the form holds them.
CaptureFields fieldsOf(Capture c) => CaptureFields(
  scannedBarcode: c.scannedBarcode,
  // A code verified from the tag is the product's barcode too.
  productBarcode:
      c.productBarcode ?? _codeFromTrustedTag(c) ?? _verifiedCode(c),
  price: c.price == null ? null : formatAmount(c.price!, c.currencyCode),
  depositAmount: c.depositAmount == null
      ? null
      : formatAmount(c.depositAmount!, c.currencyCode),
  currencyCode: c.currencyCode,
  priceType: c.priceType == PriceType.unknown ? null : c.priceType,
  name: c.name,
  nameEn: c.nameEn,
  brand: c.brand,
  quantity: c.quantity == null ? null : formatNumber(c.quantity!),
  unit: c.unit == UnitType.unknown ? null : c.unit,
  unitPriceLabel: c.unitPriceLabel == null
      ? null
      : formatAmount(c.unitPriceLabel!, c.currencyCode),
);

/// What verifying a capture as it was read sends back. A code filled in from
/// the tag is left out, as on the Verify screen: the server takes it itself.
CaptureFields verifiedAsRead(Capture c) {
  final fields = fieldsOf(c);
  return _codeFromTrustedTag(c) == null
      ? fields
      : fields.withoutProductBarcode();
}

/// Why a trusted chain's tag gave no product code, or null when it did or the
/// chain is not trusted.
String? tagCodeProblem(String shelfCode) {
  final code = shelfCode.trim();
  if (code.isEmpty) return l10n.fixNoTagNumber;
  if (isProductCode(code)) return null;
  return validGtin(code) == null
      ? l10n.fixShelfCodeBadCheckDigit(code)
      : l10n.fixShelfCodeShopNumber(code);
}

/// Verifies a capture the server is holding ([captureId]), pre-filled with
/// what was read from its photo, or edits one still waiting on this phone
/// ([queuedId]).
class FixCaptureScreen extends StatefulWidget {
  const FixCaptureScreen({
    super.key,
    this.captureId,
    this.queuedId,
    this.onlyAmber = false,
  }) : assert((captureId == null) != (queuedId == null));

  final String? captureId;
  final String? queuedId;

  /// Move on only to captures that need a look, as from a batch.
  final bool onlyAmber;

  @override
  State<FixCaptureScreen> createState() => _FixCaptureScreenState();
}

class _FixCaptureScreenState extends State<FixCaptureScreen> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final EntryController _entry = EntryController();

  bool _loading = true;
  bool _saving = false;
  String? _loadError;
  String? _saveError;
  List<String> _reasons = const [];
  bool _editable = true;
  bool _priceRequired = false;

  /// The server's capture as it was read, for where its barcodes came from.
  Capture? _capture;

  /// Every barcode decoded in a queued capture's photo, kept through an edit.
  String? _detected;
  CaptureQueue? _heldIn;

  /// The capture on screen; after Verify or Discard it is the next one.
  late String? _captureId = widget.captureId;
  String? _clientId;
  File? _photo;

  /// How many have been dealt with since the screen opened.
  int _done = 0;
  final Set<String> _dealtWith = {};

  CaptureTag? _tag;
  DateTime? _takenAt;
  bool _tagsCarryProductCode = false;

  /// The product code filled in from the tag, until the person scans or types
  /// another. It is not sent as a code read from the package: it would count
  /// as evidence that the chain's tags match, which nobody has checked.
  String? _filledFromTag;

  /// The product code copied from the shelf code by the person.
  String? _copiedShelfCode;
  List<ProductSuggestion> _suggestions = const [];

  /// What the server said about each value, and the values it said it of.
  Map<String, String> _checks = const {};
  Map<String, String> _loaded = const {};

  @override
  void initState() {
    super.initState();
    // The marks follow what is in the fields.
    for (final field in [
      _entry.name,
      _entry.nameEn,
      _entry.brand,
      _entry.quantity,
      _entry.price,
      _entry.deposit,
      _entry.currency,
      _entry.barcode,
      _entry.productBarcode,
    ]) {
      field.addListener(_redraw);
    }
    _entry.barcode.addListener(_followShelfCode);
    unawaited(_load());
  }

  void _redraw() {
    if (mounted && !_loading) setState(() {});
  }

  void _followShelfCode() {
    if (_loading || !_stillFromTag) return;
    final shelf = _entry.barcode.text.trim();
    if (shelf == _filledFromTag) return;
    _filledFromTag = isProductCode(shelf) ? shelf : '';
    _entry.productBarcode.text = _filledFromTag!;
  }

  Map<String, String> _values() => {
    'name': _entry.name.text.trim(),
    'nameEn': _entry.nameEn.text.trim(),
    'brand': _entry.brand.text.trim(),
    'size': _entry.quantity.text.trim(),
    'unit': _entry.unit?.wire ?? '',
    'price': _entry.price.text.trim(),
    'deposit': _entry.deposit.text.trim(),
    'currency': _entry.currency.text.trim(),
    'barcode': _entry.barcode.text.trim(),
    'productBarcode': _entry.productBarcode.text.trim(),
  };

  /// A mark is only given where there is something to go on: an empty field,
  /// a barcode's check digit, or what the server said of an unchanged value.
  Map<String, FieldMark> _marks() {
    if (!_verifying) return const {};
    final values = _values();
    final marks = <String, FieldMark>{};
    for (final MapEntry(:key, :value) in values.entries) {
      final isCode = key == 'barcode' || key == 'productBarcode';
      if (isCode) {
        if (value.isNotEmpty) {
          marks[key] =
              (key == 'barcode'
                  ? validGtin(value) == null
                  : !isProductCode(value))
              ? FieldMark.check
              : FieldMark.confident;
        } else if (key == 'productBarcode' && _hasNoProductCode) {
          marks[key] = FieldMark.notRead;
        }
      } else if (value.isEmpty && key == 'deposit') {
        // Most things carry none, so an empty one is not a gap.
      } else if (value.isEmpty) {
        marks[key] = FieldMark.notRead;
      } else if (value == _loaded[key] && _checks[key] != null) {
        marks[key] = _checks[key] == 'confident'
            ? FieldMark.confident
            : FieldMark.check;
      }
    }
    // A box that is not on screen has nothing to check.
    if (_englishLabel) marks.remove('nameEn');
    return marks;
  }

  /// The label is in English already, so there is no second name to show.
  bool get _englishLabel => _capture?.nameLanguage == 'en';

  /// With no English box, a corrected name is the English name too.
  void _keepEnglishName() {
    if (!_englishLabel) return;
    final name = _entry.name.text.trim();
    _entry.nameEn.text = name == _loaded['name'] ? _loaded['nameEn']! : name;
  }

  /// How many values want a look. A brand or English name that simply is not
  /// there does not count.
  int _toCheck(Map<String, FieldMark> marks) => marks.entries
      .where(
        (m) =>
            m.value == FieldMark.check ||
            m.value == FieldMark.notRead &&
                m.key != 'brand' &&
                m.key != 'nameEn',
      )
      .length;

  @override
  void dispose() {
    _heldIn?.release(widget.queuedId!);
    _entry.dispose();
    super.dispose();
  }

  Future<void> _discard() async {
    if (!await confirmDiscard(context) || !mounted) return;
    final api = context.read<InflationApi>();
    final held = context.read<WaitingCaptures>();
    setState(() {
      _saving = true;
      _saveError = null;
    });
    try {
      await api.deleteCapture(_captureId!);
      if (mounted) _next(held);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _saveError = e is ApiException
            ? e.message
            : context.l10n.fixCouldNotDiscard;
      });
    }
  }

  Future<void> _load() async {
    final queuedId = widget.queuedId;
    if (queuedId != null) {
      final queue = context.read<CaptureQueue>();
      final item = queue.isUploading(queuedId) ? null : queue.item(queuedId);
      if (item != null) {
        _heldIn = queue..hold(queuedId);
        _entry.fill(item.fields);
        _detected = item.fields.detectedBarcodes;
        if (item.fields.currencyCode == null) {
          _entry.suggestCurrency(item.store.countryCode);
        }
        _photo = queue.keptPhoto(queuedId);
      }
      setState(() {
        _editable = item != null;
        _reasons = [?item?.lastError];
        _loading = false;
      });
      return;
    }

    final api = context.read<InflationApi>();
    final queue = context.read<CaptureQueue>();
    final id = _captureId!;
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final capture = await api.capture(id);
      if (!mounted || id != _captureId) return;
      _entry.fill(fieldsOf(capture));
      // Verify is where the price is first asked for, so it must be there.
      _priceRequired = true;
      if (capture.currencyCode == null) {
        _entry.currencyEdited = false;
        _entry.suggestCurrency(capture.storeCountryCode);
      }
      _checks = capture.fieldChecks;
      _loaded = _values();
      _capture = capture;
      _tag = capture.tag;
      _takenAt = capture.observedAt;
      _tagsCarryProductCode = capture.tagBarcodeIsProductCode;
      _suggestions = capture.suggestions;
      _filledFromTag = _codeFromTrustedTag(capture);
      setState(() {
        _clientId = capture.clientCaptureId;
        _photo = queue.keptPhoto(capture.clientCaptureId);
        _reasons = capture.reviewReasons;
        _editable = capture.status.waitsForContributor;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e is ApiException
            ? e.message
            : context.l10n.fixCouldNotRead;
        _loading = false;
      });
    }
  }

  /// The product's own barcode, scanned with the product in hand.
  Future<void> _scanProduct() async {
    final text = await context.read<CameraService>().scanBarcode(
      context,
      title: context.l10n.fixScanTitle,
      productOnly: true,
    );
    if (text == null || !mounted) return;
    setState(() {
      // Seen on the package, even when it is the tag's number.
      _filledFromTag = null;
      _entry.productBarcode.text = text;
      _saveError = null;
    });
  }

  /// The package often carries the tag's number: offered, never assumed.
  bool get _canUseShelfCode =>
      _verifying &&
      _entry.productBarcode.text.trim().isEmpty &&
      isProductCode(_entry.barcode.text.trim());

  Widget _useShelfCode(BuildContext context) {
    final code = _entry.barcode.text.trim();
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        key: const Key('useShelfCode'),
        // A link, not one of the screen's buttons: no outline.
        style: TextButton.styleFrom(
          minimumSize: const Size(AppTheme.touchMin, AppTheme.touchMin),
          padding: EdgeInsets.zero,
          side: BorderSide.none,
        ),
        onPressed: () => setState(() {
          _filledFromTag = null;
          _copiedShelfCode = code;
          _entry.productBarcode.text = code;
          _saveError = null;
        }),
        child: Text(
          context.l10n.fixUseShelfCode(code),
          style: const TextStyle(decoration: TextDecoration.underline),
        ),
      ),
    );
  }

  /// A price can only be recorded against a product code, or a shelf code that
  /// may be one; otherwise the server would only send it back.
  bool get _hasNoProductCode =>
      _entry.productBarcode.text.trim().isEmpty &&
      !isProductCode(_entry.barcode.text);

  /// The pair of codes the person has already decided between.
  String? _keptBoth;

  String get _codes =>
      '${_entry.barcode.text.trim()}|${_entry.productBarcode.text.trim()}';

  /// Two real codes that disagree wait for the person: neither is picked here.
  bool get _mustChoose =>
      _verifying &&
      _keptBoth != _codes &&
      barcodesDiffer(
        _entry.barcode.text.trim(),
        _entry.productBarcode.text.trim(),
      );

  Widget _choice(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onTertiaryContainer;
    final style = OutlinedButton.styleFrom(
      foregroundColor: color,
      side: BorderSide(color: color, width: AppTheme.buttonBorder),
    );
    return Card(
      key: const Key('barcodeChoice'),
      color: theme.colorScheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppTheme.space2,
          children: [
            Text(
              context.l10n.fixBarcodesDiffer,
              style: theme.textTheme.titleMedium?.copyWith(color: color),
            ),
            Text(
              context.l10n.fixBothCodes(
                _entry.barcode.text.trim(),
                _entry.productBarcode.text.trim(),
              ),
              style: theme.textTheme.bodyMedium?.copyWith(color: color),
            ),
            OutlinedButton(
              style: style,
              onPressed: () => setState(() {
                _entry.productBarcode.text = _entry.barcode.text.trim();
                _saveError = null;
              }),
              child: Text(context.l10n.fixUseTagCode),
            ),
            OutlinedButton(
              style: style,
              onPressed: () => setState(() {
                _keptBoth = _codes;
                _saveError = null;
              }),
              child: Text(context.l10n.fixUseProductCode),
            ),
          ],
        ),
      ),
    );
  }

  /// How the code in [field] was come by, while it is still the one read.
  String? _sourceNote(
    TextEditingController field,
    String? loaded,
    String? source,
  ) {
    if (!_verifying || loaded == null || field.text.trim() != loaded) {
      return null;
    }
    return switch (source) {
      'Decoded' => context.l10n.fixDecodedFromPhoto,
      'PrintedDigits' => context.l10n.fixReadFromDigits,
      _ => null,
    };
  }

  bool get _codesMatch {
    final capture = _capture;
    return capture != null &&
        capture.barcodesMatch &&
        _entry.barcode.text.trim() == capture.scannedBarcode &&
        _entry.productBarcode.text.trim() == capture.productBarcode;
  }

  /// Where the product code on screen came from, or null when there is none.
  String? get _codeSource {
    if (!_verifying) return null;
    final fromTag = context.l10n.fixFromTag;
    if (_stillFromTag && _filledFromTag!.isNotEmpty) return fromTag;
    if (_entry.productBarcode.text.trim().isNotEmpty) {
      if (_entry.productBarcode.text.trim() == _copiedShelfCode) {
        return context.l10n.fixCopiedFromShelf;
      }
      // A code read from the photo says so under its own field.
      if (_sourceNote(
            _entry.productBarcode,
            _capture?.productBarcode,
            _capture?.productBarcodeSource,
          ) !=
          null) {
        return null;
      }
      return context.l10n.fixScannedFromProduct;
    }
    return _tagsCarryProductCode && isProductCode(_entry.barcode.text.trim())
        ? fromTag
        : null;
  }

  bool get _stillFromTag =>
      _filledFromTag != null &&
      _entry.productBarcode.text.trim() == _filledFromTag;

  Future<void> _save() async {
    if (_mustChoose || !_form.currentState!.validate()) return;
    if (_verifying && _hasNoProductCode) {
      setState(() => _saveError = context.l10n.fixScanToVerify);
      return;
    }
    _keepEnglishName();
    var fields = _entry.toFields(includeProduct: true).withDetected(_detected);
    // The server takes the tag's code itself, so a corrected shelf code is
    // the one used.
    if (_stillFromTag) fields = fields.withoutProductBarcode();
    final queuedId = widget.queuedId;
    final queue = context.read<CaptureQueue>();
    final api = context.read<InflationApi>();
    final held = context.read<WaitingCaptures>();
    final alreadySent = context.l10n.fixAlreadySent;
    setState(() {
      _saving = true;
      _saveError = null;
    });
    try {
      if (queuedId != null) {
        if (!await queue.edit(queuedId, fields)) {
          throw ApiException(0, alreadySent);
        }
        queue.release(queuedId);
        unawaited(queue.flush());
      } else {
        await api.updateCapture(_captureId!, fields);
        if (mounted) _next(held);
        return;
      }
      if (mounted) context.pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _saveError = e is ApiException
            ? e.message
            : context.l10n.fixCouldNotSave;
      });
    }
  }

  /// The one on screen is verified or discarded: its photo goes, and the
  /// next waiting one opens, or the screen closes when there is none.
  void _next(WaitingCaptures held) {
    final queue = context.read<CaptureQueue>();
    final client = _clientId;
    if (client != null) queue.forgetPhoto(client);
    _dealtWith.add(_captureId!);
    held.remove(_captureId!);
    final next = held.items
        .where((c) => !_dealtWith.contains(c.captureId))
        .where(
          (c) => !widget.onlyAmber || !isClean(c) && !isPriceDiscrepancy(c),
        )
        .firstOrNull;
    if (next == null) {
      context.pop(client ?? true);
      return;
    }
    _done++;
    setState(() {
      _captureId = next.captureId;
      _clientId = null;
      _photo = null;
      _saving = false;
      _reasons = const [];
      _editable = true;
    });
    unawaited(_load());
  }

  /// A capture on the server is verified; one still on the phone is only
  /// edited, since nothing has read it yet.
  bool get _verifying => widget.captureId != null;

  @override
  Widget build(BuildContext context) {
    final ready = !_loading && _loadError == null && _editable;
    // Those still to do, the one on screen included.
    final left = _verifying
        ? context.watch<WaitingCaptures>().items.where(
            (c) => !_dealtWith.contains(c.captureId),
          )
        : const <Capture>[];
    final count = left.any((c) => c.captureId == _captureId)
        ? left.length
        : left.length + 1;
    final total = _done + count;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _verifying
                  ? context.l10n.fixTitleVerify
                  : context.l10n.fixTitleEditBarcodes,
            ),
            if (_verifying && total > 1)
              Text(
                context.l10n.fixNextOf(total, _done + 1),
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ),
      ),
      // The button is under the scrolling part, so it stays in reach and
      // rides above the keyboard.
      body: Column(
        children: [
          Expanded(child: _body()),
          if (ready) _bottom(),
        ],
      ),
    );
  }

  Widget _bottom() => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.space4,
        AppTheme.space2,
        AppTheme.space4,
        AppTheme.space3,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_saveError != null) InlineAlert(message: _saveError!),
          if (_verifying)
            ActionRow(
              dismiss: TextButton(
                style: discardStyle(context),
                onPressed: _saving ? null : _discard,
                child: Text(context.l10n.commonDiscard),
              ),
              confirm: _saveButton(),
            )
          else
            _saveButton(),
        ],
      ),
    ),
  );

  Widget _saveButton() => FilledButton(
    key: const Key('verify'),
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(AppTheme.touchMin),
    ),
    onPressed: _saving || _mustChoose ? null : _save,
    child: Text(
      _verifying ? context.l10n.commonVerify : context.l10n.fixSaveChanges,
    ),
  );

  /// The file name carries the capture's ID, to find its record again.
  Future<void> _savePhoto(File photo) async {
    final messenger = ScaffoldMessenger.of(context);
    final t = context.l10n;
    final saved = await savePhotoToPhone(
      photo,
      'price-scout-${_captureId ?? widget.queuedId}.jpg',
    );
    messenger.showSnackBar(
      // Short: it covers the Verify button.
      SnackBar(
        duration: const Duration(seconds: 2),
        content: Text(saved ? t.fixPhotoSaved : t.fixPhotoNotSaved),
      ),
    );
  }

  Widget _photoView(File photo) => Card(
    clipBehavior: Clip.antiAlias,
    child: SizedBox(
      height: 300,
      child: Stack(
        fit: StackFit.expand,
        children: [
          InteractiveViewer(
            maxScale: 5,
            child: Image.file(
              photo,
              key: const Key('photo'),
              fit: BoxFit.contain,
              cacheWidth: 1200,
              semanticLabel: context.l10n.fixPhotoLabel,
              errorBuilder: (_, _, _) =>
                  Center(child: Text(context.l10n.fixPhotoError)),
            ),
          ),
          // Over the picture, so it stays put while the picture is zoomed.
          if (context.watch<DevicePrefs>().debugging)
            PositionedDirectional(
              top: AppTheme.space2,
              end: AppTheme.space2,
              child: IconButton.filledTonal(
                key: const Key('savePhoto'),
                tooltip: context.l10n.fixSavePhoto,
                onPressed: () => unawaited(_savePhoto(photo)),
                icon: const Icon(Icons.download),
              ),
            ),
        ],
      ),
    ),
  );

  Widget _summary(int count) => Padding(
    padding: const EdgeInsets.only(bottom: AppTheme.space2),
    child: Text(
      context.l10n.fixFieldsToCheck(count),
      key: const Key('toCheck'),
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: Theme.of(context).colorScheme.primary,
      ),
    ),
  );

  Widget _body() {
    if (_loading) return const LoadingView();
    if (_loadError != null) {
      return ErrorView(message: _loadError!, onRetry: _load);
    }
    if (!_editable) {
      return EmptyView(
        icon: Icons.lock_outline,
        message: context.l10n.fixNotEditable,
      );
    }
    final marks = _marks();
    final toCheck = _toCheck(marks);
    return SingleChildScrollView(
      // A new capture starts at the top, with fresh fields.
      key: ValueKey(_captureId),
      padding: const EdgeInsets.all(AppTheme.space4),
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_photo case final photo?) ...[
              _photoView(photo),
              if (_takenAt case final takenAt? when _verifying)
                Padding(
                  padding: const EdgeInsets.only(top: AppTheme.space2),
                  child: Text(
                    context.l10n.fixPhotoTaken(
                      formatDateTime(context, takenAt),
                    ),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: AppTheme.space3),
            ],
            if (toCheck > 0) _summary(toCheck),
            for (final reason in _reasons)
              // The card below says this one, with the choices.
              if (!_verifying ||
                  !reason.startsWith('Tag and product barcodes differ'))
                InlineAlert(message: serverText(reason)),
            // What put it in the "need a look" list, when the server gave no
            // reason of its own (a sale date, a doubtful value).
            if (_verifying && _capture != null && _reasons.isEmpty)
              if (lookReason(_capture!) case final why when why.isNotEmpty)
                InlineAlert(key: const Key('lookReason'), message: why),
            if (_mustChoose) _choice(context),
            if (_verifying)
              TagDetails(
                tag: _tag,
                suggestions: _suggestions,
                productBarcode: _entry.productBarcode.text,
                currencyCode: _entry.currency.text,
                price: _entry.price.text,
                onUse: (code) => setState(() {
                  _entry.productBarcode.text = code;
                  _saveError = null;
                }),
              ),
            if (_reasons.isNotEmpty) const SizedBox(height: AppTheme.space3),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.space3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // The product details are asked for only here, once the
                    // server has read what it can.
                    if (_verifying) ...[
                      ProductFields(
                        entry: _entry,
                        required: false,
                        sideBySide: true,
                        english: !_englishLabel,
                        marks: marks,
                        onUnit: _redraw,
                      ),
                      const SizedBox(height: AppTheme.space3),
                    ],
                    // A capture still on the phone has not been read, so only
                    // its barcodes can be put right.
                    if (_verifying) ...[
                      PriceFields(
                        entry: _entry,
                        priceRequired: _priceRequired,
                        bare: true,
                        marks: marks,
                        deposit: true,
                      ),
                      const SizedBox(height: AppTheme.space3),
                    ],
                    TextFormField(
                      key: const Key('barcode'),
                      controller: _entry.barcode,
                      keyboardType: TextInputType.number,
                      decoration: marked(
                        context,
                        InputDecoration(
                          helperText: _sourceNote(
                            _entry.barcode,
                            _capture?.scannedBarcode,
                            _capture?.tagBarcodeSource,
                          ),
                          labelText: context.l10n.fixShelfCodeLabel,
                          errorMaxLines: 3,
                        ),
                        marks['barcode'],
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) => barcodeError(value ?? ''),
                    ),
                    const SizedBox(height: AppTheme.space3),
                    TextFormField(
                      key: const Key('productBarcode'),
                      controller: _entry.productBarcode,
                      keyboardType: TextInputType.number,
                      decoration: marked(
                        context,
                        InputDecoration(
                          labelText: context.l10n.fixProductBarcodeLabel,
                          helperText: _sourceNote(
                            _entry.productBarcode,
                            _capture?.productBarcode,
                            _capture?.productBarcodeSource,
                          ),
                          errorMaxLines: 3,
                        ),
                        marks['productBarcode'],
                      ),
                      // Said as soon as it is typed or pasted, not only on save.
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) => productBarcodeError(value ?? ''),
                    ),
                    if (_canUseShelfCode) _useShelfCode(context),
                    if (_codesMatch) ...[
                      const SizedBox(height: AppTheme.space2),
                      Row(
                        key: const Key('barcodesMatch'),
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: 18,
                            color: Theme.of(
                              context,
                            ).colorScheme.onPrimaryContainer,
                          ),
                          const SizedBox(width: AppTheme.space2),
                          Expanded(
                            child: Text(
                              context.l10n.fixBarcodesMatch,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimaryContainer,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (_codeSource case final source?) ...[
                      const SizedBox(height: AppTheme.space2),
                      Text(
                        source,
                        key: const Key('codeSource'),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                    if (_verifying && _hasNoProductCode) ...[
                      const SizedBox(height: AppTheme.space2),
                      Text(
                        [
                          if (_tagsCarryProductCode)
                            ?tagCodeProblem(_entry.barcode.text),
                          context.l10n.fixNoProductCode,
                        ].join(' '),
                        key: const Key('noProductCode'),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: AppTheme.space2),
                      OutlinedButton.icon(
                        onPressed: _scanProduct,
                        icon: const Icon(Icons.qr_code_scanner),
                        label: Text(context.l10n.fixScanProductButton),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
