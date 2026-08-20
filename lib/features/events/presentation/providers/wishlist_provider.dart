import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/storage_service.dart';

part 'wishlist_provider.g.dart';

@riverpod
class WishlistNotifier extends _$WishlistNotifier {
  static const _key = 'wishlist_expos';

  @override
  Set<String> build() {
    _load();
    return {};
  }

  Future<void> _load() async {
    final storage = ref.read(storageServiceProvider);
    final list = await storage.getData(_key);
    if (list != null) {
      state = list.split(',').where((s) => s.isNotEmpty).toSet();
    }
  }

  Future<void> toggle(String expoId) async {
    final newSet = Set<String>.from(state);
    if (newSet.contains(expoId)) {
      newSet.remove(expoId);
    } else {
      newSet.add(expoId);
    }
    state = newSet;
    final storage = ref.read(storageServiceProvider);
    await storage.saveData(_key, newSet.join(','));
  }
}
