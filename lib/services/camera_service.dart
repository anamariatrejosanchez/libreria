import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class CameraService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> tomarFoto(String libroId) async {
    final XFile? foto = await _picker.pickImage(source: ImageSource.camera);

    if (foto == null) return null;

    final dir = await getApplicationDocumentsDirectory();

    final carpeta = Directory('${dir.path}/libros/$libroId');

    if (!await carpeta.exists()) {
      await carpeta.create(recursive: true);
    }

    final nombre = DateTime.now().millisecondsSinceEpoch.toString();
    final nuevaRuta = '${carpeta.path}/$nombre.jpg';

    final nuevaImagen = await File(foto.path).copy(nuevaRuta);

    return nuevaImagen;
  }

  Future<List<File>> obtenerFotos(String libroId) async {
    final dir = await getApplicationDocumentsDirectory();
    final carpeta = Directory('${dir.path}/libros/$libroId');

    if (!await carpeta.exists()) return [];

    final archivos = carpeta.listSync();

    return archivos.map((e) => File(e.path)).toList();
  }
}
