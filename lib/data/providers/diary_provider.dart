import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/diary_entry.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'diary_provider.g.dart';

@riverpod
class DiaryEntries extends _$DiaryEntries {
  @override
  FutureOr<List<DiaryEntry>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('diary_entries')
        .select()
        .eq('garden_id', gardenId);

    return response.map((e) => DiaryEntry.fromJson(e)).toList();
  }

  Future<void> add(DiaryEntry entry) async {
    final supabase = ref.watch(supabaseClientProvider);
    // Omit 'id' so the DB generates a UUID via gen_random_uuid().
    final payload = entry.toJson()..remove('id');
    await supabase.from('diary_entries').insert(payload);
    ref.invalidateSelf();
  }

  Future<void> updateEntry(DiaryEntry entry) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase
        .from('diary_entries')
        .update(entry.toJson())
        .eq('id', entry.id);
    ref.invalidateSelf();
  }

  Future<void> deleteEntry(String id) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase.from('diary_entries').delete().eq('id', id);
    ref.invalidateSelf();
  }
}
