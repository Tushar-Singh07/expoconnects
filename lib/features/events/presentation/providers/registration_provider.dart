import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/registration_model.dart';
import '../../data/sources/registration_remote_data_source.dart';

part 'registration_provider.g.dart';

@riverpod
class RegistrationNotifier extends _$RegistrationNotifier {
  @override
  FutureOr<List<RegistrationModel>> build() async {
    return _fetchRegistrations();
  }

  Future<List<RegistrationModel>> _fetchRegistrations() async {
    return ref.read(registrationRemoteDataSourceProvider).getMyRegistrations();
  }

  Future<void> register(String expoId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(registrationRemoteDataSourceProvider).registerForExpo(expoId);
      return _fetchRegistrations();
    });
  }
}

@riverpod
bool isRegisteredForExpo(IsRegisteredForExpoRef ref, String expoId) {
  final registrations = ref.watch(registrationNotifierProvider).value ?? [];
  return registrations.any((r) => r.expo.id == expoId);
}
