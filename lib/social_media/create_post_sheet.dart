import 'package:flutter/material.dart';
import '../dandelion_theme.dart';
import 'post.dart';

class CreatePostSheet extends StatefulWidget {
  final String username;

  const CreatePostSheet({super.key, required this.username});

  @override
  State<CreatePostSheet> createState() => _CreatePostSheetState();
}

class _CreatePostSheetState extends State<CreatePostSheet> {
  final _captionController = TextEditingController();
  final _imageController = TextEditingController();

  void submitPost() {
    final caption = _captionController.text.trim();
    final imageUrl = _imageController.text.trim();
    if (caption.isEmpty || imageUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Complete both fields before submitting!')),
      );
      return;
    }
    final uri = Uri.tryParse(imageUrl);
    if (uri == null || !uri.hasAuthority ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid HTTP or HTTPS image URL.')),
      );
      return;
    }
    Navigator.pop(context, Post(
      username: widget.username,
      caption: caption,
      imageUrl: imageUrl,
    ));
  }

  @override
  void dispose() {
    _captionController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: 22, right: 22, top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 48,
              height: 5,
              decoration: BoxDecoration(
                color: DandelionTheme.outline,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Share a moment',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          const Text('A photograph and a few words tell a story.',
            style: TextStyle(color: DandelionTheme.muted)),
          const SizedBox(height: 22),
          TextField(
            controller: _captionController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Caption',
              prefixIcon: Icon(Icons.edit_outlined),
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _imageController,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Image URL',
              prefixIcon: Icon(Icons.image_outlined),
            ),
          ),
          const SizedBox(height: 22),
          ElevatedButton.icon(
            onPressed: submitPost,
            icon: const Icon(Icons.send_rounded),
            label: const Text('Publish moment'),
          ),
        ],
      ),
    );
  }
}
