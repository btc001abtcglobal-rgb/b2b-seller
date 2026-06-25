import '/core/errors/exceptions.dart';
import '/core/errors/failure.dart';
import '/data/datasources/notification_remote_ds.dart';
import '/data/models/notification/notification_model.dart';
import '/domain/entities/notification/notification.dart';
import '/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    try {
      final models = await remoteDataSource.getNotifications();
      return models.map((m) => _toEntity(m)).toList();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await remoteDataSource.markAsRead(id);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      await remoteDataSource.markAllAsRead();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> deleteNotification(String id) async {
    try {
      await remoteDataSource.deleteNotification(id);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  NotificationEntity _toEntity(NotificationModel model) {
    return NotificationEntity(
      id: model.id,
      title: model.title,
      message: model.message,
      type: model.type,
      createdAt: model.createdAt,
      isRead: model.isRead,
    );
  }
}
