import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// What the person is told about a value on Verify.
enum FieldMark { confident, check, notRead }

/// [base] with the mark beside the field: amber words when it needs a look, a
/// quiet tick when it was read with confidence.
InputDecoration marked(
  BuildContext context,
  InputDecoration base,
  FieldMark? mark,
) {
  if (mark == null) return base;
  final scheme = Theme.of(context).colorScheme;
  if (mark == FieldMark.confident) {
    return base.copyWith(
      suffixIcon: Icon(
        Icons.check,
        size: 18,
        color: scheme.onPrimaryContainer,
        semanticLabel: context.l10n.entryMarkConfident,
      ),
      suffixIconConstraints: const BoxConstraints(minWidth: 32),
    );
  }
  final check = mark == FieldMark.check;
  final note = base.helperText;
  final l10n = context.l10n;
  return base.copyWith(
    helperText: note == null
        ? (check ? l10n.entryMarkCheck : l10n.entryMarkNotRead)
        : (check
              ? l10n.entryMarkCheckWithNote(note)
              : l10n.entryMarkNotReadWithNote(note)),
    helperMaxLines: 3,
    helperStyle: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: scheme.primary),
    ),
  );
}
