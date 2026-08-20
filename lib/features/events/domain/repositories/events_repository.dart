import '../../data/models/expo_model.dart';

abstract class EventsRepository {
  Future<List<ExpoModel>> getExpos();
}
