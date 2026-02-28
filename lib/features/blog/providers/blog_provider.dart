import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/blog_post.dart';
import '../services/hashnode_service.dart';

final hashnodeServiceProvider = Provider((ref) => HashnodeService());

final blogPostsProvider = FutureProvider<List<BlogPost>>((ref) async {
  final service = ref.watch(hashnodeServiceProvider);
  return service.fetchPosts();
});
