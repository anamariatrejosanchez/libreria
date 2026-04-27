import 'dart:io';
import 'package:flutter/material.dart';
import '../models/libro.dart';
import '../services/camera_service.dart';
import '../services/gps_service.dart';

class DetallePage extends StatefulWidget {
  final Libro libro;

  const DetallePage({super.key, required this.libro});

  @override
  State<DetallePage> createState() => _DetallePageState();
}

class _DetallePageState extends State<DetallePage> {
  final cameraService = CameraService();
  final gpsService = GpsService();

  List<File> imagenes = [];
  String ubicacion = "Ubicación no obtenida";

  @override
  void initState() {
    super.initState();
    cargarFotos();
  }

  void cargarFotos() async {
    final fotos = await cameraService.obtenerFotos(widget.libro.id.toString());

    setState(() {
      imagenes = fotos;
    });
  }

  void tomarFoto() async {
    final foto = await cameraService.tomarFoto(widget.libro.id.toString());

    if (foto != null) {
      setState(() {
        imagenes.add(foto);
      });
    }
  }

  void obtenerUbicacion() async {
    try {
      final direccion = await gpsService.obtenerDireccion();

      setState(() {
        ubicacion = direccion;
      });
    } catch (e) {
      setState(() {
        ubicacion = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final libro = widget.libro;

    return Scaffold(
      appBar: AppBar(title: Text(libro.nombre), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: libro.imagen.isNotEmpty
                  ? Image.network(libro.imagen, height: 200)
                  : const Icon(Icons.book, size: 100),
            ),

            const SizedBox(height: 20),

            Text(
              libro.nombre,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text("Autor: ${libro.autor}", style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 20),

            const Text(
              "Descripción:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(libro.descripcion),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: tomarFoto,
                child: const Text("Tomar foto del libro 📸"),
              ),
            ),

            const SizedBox(height: 10),

            imagenes.isEmpty
                ? const Center(child: Text("No hay fotos"))
                : SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: imagenes.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(5),
                          child: Image.file(imagenes[index]),
                        );
                      },
                    ),
                  ),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: obtenerUbicacion,
                child: const Text("Guardar ubicación 📍"),
              ),
            ),

            const SizedBox(height: 10),

            Center(child: Text(ubicacion, textAlign: TextAlign.center)),
          ],
        ),
      ),
    );
  }
}
