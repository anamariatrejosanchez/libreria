import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/libro.dart';

class ApiService {
  Future<List<Libro>> obtenerLibros() async {
    try {
      final url = Uri.parse(
        'https://openlibrary.org/subjects/fiction.json?limit=20',
      );

      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception("Error HTTP: ${response.statusCode}");
      }

      final Map<String, dynamic> data = json.decode(response.body);

      final List works = data['works'] ?? [];

      return works.map((item) {
        return Libro.fromOpenLibrary(item);
      }).toList();
    } catch (e) {
      print("🔥 ERROR API: $e");
      throw Exception("Error al cargar libros");
    }
  }
}
