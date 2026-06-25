import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/notification/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
  Future<Map<String, dynamic>> getNotificationStats();
  Future<void> updatePreferences(Map<String, dynamic> preferences);
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
  Future<void> deleteNotification(String id);
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final DioClient dioClient;

  NotificationRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await dioClient.get(ApiConfig.notifications);
      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => NotificationModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch notifications');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch notifications'),
      );
    }
  }

  @override
  Future<Map<String, dynamic>> getNotificationStats() async {
    try {
      final response = await dioClient.get(ApiConfig.notificationStats);
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw ServerException(message: 'Failed to fetch notification stats');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch notification stats'),
      );
    }
  }

  @override
  Future<void> updatePreferences(Map<String, dynamic> preferences) async {
    try {
      final response = await dioClient.put(
        ApiConfig.notificationPreferences,
        data: preferences,
      );
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to update preferences');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update preferences'),
      );
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await dioClient.post(ApiConfig.markNotificationRead(id));
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to mark notification as read'),
      );
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      await dioClient.post(ApiConfig.markAllNotificationsRead);
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to mark all notifications as read'),
      );
    }
  }

  @override
  Future<void> deleteNotification(String id) async {
    try {
      await dioClient.delete(ApiConfig.deleteNotification(id));
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to delete notification'),
      );
    }
  }

  String _handleError(dynamic e, String defaultMessage) {
    if (e is DioException) {
      if (e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic>) {
          if (data['detail'] != null) {
            final detail = data['detail'];
            if (detail is List && detail.isNotEmpty) {
              return detail[0]['msg'] ?? defaultMessage;
            } else if (detail is String) {
              return detail;
            }
          }
          return data['message'] ??
              data['error'] ??
              data['detail']?.toString() ??
              defaultMessage;
        }
      }
      return e.message ?? defaultMessage;
    }
    return e.toString();
  }
}
