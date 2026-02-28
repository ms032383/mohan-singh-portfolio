import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/app_theme.dart';
import '../../../shared/widgets/glass_card.dart';
import '../models/blog_post.dart';

class InlineMarkdownViewer extends StatelessWidget {
  final BlogPost post;
  final VoidCallback onClose;

  const InlineMarkdownViewer({
    super.key,
    required this.post,
    required this.onClose,
  });

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(bottom: BorderSide(color: AppTheme.electricCyan.withOpacity(0.3))),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppTheme.electricCyan, size: 20),
                  onPressed: onClose,
                  tooltip: 'Back to Blog List',
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    post.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '\${post.readTimeInMinutes} min read',
                  style: const TextStyle(color: AppTheme.cyberLime, fontSize: 10),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.open_in_new, color: Colors.white54, size: 18),
                  onPressed: () => _launchUrl(post.url),
                  tooltip: 'Open in Browser',
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white54, size: 20),
                  onPressed: onClose,
                ),
              ],
            ),
          ),
          
          // Content Scroll
          Expanded(
             child: post.coverImageUrl.isNotEmpty 
             ? CustomScrollView(
               slivers: [
                 SliverToBoxAdapter(
                   child: AspectRatio(
                     aspectRatio: 21 / 9,
                     child: Image.network(
                       post.coverImageUrl,
                       fit: BoxFit.cover,
                     ),
                   ),
                 ),
                 SliverPadding(
                   padding: const EdgeInsets.all(32),
                   sliver: SliverToBoxAdapter(
                     child: _buildMarkdownBody(context),
                   ),
                 ),
               ],
             )
            : Padding(
                padding: const EdgeInsets.all(32),
                 child: SingleChildScrollView(
                   child: _buildMarkdownBody(context),
                 ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarkdownBody(BuildContext context) {
    return MarkdownBody(
      data: post.content.isEmpty ? '*No content available for this post.*' : post.content,
      selectable: true,
      onTapLink: (text, href, title) {
        if (href != null) _launchUrl(href);
      },
      styleSheet: MarkdownStyleSheet(
        p: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
          color: Colors.white70, 
          height: 1.6,
          fontSize: 14,
        ),
        h1: AppTheme.darkTheme.textTheme.displayMedium?.copyWith(
          color: AppTheme.electricCyan,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        h2: AppTheme.darkTheme.textTheme.displaySmall?.copyWith(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        h3: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
          color: Colors.white70,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        blockquote: const TextStyle(
          color: AppTheme.cyberLime,
          fontStyle: FontStyle.italic,
        ),
        blockquoteDecoration: BoxDecoration(
          border: const Border(left: BorderSide(color: AppTheme.cyberLime, width: 4)),
          color: AppTheme.cyberLime.withOpacity(0.1),
        ),
        code: const TextStyle(
          color: AppTheme.electricCyan,
          fontFamily: 'Courier',
          backgroundColor: Colors.transparent,
        ),
        codeblockPadding: const EdgeInsets.all(16),
        codeblockDecoration: BoxDecoration(
          color: Colors.black45,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white12),
        ),
      ),
    );
  }
}
