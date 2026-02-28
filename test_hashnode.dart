import 'package:dio/dio.dart';

void main() async {
  final dio = Dio();
  const endpoint = 'https://gql.hashnode.com/';
  
  final domain = 'monkcode.hashnode.dev';
  final query = '''
    query Publication {
      publication(host: "''' + domain + '''") {
        id
        title
        posts(first: 10) {
          edges {
            node {
              id
              title
              url
            }
          }
        }
      }
    }
  ''';

  try {
    final response = await dio.post(endpoint, data: {'query': query});
    print(response.data);
  } catch (e) {
    if (e is DioException) {
      print(e.response?.data);
    }
    print(e.toString());
  }
}
