import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/usuario.dart';
import '../models/publicacion.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Obtener usuarios
  Future<List<Usuario>> obtenerUsuarios() async {
    final respuesta = await http.get(Uri.parse('$baseUrl/users'));

    if (respuesta.statusCode != 200) {
      throw Exception('Error al obtener usuarios: ${respuesta.statusCode}');
    }

    final List datos = jsonDecode(respuesta.body);

    return datos.map((json) => Usuario.fromJson(json)).toList();
  }

  // Obtener publicaciones
  Future<List<Publicacion>> obtenerPublicaciones() async {
    final respuesta = await http.get(Uri.parse('$baseUrl/posts'));

    if (respuesta.statusCode != 200) {
      throw Exception(
        'Error al obtener publicaciones: ${respuesta.statusCode}',
      );
    }

    final List datos = jsonDecode(respuesta.body);

    return datos.map((json) => Publicacion.fromJson(json)).toList();
  }
}
