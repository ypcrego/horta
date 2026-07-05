import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/event.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'events_provider.g.dart';

@riverpod
class Events extends _$Events {
  @override
  FutureOr<List<SharedEvent>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('events')
        .select()
        .eq('garden_id', gardenId);

    return response.map((e) => SharedEvent.fromJson(e)).toList();
  }

  Future<void> add(SharedEvent event) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase.from('events').insert(event.toJson());
    
    // Optimistic UI update
    final currentState = state.value ?? [];
    state = AsyncData([...currentState, event]);
  }

  Future<void> updateEvent(SharedEvent event) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase
        .from('events')
        .update(event.toJson())
        .eq('id', event.id);
    ref.invalidateSelf();
  }

  Future<void> finalizeEvent(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase
        .from('events')
        .update({'status': EventStatus.completed.name})
        .eq('id', id);
    ref.invalidateSelf();
  }

  Future<void> deleteEvent(String id) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase.from('events').delete().eq('id', id);
    ref.invalidateSelf();
  }

  Future<void> toggleAttendance(String eventId, String userName) async {
    final supabase = ref.watch(supabaseClientProvider);
    
    // Optimistic update could be done, but for simplicity we fetch the current state or find it in the current list
    final currentState = state.value;
    if (currentState == null) return;
    
    final eventIndex = currentState.indexWhere((e) => e.id == eventId);
    if (eventIndex == -1) return;
    
    final event = currentState[eventIndex];
    
    final bool isAttending = event.confirmedVolunteers.contains(userName);
    final updatedVolunteers = isAttending
        ? event.confirmedVolunteers.where((n) => n != userName).toList()
        : [...event.confirmedVolunteers, userName];
        
    final updatedConfirmed = isAttending ? event.confirmed - 1 : event.confirmed + 1;
    
    final updatedEvent = event.copyWith(
      confirmedVolunteers: updatedVolunteers,
      confirmed: updatedConfirmed,
    );

    await supabase
        .from('events')
        .update(updatedEvent.toJson())
        .eq('id', eventId);
        
    ref.invalidateSelf();
  }
}
