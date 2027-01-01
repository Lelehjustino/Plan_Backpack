
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiData {
  static const String baseUrl = 'http://localhost:3000/api';

  final String endpoint;

  ApiData({required this.endpoint});

  // SELECT - Buscar registros
  Future<dynamic> select({String? id}) async {
    final url = Uri.parse(
      '$baseUrl/$endpoint${id != null ? '/$id' : ''}',
    );

    final response = await http.get(url);

    return _tratarResposta(response);
  }

  // INSERT - Inserir registro
  Future<dynamic> insert(Map<String, dynamic> dados) async {
    final url = Uri.parse('$baseUrl/$endpoint');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(dados),
    );

    return _tratarResposta(response);
  }

  // UPDATE - Atualizar registro
  Future<dynamic> update({
    required String id,
    required Map<String, dynamic> dados,
  }) async {
    final url = Uri.parse('$baseUrl/$endpoint/$id');

    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(dados),
    );

    return _tratarResposta(response);
  }

  // DELETE - Excluir registro
  Future<dynamic> delete({required String id}) async {
    final url = Uri.parse('$baseUrl/$endpoint/$id');

    final response = await http.delete(url);

    return _tratarResposta(response);
  }

  // Tratar respostas da API
  dynamic _tratarResposta(http.Response response) {
    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    }

    throw Exception(
      'Erro ${response.statusCode}: ${response.body}',
    );
  }
}
