
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Para Flutter Windows executando no mesmo computador:
  static const String baseUrl = 'http://localhost:3000/api';

  static Future<List<dynamic>> buscarCategorias() async {
    final url = Uri.parse('$baseUrl/categorias');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception(
      'Erro ao buscar categorias: ${response.statusCode}',
    );
  }
}
