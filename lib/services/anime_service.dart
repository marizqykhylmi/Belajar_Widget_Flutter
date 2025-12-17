import 'dart:convert';
import 'package:http/http.dart' as http;

class AnimeService {
  final String baseUrl = 'https://api.jikan.moe/v4';

  /// Ambil anime yang sedang tayang
  Future<List<dynamic>> getOngoingAnime() async {
    final response =
        await http.get(Uri.parse('$baseUrl/seasons/now'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal mengambil anime ongoing');
    }
  }

  /// Ambil anime populer
  Future<List<dynamic>> getPopularAnime() async {
    final response =
        await http.get(Uri.parse('$baseUrl/top/anime'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal mengambil anime populer');
    }
  }

  Future<List<dynamic>> getAnimeGenres() async {
  final response = await http.get(
    Uri.parse('$baseUrl/genres/anime'),
  );

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    return data['data'];
  } else {
    throw Exception('Gagal mengambil genre');
  }
}

  Future<List<dynamic>> searchAnime(String query) async {
  final url =
      'https://api.jikan.moe/v4/anime?q=$query&limit=20';

  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data['data'];
  } else {
    throw Exception('Gagal search anime');
  }
}


}
