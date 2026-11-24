import 'package:flutter/material.dart';
import '../dandelion_theme.dart';
import 'post.dart';

class PostCard extends StatefulWidget {
  final Post post;
  final VoidCallback? onChanged;

  const PostCard({super.key, required this.post, this.onChanged});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  final commentController = TextEditingController();
  final List<String> comments = [];
  bool showComments = false;
  bool isLiked = false;

  void toggleLike() {
    setState(() => isLiked = !isLiked);
    widget.onChanged?.call();
  }

  void addComment() {
    final comment = commentController.text.trim();
    if (comment.isEmpty) return;
    setState(() {
      comments.add(comment);
      showComments = true;
    });
    commentController.clear();
    widget.onChanged?.call();
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final username = post.username.trim();
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: DandelionTheme.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            post.imageUrl,
            width: double.infinity,
            height: 360,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              width: double.infinity,
              height: 260,
              color: DandelionTheme.paleYellow,
              child: const Center(
                child: Icon(Icons.broken_image_outlined,
                    size: 48, color: DandelionTheme.muted),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: DandelionTheme.paleYellow,
                  child: Text(username.isEmpty ? '?' : username[0].toUpperCase(),
                      style: const TextStyle(
                          color: DandelionTheme.ink,
                          fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(username,
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      const Text('Captured moments',
                          style: TextStyle(
                              fontSize: 12, color: DandelionTheme.muted)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: toggleLike,
                  tooltip: isLiked ? 'Unlike' : 'Like',
                  icon: Icon(isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded),
                  color: isLiked
                      ? const Color(0xFFD95F53)
                      : DandelionTheme.ink,
                ),
                IconButton(
                  onPressed: () => setState(() => showComments = !showComments),
                  tooltip: 'Comments',
                  icon: const Icon(Icons.chat_bubble_outline_rounded),
                  color: DandelionTheme.ink,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 2, 17, 5),
            child: Text(post.caption,
                style: const TextStyle(fontSize: 15, height: 1.5)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 4, 17, 14),
            child: Text(
              '${comments.length} ${comments.length == 1 ? 'comment' : 'comments'}',
              style: const TextStyle(fontSize: 12, color: DandelionTheme.muted),
            ),
          ),
          if (showComments) ...[
            const Divider(height: 1, color: DandelionTheme.outline),
            for (final comment in comments)
              Padding(
                padding: const EdgeInsets.fromLTRB(17, 12, 17, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.subdirectory_arrow_right_rounded,
                        size: 16, color: DandelionTheme.muted),
                    const SizedBox(width: 8),
                    Expanded(child: Text(comment)),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: commentController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => addComment(),
                      decoration: const InputDecoration(
                        hintText: 'Write a comment...',
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: addComment,
                    tooltip: 'Send comment',
                    icon: const Icon(Icons.arrow_upward_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: DandelionTheme.yellow,
                      foregroundColor: DandelionTheme.ink,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
