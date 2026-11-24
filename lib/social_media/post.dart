class Post {
  final String username;
  final String caption;
  final String imageUrl;
  bool isLiked;
  final List<String> comments;

  Post({
    required this.username,
    required this.caption,
    required this.imageUrl,
    this.isLiked = false,
    List<String>? comments,
  }) : comments = comments ?? [];
}
