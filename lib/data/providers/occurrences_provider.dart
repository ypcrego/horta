import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/occurrence.dart';
import '../seed/seed_data.dart';

part 'occurrences_provider.g.dart';

@riverpod
class Occurrences extends _$Occurrences {
  @override
  List<SharedOccurrence> build() {
    return SeedData.initialOccurrences;
  }

  void add(SharedOccurrence occurrence) {
    state = [...state, occurrence];
  }

  void updateOccurrence(SharedOccurrence occurrence) {
    state = [
      for (final o in state)
        if (o.id == occurrence.id) occurrence else o,
    ];
  }

  void deleteOccurrence(String id) {
    state = state.where((o) => o.id != id).toList();
  }
}
