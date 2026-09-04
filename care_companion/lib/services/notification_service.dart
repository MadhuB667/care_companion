// Notification service stub — to be implemented with firebase_messaging
class NotificationService {
  /// Initialize notification service
  Future<void> initialize() async {
    // TODO: Initialize firebase_messaging when added to pubspec
  }

  /// Request notification permissions
  Future<bool> requestPermission() async {
    // TODO: Request permissions from device
    return true;
  }

  /// Show a local notification
  Future<void> showLocalNotification({
    required String title,
    required String body,
  }) async {
    // TODO: Implement with flutter_local_notifications
  }

  /// Schedule a reminder notification
  Future<void> scheduleReminder({
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    // TODO: Implement with flutter_local_notifications
  }
}
