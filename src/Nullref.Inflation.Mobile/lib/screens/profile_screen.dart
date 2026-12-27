import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../config.dart';
import '../l10n/l10n.dart';
import '../models/profile.dart';
import '../services/update_gate.dart';
import '../services/api_client.dart';
import '../services/capture_queue.dart';
import '../services/device_prefs.dart';
import '../utils/distance.dart';
import '../services/inflation_api.dart';
import '../services/language_settings.dart';
import '../services/message_inbox.dart';
import '../services/store_cache.dart';
import '../routing/app_router.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/award_card.dart';
import '../services/ble_scanner.dart';
import '../services/wifi_scanner.dart';
import '../services/wireless_report.dart';
import '../widgets/nfc_dialog.dart';
import '../widgets/probe_dialog.dart';
import '../widgets/server_toggle.dart';
import '../widgets/state_views.dart';
import '../widgets/streak_card.dart';
import '../widgets/action_row.dart';

/// The anonymous account: when it began and how much it has sent. The count of
/// captures still on the phone needs no server.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Profile? _profile;
  String? _serverBuild;
  String? _error;

  /// Whether this tab was the one in front when last built.
  bool _inFront = false;

  /// The counts move while the person is elsewhere, so each visit reads them.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final inFront = TickerMode.of(context);
    if (inFront && !_inFront) unawaited(_load());
    _inFront = inFront;
  }

  Future<void> _load() async {
    _error = null;
    unawaited(_loadBuild());
    try {
      final profile = await context.read<InflationApi>().profile();
      if (mounted) {
        setState(() {
          _profile = profile;
          _error = null;
        });
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  Future<void> _loadBuild() async {
    String build;
    try {
      build = await context.read<InflationApi>().serverBuild();
    } catch (_) {
      // A server older than this field answers "not found".
      if (!mounted) return;
      build = context.l10n.meServerBuildUnknown;
    }
    if (mounted) setState(() => _serverBuild = build);
  }

  bool _deleting = false;

  Future<void> _delete() async {
    final t = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: t.meDeleteTitle,
      message: t.meDeleteMessage,
      dismissLabel: t.commonCancel,
      confirmLabel: t.meDeleteConfirm,
      destructive: true,
    );
    if (confirmed != true || !mounted) return;
    final api = context.read<InflationApi>();
    final queue = context.read<CaptureQueue>();
    final cache = context.read<StoreCache>();
    final prefs = context.read<DevicePrefs>();
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _deleting = true);
    var message = t.meDeleted;
    try {
      await queue.discardAllAfter(api.deleteAccount);
      await cache.clear();
      // Holds where the phone was.
      unawaited(prefs.forgetStore());
      if (mounted) setState(() => _profile = null);
    } on ApiException catch (e) {
      message = t.meNothingDeleted(e.message);
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
    if (!mounted) return;
    setState(() => _deleting = false);
    await _load();
  }

  bool _changingId = false;

  Future<void> _changeId() async {
    final t = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: t.meChangeIdTitle,
      message: t.meChangeIdMessage,
      dismissLabel: t.commonCancel,
      confirmLabel: t.meChangeIdConfirm,
      destructive: true,
    );
    if (confirmed != true || !mounted) return;
    final api = context.read<InflationApi>();
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _changingId = true);
    var message = t.meIdChanged;
    try {
      await api.changeIdentity();
      if (mounted) setState(() => _profile = null);
    } on ApiException catch (e) {
      message = e.code == 'id_change_limited' ? t.meIdChangeLimited : e.message;
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
    if (!mounted) return;
    setState(() => _changingId = false);
    await _load();
  }

  /// Under its label, where it has the whole width: beside it, a long value is
  /// squeezed into a column. Tap to copy the full text.
  Widget _buildRow({
    required Key key,
    required String label,
    required String copied,
    required String? build,
  }) => ListTile(
    title: Text(label),
    subtitle: Text(build == null ? '…' : shortBuild(build), key: key),
    trailing: build == null ? null : const Icon(Icons.copy, size: 18),
    onTap: build == null
        ? null
        : () async {
            await Clipboard.setData(ClipboardData(text: build));
            if (mounted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(copied)));
            }
          },
  );

  Widget _row(String label, String value) => ListTile(
    title: Text(label),
    trailing: Text(value, style: Theme.of(context).textTheme.titleMedium),
  );

  Widget _tile(
    String label,
    int value, {
    bool large = false,
    bool alert = false,
  }) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final needsAttention = alert && value > 0;
    return Card(
      color: needsAttention ? scheme.tertiaryContainer : null,
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$value',
              style:
                  (large
                          ? theme.textTheme.headlineMedium
                          : theme.textTheme.titleLarge)
                      ?.copyWith(
                        color: needsAttention
                            ? scheme.onTertiaryContainer
                            : null,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
            ),
            const SizedBox(height: AppTheme.space1),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: needsAttention
                    ? scheme.onTertiaryContainer
                    : scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The scan counts that matter most, as tiles. A correction waiting turns
  /// its tile amber.
  Widget _statGrid(Profile profile) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
    child: Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _tile(
                  context.l10n.meScansSent,
                  profile.captureCount,
                  large: true,
                ),
              ),
              const SizedBox(width: AppTheme.space2),
              Expanded(
                child: _tile(
                  context.l10n.meToCheck,
                  profile.needsReviewCount,
                  large: true,
                  alert: true,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.space2),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _tile(context.l10n.meAccepted, profile.acceptedCount),
              ),
              const SizedBox(width: AppTheme.space2),
              Expanded(
                child: _tile(
                  context.l10n.meBeingProcessed,
                  profile.pendingCount,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final onPhone = context.watch<CaptureQueue>().items.length;
    final profile = _profile;
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              if (profile != null) ...[
                AwardCard(scans: profile.captureCount),
                StreakCard(
                  thisWeek: profile.scansThisWeek,
                  streak: profile.weekStreak,
                ),
                _statGrid(profile),
              ],
              if (_error != null)
                ErrorView(message: _error!, onRetry: () => unawaited(_load()))
              else if (profile == null)
                const LoadingView(),
              _links(),
              _details(profile, onPhone),
            ],
          ),
        ),
      ),
    );
  }

  /// Every language under its own name, the one in use ticked.
  Future<void> _chooseLanguage() async {
    final settings = context.read<LanguageSettings>();
    final chosen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => ListView(
        shrinkWrap: true,
        children: [
          for (final entry in LanguageSettings.names.entries)
            ListTile(
              key: Key('language-${entry.key}'),
              title: Text(entry.value),
              subtitle: LanguageSettings.englishNames[entry.key] == entry.value
                  ? null
                  : Text(LanguageSettings.englishNames[entry.key]!),
              selected: entry.key == settings.locale.languageCode,
              trailing: entry.key == settings.locale.languageCode
                  ? const Icon(Icons.check)
                  : null,
              onTap: () => Navigator.of(context).pop(entry.key),
            ),
        ],
      ),
    );
    if (chosen != null) await settings.select(chosen);
  }

  String _unitName(DistanceUnit unit) => switch (unit) {
    DistanceUnit.kilometres => context.l10n.meKilometres,
    DistanceUnit.miles => context.l10n.meMiles,
  };

  Future<void> _chooseUnit() async {
    final prefs = context.read<DevicePrefs>();
    final chosen = await showModalBottomSheet<DistanceUnit>(
      context: context,
      useSafeArea: true,
      builder: (sheet) => ListView(
        shrinkWrap: true,
        children: [
          for (final unit in DistanceUnit.values)
            ListTile(
              key: Key('unit-${unit.name}'),
              title: Text(_unitName(unit)),
              selected: unit == prefs.distanceUnit,
              trailing: unit == prefs.distanceUnit
                  ? const Icon(Icons.check)
                  : null,
              onTap: () => Navigator.of(sheet).pop(unit),
            ),
        ],
      ),
    );
    if (chosen != null) await prefs.setDistanceUnit(chosen);
  }

  Widget _link(IconData icon, String title, String route) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => context.push(route),
  );

  Widget _card(List<Widget> children) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppTheme.space3,
      0,
      AppTheme.space3,
      AppTheme.space2,
    ),
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    ),
  );

  /// The history, the one choice most people may want, and the rest closed.
  Widget _links() => Column(
    children: [
      _card([
        _link(Icons.history, context.l10n.meHistory, AppRoutes.history),
        ListTile(
          key: const Key('messages'),
          leading: const Icon(Icons.mail_outline),
          title: Text(context.l10n.messagesTitle),
          trailing: context.watch<MessageInbox>().unread > 0
              ? Badge(label: Text(context.l10n.messagesNew))
              : const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.messages),
        ),
      ]),
      _card([
        ListTile(
          key: const Key('language'),
          leading: const Icon(Icons.language),
          title: Text(context.l10n.meLanguage),
          subtitle: Text(
            LanguageSettings.names[context
                .watch<LanguageSettings>()
                .locale
                .languageCode]!,
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => unawaited(_chooseLanguage()),
        ),
        ListTile(
          key: const Key('distanceUnit'),
          leading: const Icon(Icons.straighten),
          title: Text(context.l10n.meDistanceUnits),
          subtitle: Text(_unitName(context.watch<DevicePrefs>().distanceUnit)),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => unawaited(_chooseUnit()),
        ),
      ]),
      _card([
        SwitchListTile(
          key: const Key('allowUploads'),
          secondary: const Icon(Icons.photo_library_outlined),
          title: Text(context.l10n.meAllowUploads),
          subtitle: Text(context.l10n.meAllowUploadsDetail),
          value: context.watch<DevicePrefs>().allowUploads,
          onChanged: (value) =>
              unawaited(context.read<DevicePrefs>().setAllowUploads(value)),
        ),
        SwitchListTile(
          key: const Key('autoVerify'),
          secondary: const Icon(Icons.done_all),
          title: Text(context.l10n.meAutoVerify),
          subtitle: Text(context.l10n.meAutoVerifyDetail),
          value: context.watch<DevicePrefs>().autoVerify,
          onChanged: (value) =>
              unawaited(context.read<DevicePrefs>().setAutoVerify(value)),
        ),
        SwitchListTile(
          key: const Key('debugging'),
          secondary: const Icon(Icons.bug_report_outlined),
          title: Text(context.l10n.meDebugging),
          subtitle: Text(context.l10n.meDebuggingDetail),
          value: context.watch<DevicePrefs>().debugging,
          onChanged: (value) =>
              unawaited(context.read<DevicePrefs>().setDebugging(value)),
        ),
        if (context.watch<DevicePrefs>().debugging)
          ListTile(
            key: const Key('readNfcTag'),
            leading: const Icon(Icons.nfc),
            title: const Text('Read electronic tag'),
            subtitle: const Text(
              'Debugging: reads an NFC label and shows what it returns.',
            ),
            onTap: () => unawaited(showNfcReadDialog(context)),
          ),
        if (context.watch<DevicePrefs>().debugging) ...[
          ListTile(
            key: const Key('scanBluetooth'),
            leading: const Icon(Icons.bluetooth_searching),
            title: const Text('Scan Bluetooth devices'),
            subtitle: const Text(
                'Debugging: lists Bluetooth LE devices in range and what they broadcast.'),
            onTap: () => unawaited(showProbeDialog(
              context,
              title: 'Bluetooth scan',
              waiting: 'Scanning for 10 seconds. Stand near the label.',
              run: (progress) => const BleScanner().scan(progress),
              cancel: const BleScanner().cancel,
            )),
          ),
          ListTile(
            key: const Key('scanWifi'),
            leading: const Icon(Icons.wifi_find),
            title: const Text('Scan Wi-Fi networks'),
            subtitle: const Text(
                'Debugging: lists Wi-Fi networks in range with signal and band.'),
            onTap: () => unawaited(showProbeDialog(
              context,
              title: 'Wi-Fi scan',
              waiting: 'Scanning Wi-Fi.',
              run: (progress) => const WifiScanner().scan(progress),
            )),
          ),
          ListTile(
            key: const Key('wirelessReport'),
            leading: const Icon(Icons.settings_input_antenna),
            title: const Text('Phone wireless report'),
            subtitle: const Text(
                'Debugging: shows which radios and sensors this phone has.'),
            onTap: () => unawaited(showProbeDialog(
              context,
              title: 'Phone wireless report',
              waiting: 'Asking the phone.',
              run: (_) => const WirelessReport().read(),
            )),
          ),
        ],
      ]),
      _card([
        ExpansionTile(
          title: Text(context.l10n.meAdvanced),
          shape: const Border(),
          children: [
            const ServerToggle(),
            ListTile(
              key: const Key('simulateOldApp'),
              leading: const Icon(Icons.system_update),
              title: Text(context.l10n.meSimulateOldApp),
              onTap: context.read<UpdateGate>().simulate,
            ),
            _buildRow(
              key: const Key('appBuild'),
              label: context.l10n.meAppBuild,
              copied: context.l10n.meAppBuildCopied,
              build: appBuild.isEmpty
                  ? context.l10n.meServerBuildUnknown
                  : appBuild,
            ),
            _buildRow(
              key: const Key('serverBuild'),
              label: context.l10n.meServerBuild,
              copied: context.l10n.meServerBuildCopied,
              build: _serverBuild,
            ),
            if (_profile case final profile?)
              ListTile(
                title: Text(context.l10n.meDeviceId),
                subtitle: SelectableText(profile.contributorId),
                trailing: TextButton(
                  key: const Key('changeId'),
                  onPressed: _changingId ? null : () => unawaited(_changeId()),
                  child: Text(context.l10n.commonChange),
                ),
              ),
            _link(
              Icons.receipt_long,
              context.l10n.meSentCaptures,
              AppRoutes.sentCaptures,
            ),
            _link(
              Icons.timer_outlined,
              context.l10n.sessionTitle,
              AppRoutes.sessions,
            ),
            _link(
              Icons.brightness_6_outlined,
              context.l10n.lookTitle,
              AppRoutes.appearance,
            ),
            _link(Icons.flag_outlined, context.l10n.goalTitle, AppRoutes.goal),
            _link(
              Icons.privacy_tip_outlined,
              context.l10n.privacyTitle,
              AppRoutes.privacy,
            ),
            ListTile(
              key: const Key('deleteData'),
              leading: const Icon(Icons.delete_outline),
              title: Text(context.l10n.meDeleteData),
              textColor: Theme.of(context).colorScheme.error,
              iconColor: Theme.of(context).colorScheme.error,
              onTap: _deleting ? null : () => unawaited(_delete()),
            ),
          ],
        ),
      ]),
    ],
  );

  /// Everything that is looked at now and then, closed until asked for.
  Widget _details(Profile? profile, int onPhone) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppTheme.space3),
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        title: Text(context.l10n.meDetails),
        shape: const Border(),
        children: [
          ListTile(
            title: Text(context.l10n.meAnonymous),
            subtitle: Text(context.l10n.meNoName),
          ),
          if (profile != null) ...[
            _row(
              context.l10n.meSignedUp,
              DateFormat('d MMM yyyy').format(profile.signedUpAt.toLocal()),
            ),
            _row(context.l10n.meDifferentProducts, '${profile.productCount}'),
            _row(context.l10n.meDifferentStores, '${profile.storeCount}'),
            _row(context.l10n.sessionTitle, '${profile.sessionCount}'),
            if (profile.sessionCount > 0) ...[
              _row(
                context.l10n.meScansPerSession,
                (profile.sessionScanCount / profile.sessionCount)
                    .toStringAsFixed(1),
              ),
              _row(
                context.l10n.meTimeScanning,
                formatDuration(Duration(minutes: profile.scanningMinutes)),
              ),
            ],
          ],
          _row(context.l10n.meWaiting, '$onPhone'),
        ],
      ),
    ),
  );
}
