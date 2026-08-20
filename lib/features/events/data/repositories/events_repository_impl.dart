import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/events_repository.dart';
import '../models/expo_model.dart';
import '../sources/events_remote_data_source.dart';

part 'events_repository_impl.g.dart';

@riverpod
EventsRepository eventsRepository(EventsRepositoryRef ref) {
  return EventsRepositoryImpl(ref.watch(eventsRemoteDataSourceProvider));
}

class EventsRepositoryImpl implements EventsRepository {
  final EventsRemoteDataSource _remoteDataSource;
  
  EventsRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<ExpoModel>> getExpos() {
    return _remoteDataSource.getExpos();
  }
}
