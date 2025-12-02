import 'package:location/location.dart';

class LocationUtil {

  // Método estático para obter a localização atual
  static Future<LocationData?> getCurrentLocation() async {
    Location location = Location();

    bool serviceEnabled;
    PermissionStatus permissionGranted;

    // 1. Verifica se o serviço de GPS está ativado
    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return null; // Usuário não ativou o GPS
      }
    }

    // 2. Verifica se o app tem permissão para usar a localização
    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return null; // Usuário negou a permissão
      }
    }

    // 3. Retorna a localização atual (Latitude, Longitude, Altitude, etc.)
    return await location.getLocation();
  }
}