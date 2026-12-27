import 'dart:async';
import 'dart:io';

import 'package:flutter_foreground_task/flutter_foreground_task.dart';

/// Keeps the app alive while captures wait to upload, so that sending goes on
/// when the app is not in front (decided 2026-12-18).
abstract class BackgroundUploads {
  /// Called whenever the number of captures still to send changes. Above zero
  /// the app is kept running; at zero it is let go.
  Future<void> pending(int count);
}

/// What tests and platforms with no background service use.
class NoBackgroundUploads implements BackgroundUploads {
  const NoBackgroundUploads();

  @override
  Future<void> pending(int count) async {}
}

/// Android: a foreground service of type dataSync, with a notification that
/// says how many photos are left. The Dart code in the app keeps running as
/// usual while the service holds the process; the service has no task of its
/// own. iOS gives no such service, so there it does nothing.
class ForegroundServiceUploads implements BackgroundUploads {
  ForegroundServiceUploads({
    this.title = 'Price Scout',
    String Function(int count)? text,
    this.giveUpAfter = const Duration(minutes: 15),
  }) : _text = text ?? ((count) => 'Uploading $count');

  final String title;
  final String Function(int count) _text;

  /// A queue that does not move (no network, say) must not keep a notification
  /// on the phone for ever. The service stops; the next time the app is opened
  /// it sends again.
  final Duration giveUpAfter;

  static const int _serviceId = 4711;
  bool _ready = false;
  bool _running = false;
  int _last = 0;
  Timer? _idle;

  @override
  Future<void> pending(int count) async {
    if (!Platform.isAndroid) return;
    try {
      if (count == 0) {
        _idle?.cancel();
        _last = 0;
        if (_running) await _stop();
        return;
      }
      if (count != _last) {
        // Progress: the give-up time starts again.
        _last = count;
        _idle?.cancel();
        _idle = Timer(giveUpAfter, _stop);
      }
      if (!_ready) _init();
      if (_running) {
        await FlutterForegroundTask.updateService(
          notificationTitle: title,
          notificationText: _text(count),
        );
        return;
      }
      if (await FlutterForegroundTask.checkNotificationPermission() !=
          NotificationPermission.granted) {
        // Asked once; if refused, the service still runs, only its
        // notification is hidden by the system.
        await FlutterForegroundTask.requestNotificationPermission();
      }
      final result = await FlutterForegroundTask.startService(
        serviceId: _serviceId,
        serviceTypes: [ForegroundServiceTypes.dataSync],
        notificationTitle: title,
        notificationText: _text(count),
        callback: _keepAlive,
      );
      _running = result is ServiceRequestSuccess;
    } catch (_) {
      // Sending still works with the app in front; the service is a help.
    }
  }

  Future<void> _stop() async {
    _idle?.cancel();
    _running = false;
    try {
      await FlutterForegroundTask.stopService();
    } catch (_) {}
  }

  void _init() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'uploads',
        channelName: 'Uploads',
        channelDescription: 'Shown while photos are being sent.',
        onlyAlertOnce: true,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
        playSound: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.nothing(),
        allowWakeLock: true,
        allowWifiLock: true,
      ),
    );
    _ready = true;
  }
}

/// The service's own isolate has nothing to do: the app's isolate sends.
@pragma('vm:entry-point')
void _keepAlive() => FlutterForegroundTask.setTaskHandler(_IdleHandler());

class _IdleHandler extends TaskHandler {
  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {}

  @override
  void onRepeatEvent(DateTime timestamp) {}

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {}
}
