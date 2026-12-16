import 'package:flutter/foundation.dart';
import 'package:paisesgui/data/repositories/weather_repository.dart';

class WeatherProvider extends ChangeNotifier {
  double? _latitud;
  double? _longitud;
  dynamic info;
  String? error;

  void cargarClima(double latitud, double longitud) async {
    if (_latitud == latitud && _longitud == longitud) return;
    _latitud = latitud;
    _longitud = longitud;
    info = null;
    error = null;
    try {
      final clima = await RepositoryWeather.obtenerClima(
        latitud: latitud, longitud: longitud);
      if (_latitud != latitud || _longitud != longitud) return;
      info = clima;
      if (info == null) error = 'No hay información del tiempo';
    } catch (e) {
      if (_latitud != latitud || _longitud != longitud) return;
      error = e.toString();
    }
    notifyListeners();
  }
}
