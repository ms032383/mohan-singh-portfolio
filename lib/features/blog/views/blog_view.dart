import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/app_theme.dart';
import '../../../shared/widgets/glass_card.dart';
import '../providers/blog_provider.dart';
import '../models/blog_post.dart';
import 'inline_markdown_viewer.dart';

class BlogView extends ConsumerStatefulWidget {
  const BlogView({super.key});

  @override
  ConsumerState<BlogView> createState() => _BlogViewState();
}

class _BlogViewState extends ConsumerState<BlogView> {
  BlogPost? _selectedPost;

  @override
  Widget build(BuildContext context) {
    if (_selectedPost != null) {
      return InlineMarkdownViewer(
        post: _selectedPost!,
        onClose: () {
          setState(() {
            _selectedPost = null;
          });
        },
      );
    }

    final postsAsync = ref.watch(blogPostsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ZA EYN // KNOWLEDGE_BASE',
                    style: AppTheme.darkTheme.textTheme.displaySmall?.copyWith(
                        color: AppTheme.electricCyan,
                        fontSize: 10,
                        letterSpacing: 4)),
                const SizedBox(height: 8),
                Text('TECH_BLOG',
                    style: AppTheme.darkTheme.textTheme.displayMedium),
              ],
            ),
            const Icon(Icons.article, color: AppTheme.electricCyan, size: 32),
          ],
        ),
        const SizedBox(height: 32),
        Expanded(
          child: postsAsync.when(
            data: (posts) {
              if (posts.isEmpty) {
                return const Center(child: Text('No posts found. Please make sure to update the domain in hashnode_service.dart'));
              }
              return LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = constraints.maxWidth > 800 ? 3 : 2;
                  
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 0.8,
                      crossAxisSpacing: 24,
                      mainAxisSpacing: 24,
                    ),
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return _BlogCard(
                        post: post,
                        onTap: () {
                           setState(() {
                             _selectedPost = post;
                           });
                        },
                      );
                    },
                  );
                }
              );
            },
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppTheme.electricCyan),
            ),
            error: (err, stack) => Center(
              child: Text('Error: \$err\nMake sure your Hashnode domain is correctly configured.', 
                  style: const TextStyle(color: Colors.redAccent)),
            ),
          ),
        ),
      ],
    );
  }
}

class _BlogCard extends StatelessWidget {
  final BlogPost post;
  final VoidCallback onTap;

  const _BlogCard({required this.post, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (post.coverImageUrl.isNotEmpty)
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    post.coverImageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.white12,
                      child: const Icon(Icons.image_not_supported, color: Colors.white38),
                    ),
                  ),
                ),
              )
            else
              Expanded(
                flex: 3,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white12,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: const Center(
                    child: Icon(Icons.article, color: AppTheme.electricCyan, size: 48),
                  ),
                ),
              ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.title,
                      style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        post.brief,
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.white54,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
