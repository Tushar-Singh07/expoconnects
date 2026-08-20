import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/entry_log_model.dart';
import '../../data/sources/staff_remote_data_source.dart';

part 'attendance_provider.g.dart';

@riverpod
class AttendanceNotifier extends _$AttendanceNotifier {
  @override
  FutureOr<List<EntryLogModel>> build() async {
    return _fetchLogs();
  }

  Future<List<EntryLogModel>> _fetchLogs() async {
    return ref.read(staffRemoteDataSourceProvider).getDailyLogs();
  }

  Future<void> requestAssignment(String expoId) async {
    await ref.read(staffRemoteDataSourceProvider).requestAssignment(expoId);
    ref.invalidate(staffAssignmentsProvider);
  }

  Future<EntryLogModel?> verifyAndLog(String qrData) async {
    try {
      final log = await ref.read(staffRemoteDataSourceProvider).verifyVisitor(qrData);
      final currentLogs = state.value ?? [];
      state = AsyncValue.data([log, ...currentLogs]);
      return log;
    } catch (e) {
      // Re-throw to be handled by UI
      rethrow;
    }
  }
}

@riverpod
Future<List<dynamic>> staffAssignments(StaffAssignmentsRef ref) {
  return ref.read(staffRemoteDataSourceProvider).getAssignments();
}

@riverpod
int todayEntriesCount(TodayEntriesCountRef ref) {
  final logs = ref.watch(attendanceNotifierProvider).value ?? [];
  // We can also fetch the exact count from the data source if logs are limited
  return logs.length;
}
