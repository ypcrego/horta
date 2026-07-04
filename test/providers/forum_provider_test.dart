import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/forum_provider.dart';

void main() {
  test('Forum provider should add and toggle like', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Initial state check
    final initialMessages = container.read(forumProvider);
    final initialLength = initialMessages.length;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test addMessage
    container.read(forumProvider.notifier).addMessage('Test Content', 'Test Author');
    final afterAdd = container.read(forumProvider);
    expect(afterAdd.length, initialLength + 1);
    
    final newMessage = afterAdd.last;
    expect(newMessage.content, 'Test Content');
    expect(newMessage.author, 'Test Author');
    expect(newMessage.likes, 0);
    expect(newMessage.isLiked, false);

    // Test toggleLike
    container.read(forumProvider.notifier).toggleLike(newMessage.id);
    final afterLike = container.read(forumProvider).last;
    expect(afterLike.isLiked, true);
    expect(afterLike.likes, 1);

    container.read(forumProvider.notifier).toggleLike(newMessage.id);
    final afterUnlike = container.read(forumProvider).last;
    expect(afterUnlike.isLiked, false);
    expect(afterUnlike.likes, 0);
  });
}
