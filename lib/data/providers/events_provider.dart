import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/event.dart';
import '../seed/seed_data.dart';

part 'events_provider.g.dart';

@riverpod
class Events extends _$Events {
  @override
  List<SharedEvent> build() {
    return SeedData.initialEvents;
  }

  void add(SharedEvent event) {
    state = [...state, event];
  }

  void updateEvent(SharedEvent event) {
    state = [
      for (final e in state)
        if (e.id == event.id) event else e,
    ];
  }

  void deleteEvent(String id) {
    state = state.where((e) => e.id != id).toList();
  }
  
  void toggleAttendance(String eventId, String userName) {
    state = [
      for (final e in state)
        if (e.id == eventId)
          e.copyWith(
            confirmedVolunteers: e.confirmedVolunteers.contains(userName)
                ? e.confirmedVolunteers.where((n) => n != userName).toList()
                : [...e.confirmedVolunteers, userName],
            confirmed: e.confirmedVolunteers.contains(userName)
                ? e.confirmed - 1
                : e.confirmed + 1,
          )
        else
          e,
    ];
  }
}
