import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../models/constants.dart';
import '../theme/app_theme.dart';
import '../utils/currency.dart';
import '../utils/decimal.dart';
import '../utils/entry_validation.dart';
import '../utils/formatters.dart';
import 'field_mark.dart';

/// The state of the entry fields, shared by new captures and corrections.
class EntryController {
  /// The shelf tag's barcode.
  final TextEditingController barcode = TextEditingController();

  /// The package's barcode.
  final TextEditingController productBarcode = TextEditingController();
  final TextEditingController price = TextEditingController();
  final TextEditingController deposit = TextEditingController();

  /// Whether the fields came with a deposit, so that emptying it is sent as
  /// none rather than left for the photo to fill again.
  bool hadDeposit = false;
  final TextEditingController currency = TextEditingController();
  final TextEditingController unitPriceLabel = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController nameEn = TextEditingController();
  final TextEditingController brand = TextEditingController();
  final TextEditingController quantity = TextEditingController();

  PriceType priceType = PriceType.regular;
  UnitType? unit;

  /// Whether the person picked a price type, rather than leaving the default.
  bool priceTypeChosen = false;
  bool currencyEdited = false;

  /// Changes when the product fields are emptied, so that a dropdown holding
  /// its own selection is rebuilt.
  int productGeneration = 0;

  List<TextEditingController> get _all => [
    barcode,
    productBarcode,
    price,
    deposit,
    currency,
    unitPriceLabel,
    name,
    nameEn,
    brand,
    quantity,
  ];

  void suggestCurrency(String? countryCode) {
    if (!currencyEdited) {
      currency.text = currencyForCountry(countryCode) ?? '';
    }
  }

  void fill(CaptureFields fields) {
    barcode.text = fields.scannedBarcode ?? '';
    productBarcode.text = fields.productBarcode ?? '';
    price.text = fields.price ?? '';
    deposit.text = fields.depositAmount ?? '';
    hadDeposit = fields.depositAmount != null;
    currency.text = fields.currencyCode ?? '';
    unitPriceLabel.text = fields.unitPriceLabel ?? '';
    name.text = fields.name ?? '';
    nameEn.text = fields.nameEn ?? '';
    brand.text = fields.brand ?? '';
    quantity.text = fields.quantity ?? '';
    final type = fields.priceType;
    priceTypeChosen = type != null && type != PriceType.unknown;
    priceType = priceTypeChosen ? type! : PriceType.regular;
    unit = fields.unit == UnitType.unknown ? null : fields.unit;
  }

  void clearProduct() {
    name.clear();
    nameEn.clear();
    brand.clear();
    quantity.clear();
    unit = null;
    productGeneration++;
  }

  /// Ready for the next item. The currency stays, as the store does.
  void clear() {
    barcode.clear();
    productBarcode.clear();
    price.clear();
    deposit.clear();
    hadDeposit = false;
    unitPriceLabel.clear();
    clearProduct();
    priceType = PriceType.regular;
    priceTypeChosen = false;
  }

  /// Only valid after the form has validated. Empty fields are left out so
  /// that a default is never sent as something the person typed.
  CaptureFields toFields({required bool includeProduct}) {
    String? text(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    final code = text(currency)?.toUpperCase();
    final amount = text(price) == null
        ? null
        : parseDecimal(price.text, maxDecimals: currencyDecimals(code ?? ''));
    final paid = isNoDeposit(deposit.text)
        ? (hadDeposit || deposit.text.trim().isNotEmpty ? '0' : null)
        : parseDecimal(deposit.text, maxDecimals: currencyDecimals(code ?? ''));
    return CaptureFields(
      depositAmount: paid,
      scannedBarcode: text(barcode)?.replaceAll(RegExp(r'[^0-9]'), ''),
      productBarcode: text(productBarcode)?.replaceAll(RegExp(r'[^0-9]'), ''),
      price: amount,
      currencyCode: amount == null ? null : code,
      priceType: amount != null || priceTypeChosen ? priceType : null,
      unitPriceLabel: text(unitPriceLabel) == null
          ? null
          : parseDecimal(unitPriceLabel.text, maxDecimals: 4),
      name: includeProduct ? text(name) : null,
      nameEn: includeProduct ? text(nameEn) : null,
      brand: includeProduct ? text(brand) : null,
      quantity: !includeProduct || text(quantity) == null
          ? null
          : parseDecimal(quantity.text, maxDecimals: quantityDecimals(unit)),
      unit: includeProduct ? unit : null,
    );
  }

  void dispose() {
    for (final controller in _all) {
      controller.dispose();
    }
  }
}

const TextInputType _decimalKeyboard = TextInputType.numberWithOptions(
  decimal: true,
);

class PriceFields extends StatefulWidget {
  const PriceFields({
    super.key,
    required this.entry,
    required this.priceRequired,
    this.bare = false,
    this.marks = const {},
    this.deposit = false,
  });

  /// Whether a deposit can be seen and added here.
  final bool deposit;

  final Map<String, FieldMark> marks;

  /// Without a card of its own, when the screen already has one around it.
  final bool bare;

  final EntryController entry;
  final bool priceRequired;

  @override
  State<PriceFields> createState() => _PriceFieldsState();
}

class _PriceFieldsState extends State<PriceFields> {
  bool _addingDeposit = false;

  /// The field once there is a deposit or one is asked for, with what is paid
  /// at the till: the price on record never includes it.
  Widget _deposit(EntryController entry) {
    if (!_addingDeposit && !entry.hadDeposit && entry.deposit.text.isEmpty) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: () => setState(() => _addingDeposit = true),
          icon: const Icon(Icons.add),
          label: Text(context.l10n.entryAddDeposit),
        ),
      );
    }
    return ListenableBuilder(
      listenable: Listenable.merge([
        entry.price,
        entry.deposit,
        entry.currency,
      ]),
      builder: (context, _) {
        final code = entry.currency.text.trim().toUpperCase();
        final price = parseDecimal(entry.price.text, maxDecimals: 4);
        final paid = parseDecimal(entry.deposit.text, maxDecimals: 4);
        final total = price == null || paid == null
            ? null
            : formatAmount(double.parse(price) + double.parse(paid), code);
        return TextFormField(
          key: const Key('deposit'),
          controller: entry.deposit,
          keyboardType: _decimalKeyboard,
          decoration: marked(
            context,
            InputDecoration(
              labelText: context.l10n.entryDeposit,
              helperText: total == null
                  ? null
                  : context.l10n.entryAtCheckout(total, code).trim(),
            ),
            widget.marks['deposit'],
          ),
          validator: (value) => depositError(value ?? '', entry.currency.text),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    Widget framed(Widget child) => widget.bare
        ? child
        : Card(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.space3),
              child: child,
            ),
          );
    return framed(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  key: const Key('price'),
                  controller: entry.price,
                  keyboardType: _decimalKeyboard,
                  decoration: marked(
                    context,
                    InputDecoration(
                      labelText: context.l10n.entryPrice,
                      errorMaxLines: 3,
                    ),
                    widget.marks['price'],
                  ),
                  validator: (value) => priceError(
                    value ?? '',
                    entry.currency.text,
                    required: widget.priceRequired,
                  ),
                ),
              ),
              const SizedBox(width: AppTheme.space3),
              Expanded(
                child: TextFormField(
                  key: const Key('currency'),
                  controller: entry.currency,
                  textCapitalization: TextCapitalization.characters,
                  autocorrect: false,
                  decoration: marked(
                    context,
                    InputDecoration(labelText: context.l10n.entryCurrency),
                    widget.marks['currency'],
                  ),
                  onChanged: (_) => entry.currencyEdited = true,
                  validator: (value) => currencyError(
                    value ?? '',
                    needed: entry.price.text.trim().isNotEmpty,
                  ),
                ),
              ),
            ],
          ),
          if (widget.deposit) ...[
            const SizedBox(height: AppTheme.space3),
            _deposit(entry),
          ],
          const SizedBox(height: AppTheme.space3),
          SegmentedButton<PriceType>(
            showSelectedIcon: false,
            segments: [
              for (final type in PriceType.values)
                if (type != PriceType.unknown)
                  ButtonSegment(value: type, label: Text(type.label)),
            ],
            selected: {entry.priceType},
            onSelectionChanged: (selection) => setState(() {
              entry.priceType = selection.first;
              entry.priceTypeChosen = true;
            }),
          ),
          const SizedBox(height: AppTheme.space3),
          TextFormField(
            controller: entry.unitPriceLabel,
            keyboardType: _decimalKeyboard,
            decoration: InputDecoration(labelText: context.l10n.entryUnitPrice),
            validator: (value) => unitPriceError(value ?? ''),
          ),
        ],
      ),
    );
  }
}

class ProductFields extends StatelessWidget {
  const ProductFields({
    super.key,
    required this.entry,
    required this.required,
    this.sideBySide = false,
    this.english = true,
    this.marks = const {},
    this.onUnit,
  });

  final Map<String, FieldMark> marks;

  /// Told when the unit is picked.
  final VoidCallback? onUnit;

  /// The English name beside the original rather than under it.
  final bool sideBySide;

  /// False leaves out the English name; the name takes the width.
  final bool english;

  final EntryController entry;

  /// A new product needs a name and size when no photo can supply them.
  final bool required;

  Widget _name(BuildContext context) => TextFormField(
    key: const Key('name'),
    controller: entry.name,
    minLines: 1,
    maxLines: sideBySide ? null : 1,
    decoration: marked(
      context,
      InputDecoration(labelText: context.l10n.entryProductName),
      marks['name'],
    ),
    validator: (value) => required && (value ?? '').trim().isEmpty
        ? context.l10n.entryRequired
        : null,
  );

  Widget _english(BuildContext context) => TextFormField(
    key: const Key('nameEn'),
    controller: entry.nameEn,
    minLines: 1,
    maxLines: sideBySide ? null : 1,
    decoration: marked(
      context,
      InputDecoration(
        labelText: sideBySide
            ? context.l10n.entryEnglishName
            : context.l10n.entryEnglishNameOptional,
      ),
      marks['nameEn'],
    ),
  );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (!english)
        _name(context)
      else if (sideBySide)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _name(context)),
            const SizedBox(width: 12),
            Expanded(child: _english(context)),
          ],
        ),
      if (english && !sideBySide) ...[
        _name(context),
        const SizedBox(height: 12),
        _english(context),
      ],
      const SizedBox(height: 12),
      TextFormField(
        controller: entry.brand,
        decoration: marked(
          context,
          InputDecoration(labelText: context.l10n.entryBrand),
          marks['brand'],
        ),
      ),
      const SizedBox(height: 12),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextFormField(
              key: const Key('quantity'),
              controller: entry.quantity,
              keyboardType: _decimalKeyboard,
              decoration: marked(
                context,
                InputDecoration(
                  labelText: context.l10n.entrySize,
                  errorMaxLines: 3,
                ),
                marks['size'],
              ),
              validator: (value) =>
                  quantityError(value ?? '', entry.unit, required: required),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            key: ValueKey(entry.productGeneration),
            child: DropdownButtonFormField<UnitType?>(
              key: const Key('unit'),
              initialValue: entry.unit,
              decoration: marked(
                context,
                InputDecoration(labelText: context.l10n.entryUnit),
                marks['unit'],
              ),
              items: [
                const DropdownMenuItem(child: Text('-')),
                for (final unit in UnitType.values)
                  if (unit != UnitType.unknown)
                    DropdownMenuItem(value: unit, child: Text(unit.symbol)),
              ],
              onChanged: (value) {
                entry.unit = value;
                onUnit?.call();
              },
              validator: (value) =>
                  unitError(value, entry.quantity.text, required: required),
            ),
          ),
        ],
      ),
    ],
  );
}
