import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/store.dart';
import '../theme/app_theme.dart';

/// A store offered on opening, and how it reads.
typedef OfferedStore = ({StoreRef store, String detail, String? address});

/// The lines under a store's name: its address on one line when it has one,
/// then [detail].
Widget storeSubtitle(String? address, String detail) {
  if (address == null) return Text(detail);
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(address, maxLines: 1, overflow: TextOverflow.ellipsis),
      if (detail.isNotEmpty) Text(detail),
    ],
  );
}

/// Asks which of [stores] the person is in. Null for none of them.
Future<StoreRef?> showStoreOffer(
  BuildContext context,
  List<OfferedStore> stores,
) => showDialog<StoreRef>(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(context.l10n.storeWhichOne),
    contentPadding: const EdgeInsets.symmetric(vertical: AppTheme.space3),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (index, entry) in stores.indexed)
            ListTile(
              key: Key('offer$index'),
              leading: const Icon(Icons.storefront),
              title: Text(entry.store.name),
              subtitle: storeSubtitle(entry.address, entry.detail),
              onTap: () => Navigator.of(context).pop(entry.store),
            ),
        ],
      ),
    ),
    actionsAlignment: MainAxisAlignment.start,
    actions: [
      TextButton(
        key: const Key('offerNone'),
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.storeNoneOfThese),
      ),
    ],
  ),
);
