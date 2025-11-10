import '../models/sleep_cycle.dart';
import '../models/user_settings.dart';
import '../utils/time_helper.dart';
import 'notification_service.dart';

class AlarmService {
  AlarmService(this._notificationService);

  final NotificationService _notificationService;

  Future<void> scheduleWakeAlarm({
    required SleepCycleOption option,
    required UserSettings settings,
  }) {
    final title = 'Wake up';
    final body =
        'It\'s time to wake up at ${TimeHelper.formatTime(option.targetTime, settings)}';
    return _notificationService.scheduleAlarm(
      id: option.cycles,
      title: title,
      body: body,
      scheduledTime: option.targetTime,
    );
  }

  Future<void> scheduleBedtimeReminder({
    required DateTime bedtime,
    required UserSettings settings,
  }) {
    final title = 'Bedtime reminder';
    final body =
        'It\'s almost time for bed (${TimeHelper.formatTime(bedtime, settings)})';
    return _notificationService.scheduleAlarm(
      id: bedtime.hashCode,
      title: title,
      body: body,
      scheduledTime: bedtime,
    );
  }

  Future<void> cancelAll() => _notificationService.cancelAll();
}

