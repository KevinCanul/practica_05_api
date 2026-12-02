import 'package:flutter_test/flutter_test.dart';
import 'package:practica_05_api/models/usuario.dart';
import 'package:practica_05_api/models/publicacion.dart';

void main() {
  group('Pruebas de modelos JSON', () {
    test('Debe convertir correctamente un usuario', () {
      final json = {'id': 1, 'name': 'Kevin', 'email': 'kevin@example.com'};

      final usuario = Usuario.fromJson(json);

      expect(usuario.id, 1);
      expect(usuario.nombre, 'Kevin');
      expect(usuario.correo, 'kevin@example.com');
    });

    test('Debe convertir correctamente una publicación', () {
      final json = {
        'userId': 1,
        'id': 10,
        'title': 'Prueba de API REST',
        'body': 'Contenido de prueba',
      };

      final publicacion = Publicacion.fromJson(json);

      expect(publicacion.id, 10);
      expect(publicacion.userId, 1);
      expect(publicacion.titulo, 'Prueba de API REST');
      expect(publicacion.cuerpo, 'Contenido de prueba');
    });
  });
}
