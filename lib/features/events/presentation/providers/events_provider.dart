import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/expo_model.dart';
import '../../data/sources/events_remote_data_source.dart';
import 'package:expoconnects/features/exhibitor/data/sources/exhibitor_remote_data_source.dart';
import 'package:expoconnects/features/exhibitor/data/models/company_model.dart';

part 'events_provider.g.dart';

@riverpod
class EventsNotifier extends _$EventsNotifier {
  @override
  FutureOr<List<ExpoModel>> build() async {
    return ref.read(eventsRemoteDataSourceProvider).getExpos();
  }
}

@riverpod
Future<List<CompanyModel>> expoExhibitors(ExpoExhibitorsRef ref, String expoId) async {
  return ref.read(exhibitorRemoteDataSourceProvider).getCompaniesByExpo(expoId);
}
