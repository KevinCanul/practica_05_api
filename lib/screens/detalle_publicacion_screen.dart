import 'package:material_ui/material_ui.dart';

import '../models/publicacion.dart';

class DetallePublicacionScreen extends StatelessWidget {
  final Publicacion publicacion;

  const DetallePublicacionScreen({super.key, required this.publicacion});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de publicación'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 35,
                  child: Text(
                    '${publicacion.id}',
                    style: const TextStyle(fontSize: 22),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'ID de publicación',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              Text(
                '${publicacion.id}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'ID del usuario',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              Text(
                '${publicacion.userId}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Título',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              Text(
                publicacion.titulo,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Contenido',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              Text(
                publicacion.cuerpo,
                style: const TextStyle(fontSize: 17, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
