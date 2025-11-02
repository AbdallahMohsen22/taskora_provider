class ScheduleOrderRequestModel {
  final Map<int, ScheduleOrderDate> dates;

  ScheduleOrderRequestModel({
    required this.dates,
  });

  /// Creates a FormData from the model for API submission
  Map<String, dynamic> toFormData() {
    final formData = <String, dynamic>{};
    dates.forEach((orderId, scheduleDate) {
      formData['dates[$orderId][start_date]'] = scheduleDate.startDate;
      formData['dates[$orderId][start_time]'] = scheduleDate.startTime;
    });
    return formData;
  }
}

class ScheduleOrderDate {
  final String startDate;
  final String startTime;

  ScheduleOrderDate({
    required this.startDate,
    required this.startTime,
  });
}
