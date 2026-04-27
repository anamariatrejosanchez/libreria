class Libro {
  final String id;
  final String nombre;
  final String autor;
  final String imagen;
  final String descripcion;

  Libro({
    required this.id,
    required this.nombre,
    required this.autor,
    required this.imagen,
    required this.descripcion,
  });

  factory Libro.fromOpenLibrary(Map<String, dynamic> json) {
    return Libro(
      id: json['key'] ?? '',
      nombre: json['title'] ?? 'Sin título',
      autor: (json['authors'] != null && json['authors'].isNotEmpty)
          ? json['authors'][0]['name']
          : 'Autor desconocido',
      imagen: (json['cover_id'] != null)
          ? 'https://covers.openlibrary.org/b/id/${json['cover_id']}-L.jpg'
          : '',
      descripcion: json['subject'] != null
          ? json['subject'].join(', ')
          : 'Sin descripción',
    );
  }
}
