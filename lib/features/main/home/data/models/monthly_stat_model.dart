import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';

class MonthlyStatModel {
  MonthlyStatModel({required this.title, required this.value});
  final String title;
  final String value;
}

List<MonthlyStatModel> getMonthlyStats(BuildContext context) => [
  MonthlyStatModel(title: context.tr.monthly_stats, value: '20'),
  MonthlyStatModel(title: context.tr.requests, value: '02'),
  MonthlyStatModel(title: context.tr.total_money, value: '2000 SAR'),
  MonthlyStatModel(title: context.tr.pending_orders, value: '02'),
];
