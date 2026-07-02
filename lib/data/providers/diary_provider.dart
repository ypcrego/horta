import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/diary_entry.dart';
import '../seed/seed_data.dart';

part 'diary_provider.g.dart';

@riverpod
class DiaryEntries extends _$DiaryEntries {
  @override
  List<DiaryEntry> build() {
    return SeedData.initialDiaryEntries;
  }

  void add(DiaryEntry entry) {
    state = [entry, ...state];
  }

  void updateEntry(DiaryEntry entry) {
    state = [
      for (final e in state)
        if (e.id == entry.id) entry else e,
    ];
  }

  void deleteEntry(String id) {
    state = state.where((e) => e.id != id).toList();
  }
}
