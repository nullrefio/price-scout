import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../models/capture.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../utils/gtin.dart';

/// What the tag printed beyond the fields, and the codes on offer for a
/// capture that has none. Nothing is chosen for the person.
class TagDetails extends StatelessWidget {
  const TagDetails({
    super.key,
    required this.tag,
    required this.suggestions,
    required this.productBarcode,
    required this.currencyCode,
    required this.price,
    required this.onUse,
  });

  final CaptureTag? tag;
  final List<ProductSuggestion> suggestions;

  /// What is in the product barcode field now.
  final String productBarcode;
  final String? currencyCode;

  /// What is in the price field now.
  final String price;

  final ValueChanged<String> onUse;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tag = this.tag;
    final code = productBarcode.trim();
    final candidate = tag?.candidateGtin;
    final lines = <Widget>[];

    if (tag != null) {
      final regular = tag.regularPrice;
      final now = num.tryParse(price.trim().replaceAll(',', '.'));
      if (regular != null && now != null && now < regular) {
        final currency = currencyCode?.trim().toUpperCase() ?? '';
        String amount(num value) =>
            '${formatAmount(value, currency)} '
                    '${currency == 'EUR' ? '€' : currency}'
                .trim();
        lines.add(Text(context.l10n.tagSale(amount(now), amount(regular))));
      }
      final date = tag.priceDate;
      if (date != null) {
        lines.add(
          Text(context.l10n.tagDate(DateFormat('d MMM yyyy').format(date))),
        );
      }
      final count = tag.dealQuantity;
      final total = tag.dealTotal;
      if (count != null && total != null) {
        lines.add(
          Text(
            context.l10n.tagDeal(
              count,
              total.toStringAsFixed(2),
              (total / count).toStringAsFixed(2),
            ),
          ),
        );
      }
      final until = tag.validUntil;
      if (until != null) lines.add(Text(context.l10n.tagValidUntil(until)));
      final badge = tag.priceBadge;
      if (badge != null) lines.add(Text(context.l10n.tagSays(badge)));
    }

    if (candidate != null) {
      if (code.isEmpty) {
        lines
          ..add(Text(context.l10n.tagDerived(candidate)))
          ..add(
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: OutlinedButton(
                onPressed: () => onUse(candidate),
                child: Text(context.l10n.tagUseThisCode),
              ),
            ),
          );
      } else if (validGtin(code) != validGtin(candidate)) {
        lines.add(Text(context.l10n.tagDiffers));
      }
    }

    if (code.isEmpty) {
      for (final suggestion in suggestions) {
        lines.add(
          Row(
            children: [
              Expanded(child: Text(context.l10n.tagProbably(suggestion.name))),
              TextButton(
                onPressed: () => onUse(suggestion.gtin),
                child: Text(context.l10n.tagUseThis),
              ),
            ],
          ),
        );
      }
    }

    if (lines.isEmpty) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space3),
        child: DefaultTextStyle.merge(
          style: theme.textTheme.bodyMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppTheme.space2,
            children: lines,
          ),
        ),
      ),
    );
  }
}
