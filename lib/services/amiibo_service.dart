import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';

class AmiiboService {
  static const String baseUrl = 'https://www.amiiboapi.com/api/amiibo';

  // Get all amiibo
  Future<List<AmiiboModel>> getAllAmiibo() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> amiiboList = data['amiibo'];
        return amiiboList.map((json) => AmiiboModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load amiibo: Status ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching amiibo: $e');
    }
  }

  // Get amiibo by head
  Future<List<AmiiboModel>> getAmiiboByHead(String head) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/?head=$head'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> amiiboList = data['amiibo'];
        return amiiboList.map((json) => AmiiboModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load amiibo by head: Status ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching amiibo by head: $e');
    }
  }

  // Search amiibo by name (client-side filtering)
  Future<List<AmiiboModel>> searchAmiibo(String query) async {
    try {
      final allAmiibo = await getAllAmiibo();
      if (query.isEmpty) return allAmiibo;

      return allAmiibo.where((amiibo) {
        return amiibo.name.toLowerCase().contains(query.toLowerCase()) ||
            amiibo.gameSeries.toLowerCase().contains(query.toLowerCase()) ||
            amiibo.character.toLowerCase().contains(query.toLowerCase());
      }).toList();
    } catch (e) {
      throw Exception('Error searching amiibo: $e');
    }
  }
}
