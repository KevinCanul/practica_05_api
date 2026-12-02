import 'package:material_ui/material_ui.dart';

import '../models/publicacion.dart';
import '../services/api_service.dart';
import 'detalle_publicacion_screen.dart';

class PublicacionesScreen extends StatefulWidget {
  const PublicacionesScreen({super.key});

  @override
  State<PublicacionesScreen> createState() => _PublicacionesScreenState();
}

class _PublicacionesScreenState extends State<PublicacionesScreen> {
  final ApiService apiService = ApiService();

  late Future<List<Publicacion>> futuroPublicaciones;

  @override
  void initState() {
    super.initState();
    futuroPublicaciones = apiService.obtenerPublicaciones();
  }

  Future<void> actualizarPublicaciones() async {
    setState(() {
      futuroPublicaciones = apiService.obtenerPublicaciones();
    });

    await futuroPublicaciones;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Publicaciones REST'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Publicacion>>(
        future: futuroPublicaciones,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 50),
                  const SizedBox(height: 10),
                  Text('Error: ${snapshot.error}'),
                  ElevatedButton(
                    onPressed: actualizarPublicaciones,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final publicaciones = snapshot.data ?? [];

          if (publicaciones.isEmpty) {
            return const Center(
              child: Text('No hay publicaciones disponibles'),
            );
          }

          return RefreshIndicator(
            onRefresh: actualizarPublicaciones,
            child: ListView.builder(
              itemCount: publicaciones.length,
              itemBuilder: (context, index) {
                final publicacion = publicaciones[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${publicacion.id}')),
                    title: Text(
                      publicacion.titulo,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      publicacion.cuerpo,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetallePublicacionScreen(
                            publicacion: publicacion,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
