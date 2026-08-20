import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/lead_model.dart';
import '../../data/models/company_model.dart';
import '../../data/models/lead_stats_model.dart';
import '../../data/models/product_model.dart';
import '../../data/sources/exhibitor_remote_data_source.dart';

part 'leads_provider.g.dart';

@riverpod
class CompanyNotifier extends _$CompanyNotifier {
  @override
  FutureOr<CompanyModel> build() async {
    return ref.read(exhibitorRemoteDataSourceProvider).getMyCompany();
  }

  Future<void> requestEnrollment(String expoId) async {
    await ref.read(exhibitorRemoteDataSourceProvider).requestEnrollment(expoId);
    ref.invalidate(enrollmentRequestsProvider);
  }
}

@riverpod
Future<List<dynamic>> enrollmentRequests(EnrollmentRequestsRef ref) {
  return ref.read(exhibitorRemoteDataSourceProvider).getEnrollmentRequests();
}

@riverpod
class LeadsNotifier extends _$LeadsNotifier {
  @override
  FutureOr<List<LeadModel>> build() async {
    return ref.read(exhibitorRemoteDataSourceProvider).getLeads();
  }

  Future<void> addLead(String visitorId, String expoId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(exhibitorRemoteDataSourceProvider).addLead(visitorId, expoId);
      return ref.read(exhibitorRemoteDataSourceProvider).getLeads();
    });
  }

  Future<void> updateLeadStatus(String leadId, LeadStatus status) async {
    state = await AsyncValue.guard(() async {
      await ref.read(exhibitorRemoteDataSourceProvider).updateLeadStatus(leadId, status);
      return ref.read(exhibitorRemoteDataSourceProvider).getLeads();
    });
  }
}

@riverpod
class LeadStatsNotifier extends _$LeadStatsNotifier {
  @override
  FutureOr<LeadStatsModel> build() async {
    return ref.read(exhibitorRemoteDataSourceProvider).getLeadStats();
  }
}

@riverpod
class CatalogNotifier extends _$CatalogNotifier {
  @override
  FutureOr<List<ProductModel>> build() async {
    return ref.read(exhibitorRemoteDataSourceProvider).getCatalog();
  }

  Future<void> addProduct(String name, String desc, String price, String? url) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(exhibitorRemoteDataSourceProvider).addProduct({
        'name': name,
        'description': desc,
        'price': price,
        'imageUrl': url,
      });
      return ref.read(exhibitorRemoteDataSourceProvider).getCatalog();
    });
  }

  Future<void> removeProduct(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(exhibitorRemoteDataSourceProvider).removeProduct(id);
      return ref.read(exhibitorRemoteDataSourceProvider).getCatalog();
    });
  }
}

@riverpod
AsyncValue<int> hotLeadsCount(HotLeadsCountRef ref) {
  final leadsAsync = ref.watch(leadsNotifierProvider);
  return leadsAsync.whenData((leads) => leads.where((l) => l.status == LeadStatus.hot).length);
}
