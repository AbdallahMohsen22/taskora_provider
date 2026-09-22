import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskora_provider/core/extensions/date_extensions.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';

bool isEnglish() {
  if (Intl.getCurrentLocale() == 'en') {
    return true;
  } else {
    return false;
  }
}

String shortCurrencyFormat(
  String currencyCode,
  String symbol,
  String? locale,
  num amount,
) {
  final shortFormat = NumberFormat.currency(
    locale: locale,
    name: currencyCode,
  ).format(amount);
  return shortFormat;
}

String explicitCurrencyFormat(
  String currencyCode,
  String symbol,
  String? locale,
  num amount,
) {
  final shortFormat = NumberFormat.currency(
    locale: locale,
    name: currencyCode,
    symbol: symbol,
  ).format(amount);

  return "$shortFormat $currencyCode";
}

String defaultCurrencyFormat(
  String currencyCode,
  String symbol,
  String locale,
  double amount,
) {
  final format = NumberFormat.currency(
    name: currencyCode,
    symbol: symbol,
    locale: locale,
  );
  return format.format(amount);
}

class SafeList<T> extends ListBase<T> {
  SafeList({
    required this.defaultValue,
    required this.fallbackValue,
    List<T>? values,
  }) : _list = values ?? [];
  final List<T> _list;
  final T defaultValue;
  final T fallbackValue;

  @override
  T operator [](int index) =>
      index >= 0 && index < _list.length ? _list[index] : fallbackValue;

  @override
  void operator []=(int index, T value) => _list[index] = value;

  @override
  int get length => _list.length;

  @override
  T get first => _list.isNotEmpty ? _list.first! : fallbackValue;

  @override
  T get last => _list.isNotEmpty ? _list.last! : fallbackValue;

  @override
  set length(int value) {
    if (value < _list.length) {
      _list.length = value;
    } else {
      _list.addAll(List.filled(value - _list.length, defaultValue));
    }
  }

  @override
  void add(T element) => _list.add(element);

  @override
  void insert(int index, T element) => index >= 0 && index <= _list.length
      ? _list.insert(index, element)
      : fallbackValue;

  @override
  T removeAt(int index) => index >= 0 && index < _list.length
      ? _list.removeAt(index)
      : fallbackValue;

  @override
  void clear() => _list.clear();

  @override
  String toString() => _list.toString();

  /// Returns the element at the specified index or null if the index is out of range.
  T? safeGet(int index) =>
      index >= 0 && index < _list.length ? _list[index] : null;

  /// Replaces the element at the specified index with the new element.
  void safeSet(int index, T element) => index >= 0 && index < _list.length
      ? _list[index] = element
      : fallbackValue;

  bool listContains(T value) => _list.contains(value);
}

String getCurrentMethodName() {
  final frames = StackTrace.current.toString().split('\n');
  final frame = frames.elementAtOrNull(1);

  // Example frame:
  // #1  LoggerAnalyticsClient.trackAppOpen (package:logger/logger.dart:4)
  if (frame != null) {
    final tokens = frame.split(' ');
    final methodName = tokens.elementAtOrNull(tokens.length - 2);
    if (methodName != null) {
      final methodTokens = methodName.split('.');
      return methodTokens.lastOrNull ?? "";
    }
  }
  return '';
}

String getOrderStatusText(BuildContext context, String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return isEnglish() ? 'Pending' : 'قيد الانتظار';
    case 'accepted':
      return isEnglish() ? 'Accepted' : 'مقبول';
    case 'cancelled':
      return isEnglish() ? 'Cancelled' : 'ملغي';
    case 'completed':
      return isEnglish() ? 'Completed' : 'مكتمل';
    case 'technician_inspected':
      return isEnglish() ? 'Technician Inspected' : 'تم فحصه من قبل الفني';
    case 'price_set':
      return isEnglish() ? 'Price Set' : 'تم تحديد السعر';
    case 'on_the_way':
      return isEnglish() ? 'On The Way' : 'في الطريق';
    case 'postponed':
      return isEnglish() ? 'Postponed' : 'مؤجل';
    case 'representative_on_the_way':
      return isEnglish() ? 'Representative on the way' : 'المندوب في الطريق';
    case 'order_in_way':
      return isEnglish() ? 'Order in way' : 'الطلب في الطريق';
    case 'washing_started':
      return isEnglish() ? 'Washing started' : 'بدأ الغسيل';
    case 'deliveried':
      return isEnglish() ? 'Delivered' : 'تم التوصيل';
    default:
      return isEnglish() ? 'Unknown' : 'غير معروف';
  }
}

Color getOrderStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return AppColors.pendingOrange; // Orange for pending
    case 'accepted':
      return AppColors.success.shade500; // Green for accepted
    case 'cancelled':
      return AppColors.error.shade500; // Red for cancelled
    case 'completed':
      return AppColors.success.shade600; // Dark green for completed
    case 'technician_inspected':
      return AppColors.primary.shade500; // Blue for inspected
    case 'price_set':
      return AppColors.secondary.shade500; // Orange for price set
    case 'on_the_way':
      return AppColors.primaryBlue; // Blue for on the way
    case 'postponed':
      return AppColors.pendingOrange; // Orange for postponed
    default:
      return AppColors.grey.shade300; // Grey for unknown
  }
}

Future<DateTime?> pickDate({
  required DateTime selectedDate,
  required BuildContext context,
  required TextEditingController dateController,
}) async {
  final now = DateTime.now();
  final picked = await showDatePicker(
    context: context,
    initialDate: selectedDate,
    firstDate: now,
    lastDate: DateTime(now.year + 2),
  );
  if (picked != null) {
    dateController.text = picked.stringFormat(DateFormatType.shortDate);
    return picked;
  }
  return null;
}

Future<TimeOfDay?> pickTime({
  required TimeOfDay selectedTime,
  required BuildContext context,
  required TextEditingController timeController,
}) async {
  final picked = await showTimePicker(
    context: context,
    initialTime: selectedTime,
    builder: (context, child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
        child: child!,
      );
    },
  );
  if (picked != null) {
    selectedTime = picked;
    timeController.text = formatTimeOfDay(picked);
    return picked;
  }
  return null;
}
