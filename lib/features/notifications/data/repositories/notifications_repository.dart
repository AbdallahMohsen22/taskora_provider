import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/notifications/data/models/notifications_response_model.dart';

class NotificationsRepository {
  const NotificationsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<NotificationsResponseModel> getNotifications({int? page}) {
    return _apiClient.getNotifications(page);
  }

  Future<void> markAllRead() async {
    await _apiClient.markAllNotificationsRead();
  }

  /// Response shape for unread count isn't confirmed against a real backend
  /// sample, so this tries the common key candidates and falls back to 0
  /// rather than crashing or guessing wrong.
  Future<int> getUnreadCount() async {
    try {
      final response = await _apiClient.getUnreadNotificationsCount();
      final body = response.data;
      if (body is int) return body;
      if (body is Map<String, dynamic>) {
        final data = body['data'];
        if (data is int) return data;
        if (data is Map<String, dynamic>) {
          final count = data['unread_count'] ?? data['count'] ?? data['total'];
          if (count is int) return count;
          if (count is String) return int.tryParse(count) ?? 0;
        }
        final topLevelCount = body['unread_count'] ?? body['count'];
        if (topLevelCount is int) return topLevelCount;
      }
      return 0;
    } catch (_) {
      return 0;
    }
  }
}
