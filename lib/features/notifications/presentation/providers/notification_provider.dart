import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/notification_model.dart';
import '../../data/sources/notification_remote_data_source.dart';

part 'notification_provider.g.dart';

@riverpod
class NotificationNotifier extends _$NotificationNotifier {
  @override
  FutureOr<List<NotificationModel>> build() async {
    return _fetchNotifications();
  }

  Future<List<NotificationModel>> _fetchNotifications() async {
    return ref.read(notificationRemoteDataSourceProvider).getMyNotifications();
  }

  Future<void> markRead(String id) async {
    try {
      await ref.read(notificationRemoteDataSourceProvider).markAsRead(id);
      final currentNotes = state.value ?? [];
      state = AsyncValue.data(
        currentNotes.map((n) => n.id == id ? n.copyWith(isRead: true) : n).toList(),
      );
    } catch (e) {
      // Log error
    }
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchNotifications());
  }
}

@riverpod
int unreadCount(UnreadCountRef ref) {
  final notes = ref.watch(notificationNotifierProvider).value ?? [];
  return notes.where((n) => !n.isRead).length;
}
