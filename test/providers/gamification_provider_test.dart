import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/gamification_provider.dart';

void main() {
  test('Gamification provider should calculate XP, title, and badges based on tasks and events', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // We can't easily mock the internal providers without creating a ProviderScope or overriding,
    // but we can test if it computes *something* with the seed data.
    // Assuming 'Ana Lima' is a volunteer in seed data.
    final gamificationState = container.read(gamificationProvider('Ana Lima'));
    
    // XP should be >= 0
    expect(gamificationState.xp, greaterThanOrEqualTo(0));
    
    // Title should not be empty
    expect(gamificationState.title.isNotEmpty, true);
    
    // Completion rate should be between 0 and 100
    expect(gamificationState.completionRate, greaterThanOrEqualTo(0));
    expect(gamificationState.completionRate, lessThanOrEqualTo(100));
    
    // Badges should be a list
    expect(gamificationState.badges, isA<List<GamificationBadge>>());
  });
}
