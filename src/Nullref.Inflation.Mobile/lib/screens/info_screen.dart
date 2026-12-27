import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// The Info tab: how to scan one price tag, a shelf of tags and a barcode, and
/// the three steps of the Scan tab. The step texts are filled in with the real
/// button labels, so they cannot drift from what the buttons say.
class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final steps = [
      t.infoStep1(t.listNavAdd),
      t.infoStep2(t.camStepPhotograph, t.commonDone),
      t.infoStep3(t.commonVerify, t.checkAcceptAll),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(t.infoTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(t.infoStepsHeading, style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            for (var i = 0; i < steps.length; i++)
              _Step(number: i + 1, text: steps[i]),
            const SizedBox(height: 12),
            _Lesson(
              asset: 'assets/help/scan-tag-with-product.png',
              heading: t.infoTagHeading,
              body: t.infoTagBody,
            ),
            _Lesson(
              asset: 'assets/help/scan-shelf-three-tags.png',
              heading: t.infoShelfHeading,
              body: t.infoShelfBody,
            ),
            _Lesson(
              asset: 'assets/help/scan-barcode.png',
              heading: t.infoBarcodeHeading,
              body: t.infoBarcodeBody,
            ),
            Text(t.infoTipsHeading, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            _Bullet(t.infoTip1),
            _Bullet(t.infoTip2),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: colors.primaryContainer,
            child: Text(
              '$number',
              style: TextStyle(
                color: colors.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _Lesson extends StatelessWidget {
  const _Lesson({
    required this.asset,
    required this.heading,
    required this.body,
  });

  final String asset;
  final String heading;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(heading, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            asset,
            semanticLabel: heading,
            fit: BoxFit.fitWidth,
            width: double.infinity,
          ),
        ),
        const SizedBox(height: 8),
        Text(body),
      ],
    ),
  );
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('•  '),
        Expanded(child: Text(text)),
      ],
    ),
  );
}
