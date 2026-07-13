import 'dart:ui' show TextDirection;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:callguard/l10n/app_localizations.dart';

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String toTitleCase() {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize()).join(' ');
  }

  String maskEmail() {
    final atIndex = indexOf('@');
    if (atIndex <= 1) return this;
    return '${this[0]}${'*' * (atIndex - 2)}${substring(atIndex - 1)}';
  }

  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
}

extension DateTimeExtension on DateTime {
  String get timeAgo {
    final now = DateTime.now();
    final diff = now.difference(this);

    if (diff.inDays > 365) {
      return '${(diff.inDays / 365).floor()}y ago';
    }
    if (diff.inDays > 30) {
      return '${(diff.inDays / 30).floor()}mo ago';
    }
    if (diff.inDays > 0) {
      return '${diff.inDays}d ago';
    }
    if (diff.inHours > 0) {
      return '${diff.inHours}h ago';
    }
    if (diff.inMinutes > 0) {
      return '${diff.inMinutes}m ago';
    }
    return 'just now';
  }

  String get formatted => DateFormat('MMM d, yyyy').format(this);
  String get formattedWithTime => DateFormat('MMM d, yyyy HH:mm').format(this);

  String timeAgoLocalized(AppLocalizations t) {
    final now = DateTime.now();
    final diff = now.difference(this);

    if (diff.inDays > 365) {
      return '${(diff.inDays / 365).floor()} ${t.time_years_ago}';
    }
    if (diff.inDays > 30) {
      return '${(diff.inDays / 30).floor()} ${t.time_months_ago}';
    }
    if (diff.inDays > 0) {
      return '${diff.inDays} ${t.time_days_ago}';
    }
    if (diff.inHours > 0) {
      return '${diff.inHours} ${t.time_hours_ago}';
    }
    if (diff.inMinutes > 0) {
      return '${diff.inMinutes} ${t.time_minutes_ago}';
    }
    return t.time_just_now;
  }
}

extension BuildContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  bool get isRtl {
    final dir = Directionality.of(this);
    return dir.index == 1;
  }

  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? colorScheme.error : null,
      ),
    );
  }
}

extension NumExtension on num {
  String get compact {
    if (this >= 1000000) {
      return '${(this / 1000000).toStringAsFixed(1)}M';
    }
    if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(1)}K';
    }
    return toString();
  }

  String get ordinal {
    final number = toInt();
    final mod100 = number % 100;
    final mod10 = number % 10;

    if (mod100 >= 11 && mod100 <= 13) {
      return '${number}th';
    }
    return switch (mod10) {
      1 => '${number}st',
      2 => '${number}nd',
      3 => '${number}rd',
      _ => '${number}th',
    };
  }
}
