import 'package:flutter/material.dart';
import '../dandelion_theme.dart';
import 'create_post_sheet.dart';
import 'post.dart';
import 'post_card.dart';

class SocialMediaPage extends StatefulWidget {
  final String username;

  const SocialMediaPage({super.key, required this.username});

  @override
  State<SocialMediaPage> createState() => _SocialMediaPageState();
}

class _SocialMediaPageState extends State<SocialMediaPage> {
  int selectedTab = 0;
  final List<Post> posts = [
    Post(
      username: 'JohnDoe',
      caption: 'Enjoying the sunny weather! ☀️',
      imageUrl: 'https://picsum.photos/id/20/900/1100',
    ),
    Post(
      username: 'JaneSmith',
      caption: 'Just finished a great book. 📖',
      imageUrl: 'https://picsum.photos/id/24/900/1100',
    ),
  ];

  Future<void> openCreatePostSheet() async {
    final newPost = await showModalBottomSheet<Post>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: DandelionTheme.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => CreatePostSheet(username: widget.username),
    );
    if (!mounted || newPost == null) return;
    setState(() {
      posts.insert(0, newPost);
      selectedTab = 0;
    });
  }

  void openPhoto(Post post) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: DandelionTheme.cream,
        insetPadding: const EdgeInsets.all(18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Image.network(
                      post.imageUrl,
                      width: double.infinity,
                      height: 380,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const SizedBox(
                        height: 240,
                        child: Center(child: Icon(Icons.broken_image_outlined)),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: IconButton.filledTonal(
                        onPressed: () => Navigator.pop(dialogContext),
                        icon: const Icon(Icons.close_rounded),
                        tooltip: 'Close',
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('@${post.username}',
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      Text(post.caption, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildGallery(List<Post> items) {
    if (items.isEmpty) return buildEmptyState('No photographs yet', 'Share a photo to start your collection.');
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 3 : 2;
        return GridView.builder(
          key: ValueKey('gallery_$selectedTab'),
          padding: const EdgeInsets.only(bottom: 100),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.82,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final post = items[index];
            return InkWell(
              onTap: () => openPhoto(post),
              borderRadius: BorderRadius.circular(8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  post.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: DandelionTheme.paleYellow,
                    child: const Icon(Icons.image_not_supported_outlined,
                        color: DandelionTheme.muted),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget buildEmptyState(String title, String subtitle) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.photo_library_outlined,
                size: 56, color: DandelionTheme.muted),
            const SizedBox(height: 16),
            Text(title,
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: DandelionTheme.muted)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final myPosts = posts.where((p) => p.username == widget.username).toList();
    final visiblePosts = selectedTab == 2 ? myPosts : posts;
    return Scaffold(
      backgroundColor: DandelionTheme.cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('STUDENT PHOTO JOURNAL',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 2.5,
                                  color: DandelionTheme.muted,
                                )),
                            SizedBox(height: 4),
                            Text('Moments.',
                                style: TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1.5,
                                  color: DandelionTheme.ink,
                                )),
                          ],
                        ),
                      ),
                      Material(
                        color: DandelionTheme.yellow,
                        borderRadius: BorderRadius.circular(18),
                        child: IconButton(
                          onPressed: openCreatePostSheet,
                          tooltip: 'Create a post',
                          icon: const Icon(Icons.add_rounded, size: 28),
                          color: DandelionTheme.ink,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      _tab('Feed', 0),
                      _tab('Gallery', 1),
                      _tab('My Posts', 2),
                    ],
                  ),
                ),
                const Divider(height: 1, color: DandelionTheme.outline),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                    child: selectedTab == 1
                        ? buildGallery(posts)
                        : visiblePosts.isEmpty
                            ? buildEmptyState('No posts yet',
                                'Tap the yellow + button to share a moment.')
                            : ListView.builder(
                                key: ValueKey('feed_$selectedTab'),
                                padding: const EdgeInsets.only(bottom: 96),
                                itemCount: visiblePosts.length,
                                itemBuilder: (context, index) {
                                  final post = visiblePosts[index];
                                  return PostCard(
                                    key: ObjectKey(post),
                                    post: post,
                                  );
                                },
                              ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(String name, int index) {
    final selected = selectedTab == index;
    return Padding(
      padding: const EdgeInsets.only(right: 26),
      child: InkWell(
        onTap: () => setState(() => selectedTab = index),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(name,
                  style: TextStyle(
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                    color: selected ? DandelionTheme.ink : DandelionTheme.muted,
                  )),
              const SizedBox(height: 8),
              Container(
                height: 3,
                width: 30,
                decoration: BoxDecoration(
                  color: selected ? DandelionTheme.yellow : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
