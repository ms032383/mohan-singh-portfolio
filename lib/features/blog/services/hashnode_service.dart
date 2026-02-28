import 'package:dio/dio.dart';
import '../models/blog_post.dart';

class HashnodeService {
  final Dio _dio = Dio();
  
  // TODO: Replace with your actual Hashnode domain or username.
  static const String _hashnodeDomain = 'monkcode.hashnode.dev'; 

  Future<List<BlogPost>> fetchPosts() {
    return _fetchPosts(_hashnodeDomain);
  }

  Future<List<BlogPost>> _fetchPosts(String domain) async {
    const String endpoint = 'https://gql.hashnode.com/';
    
    final String query = '''
      query Publication {
        publication(host: "''' + domain + '''") {
          posts(first: 10) {
            edges {
              node {
                title
                brief
                slug
                url
                coverImage {
                  url
                }
                content {
                  markdown
                }
                readTimeInMinutes
                publishedAt
              }
            }
          }
        }
      }
    ''';

    try {
      final response = await _dio.post(
        endpoint,
        data: {'query': query},
      );

      final data = response.data;
      if (data != null && data['data'] != null && data['data']['publication'] != null) {
        final edges = data['data']['publication']['posts']['edges'] as List;
        return edges.map((edge) => BlogPost.fromJson(edge['node'])).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching hashnode posts: \$e');
      throw Exception('Failed to load blog posts');
    }
  }
}
