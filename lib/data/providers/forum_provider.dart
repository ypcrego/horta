import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/forum_message.dart';

part 'forum_provider.g.dart';

@riverpod
class Forum extends _$Forum {
  @override
  List<ForumMessage> build() {
    return [
      const ForumMessage(
        id: '1',
        gardenId: 'mock_garden_1',
        author: 'Maria Santos',
        content:
            'Pessoal, alguém tem dicas para controlar pulgões naturalmente? Estou tendo problemas no canteiro de alfaces.',
        timestamp: 'Há 2 horas',
        likes: 5,
        replies: 3,
        isLiked: false,
      ),
      const ForumMessage(
        id: '2',
        gardenId: 'mock_garden_1',
        author: 'Carlos Mendes',
        content:
            'Ótima colheita de tomates hoje! Conseguimos 8kg. Obrigado a todos que ajudaram no cuidado! 🍅',
        timestamp: 'Há 4 horas',
        likes: 12,
        replies: 7,
        isLiked: true,
      ),
      const ForumMessage(
        id: '3',
        gardenId: 'mock_garden_1',
        author: 'Ana Lima',
        content:
            'Lembrete: Amanhã tem oficina de compostagem às 14h. Não percam!',
        timestamp: 'Há 6 horas',
        likes: 8,
        replies: 2,
        isLiked: false,
      ),
      const ForumMessage(
        id: '4',
        gardenId: 'mock_garden_1',
        author: 'Pedro Costa',
        content:
            'Alguém sabe quando é a próxima entrega de adubo orgânico? Preciso programar a adubação.',
        timestamp: 'Ontem',
        likes: 3,
        replies: 5,
        isLiked: false,
      ),
      const ForumMessage(
        id: '5',
        gardenId: 'mock_garden_1',
        author: 'João Silva',
        content:
            'Terminei de instalar o novo sistema de irrigação no canteiro 3. Agora está automatizado!',
        timestamp: 'Ontem',
        likes: 15,
        replies: 4,
        isLiked: true,
      ),
    ].reversed.toList();
  }

  void addMessage(String content, String author) {
    final newMessage = ForumMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      gardenId: 'mock_garden_1',
      author: author,
      content: content,
      timestamp: 'Agora',
      likes: 0,
      replies: 0,
      isLiked: false,
    );
    state = [...state, newMessage];
  }

  void toggleLike(String messageId) {
    state = state.map((msg) {
      if (msg.id == messageId) {
        return msg.copyWith(
          isLiked: !msg.isLiked,
          likes: msg.isLiked ? msg.likes - 1 : msg.likes + 1,
        );
      }
      return msg;
    }).toList();
  }
}
