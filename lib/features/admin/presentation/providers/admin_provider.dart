import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:expoconnects/features/admin/data/models/system_stats_model.dart';
import 'package:expoconnects/features/admin/data/models/audit_model.dart';
import 'package:expoconnects/features/admin/data/models/log_model.dart';
import 'package:expoconnects/features/admin/data/sources/admin_remote_data_source.dart';
import 'package:expoconnects/features/authentication/data/models/user_model.dart';

part 'admin_provider.g.dart';

@riverpod
class AdminNotifier extends _$AdminNotifier {
  @override
  FutureOr<SystemStatsModel> build() async {
    return ref.read(adminRemoteDataSourceProvider).getSystemStats();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(adminRemoteDataSourceProvider).getSystemStats());
  }
}

@riverpod
class AuditFeedNotifier extends _$AuditFeedNotifier {
  @override
  FutureOr<List<AuditModel>> build() async {
    return ref.read(adminRemoteDataSourceProvider).getAuditFeed();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(adminRemoteDataSourceProvider).getAuditFeed());
  }
}

@riverpod
class SystemLogsNotifier extends _$SystemLogsNotifier {
  @override
  FutureOr<List<LogModel>> build() async {
    return ref.read(adminRemoteDataSourceProvider).getSystemLogs();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(adminRemoteDataSourceProvider).getSystemLogs());
  }
}

@riverpod
class PendingUsersNotifier extends _$PendingUsersNotifier {
  @override
  FutureOr<List<UserModel>> build() async {
    return ref.read(adminRemoteDataSourceProvider).getPendingUsers();
  }

  Future<void> approve(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(adminRemoteDataSourceProvider).approveUser(id);
      return ref.read(adminRemoteDataSourceProvider).getPendingUsers();
    });
  }
}
