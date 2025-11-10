import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../models/user_settings.dart';

class TimeHelper {
  const TimeHelper._();

  static String formatTime(DateTime dateTime, UserSettings settings) {
    final locale = settings.localeCode;
    final formatString = settings.use24hFormat ? 'HH:mm' : 'hh:mm a';
    return DateFormat(formatString, locale).format(dateTime);
  }

  static String formatDuration(
    Duration duration,
    AppLocalizations l10n, {
    bool abbreviated = false,
  }) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (abbreviated) {
      if (minutes == 0) {
        return '${hours}h';
      }
      return '${hours}h ${minutes}m';
    }

    final buffer = StringBuffer();
    if (hours > 0) {
      buffer.write(l10n.hours(hours));
    }
    if (minutes > 0) {
      if (buffer.isNotEmpty) {
        buffer.write(' ');
      }
      buffer.write(l10n.minutes(minutes));
    }

    return buffer.isEmpty ? l10n.minutes(0) : buffer.toString();
  }

  static DateTime combineDateWithTime(DateTime date, Duration timeOfDay) {
    return DateTime(
      date.year,
      date.month,
      date.day,
      0,
      0,
    ).add(timeOfDay);
  }
}

