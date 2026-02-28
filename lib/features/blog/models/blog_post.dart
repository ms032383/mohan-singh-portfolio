class BlogPost {
  final String title;
  final String brief;
  final String slug;
  final String url;
  final String coverImageUrl;
  final String content;
  final DateTime? publishedAt;
  final int readTimeInMinutes;

  BlogPost({
    required this.title,
    required this.brief,
    required this.slug,
    required this.url,
    required this.coverImageUrl,
    required this.content,
    this.publishedAt,
    this.readTimeInMinutes = 0,
  });

  factory BlogPost.fromJson(Map<String, dynamic> json) {
    return BlogPost(
      title: json['title'] ?? 'Untitled',
      brief: json['brief'] ?? '',
      slug: json['slug'] ?? '',
      url: json['url'] ?? '',
      coverImageUrl: json['coverImage']?['url'] ?? '',
      content: json['content']?['markdown'] ?? '',
      readTimeInMinutes: json['readTimeInMinutes'] ?? 0,
      publishedAt: json['publishedAt'] != null
          ? DateTime.tryParse(json['publishedAt'])
          : null,
    );
  }
}
