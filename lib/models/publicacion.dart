class Publicacion {
  final int id;
  final int userId;
  final String titulo;
  final String cuerpo;

  Publicacion({
    required this.id,
    required this.userId,
    required this.titulo,
    required this.cuerpo,
  });

  factory Publicacion.fromJson(Map<String, dynamic> json) {
    return Publicacion(
      id: json['id'],
      userId: json['userId'],
      titulo: json['title'],
      cuerpo: json['body'],
    );
  }
}
