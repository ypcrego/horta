class ForumMessage {
  final String id;
  final String author;
  final String content;
  final String timestamp;
  final int likes;
  final int replies;
  final bool isLiked;

  const ForumMessage({
    required this.id,
    required this.author,
    required this.content,
    required this.timestamp,
    required this.likes,
    required this.replies,
    this.isLiked = false,
  });

  ForumMessage copyWith({
    String? id,
    String? author,
    String? content,
    String? timestamp,
    int? likes,
    int? replies,
    bool? isLiked,
  }) {
    return ForumMessage(
      id: id ?? this.id,
      author: author ?? this.author,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      likes: likes ?? this.likes,
      replies: replies ?? this.replies,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
