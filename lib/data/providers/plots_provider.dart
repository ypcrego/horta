import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/plot.dart';
import 'active_garden_provider.dart';
import 'package:horta_app/data/providers/supabase_provider.dart';

part 'plots_provider.g.dart';

@riverpod
Future<List<Plot>> plots(Ref ref) async {
  final gardenId = ref.watch(activeGardenProvider);
  if (gardenId == null) return [];

  final client = ref.watch(supabaseClientProvider);
  final response = await client
      .from('plots')
      .select()
      .eq('garden_id', gardenId)
      .order('number');

  return response.map((json) => Plot.fromJson(json)).toList();
}
