import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class GpsService {
  Future<String> obtenerDireccion() async {
    bool servicioActivo;
    LocationPermission permiso;

    servicioActivo = await Geolocator.isLocationServiceEnabled();
    if (!servicioActivo) {
      throw Exception("Activa el GPS");
    }

    permiso = await Geolocator.checkPermission();

    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();

      if (permiso == LocationPermission.denied) {
        throw Exception("Permiso denegado");
      }
    }

    if (permiso == LocationPermission.deniedForever) {
      throw Exception("Permiso denegado permanentemente");
    }

    Position posicion = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    List<Placemark> lugares = await placemarkFromCoordinates(
      posicion.latitude,
      posicion.longitude,
    );

    Placemark lugar = lugares.first;

    return "${lugar.street}, ${lugar.locality}, ${lugar.country}";
  }
}
