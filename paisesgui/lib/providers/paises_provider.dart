import 'package:flutter/foundation.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/domain/entities/pais.dart';

class PaisesProvider extends ChangeNotifier {
  final _paisesRepository = PaisesRepository(Config.urlApi);
  String? _continenteActual;
  String? _nombrePaisActual;
  List<Continente>? listaContinentes;
  List<Pais>? listaPaises;
  Pais? paisActual;
  String? errorContinentes;
  String? errorPaises;
  String? errorPais;

  PaisesProvider() {
    _cargarContinentes();
  }

  void _cargarContinentes() async {
    try {
      listaContinentes = await _paisesRepository.getContinentes();
    } catch (e) {
      errorContinentes = e.toString();
    }
    notifyListeners();
  }

  set continenteActual(String nombreContinente) {
    if (_continenteActual != nombreContinente) {
      listaPaises = null;
      errorPaises = null;
      _continenteActual = nombreContinente;
      _cargarPaises(nombreContinente);
    }
  }

  void _cargarPaises(String nombreContinente) async {
    try {
      final paises = await _paisesRepository.getPaises(nombreContinente);
      if (_continenteActual != nombreContinente) return;
      listaPaises = paises;
    } catch (e) {
      if (_continenteActual != nombreContinente) return;
      errorPaises = e.toString();
    }
    notifyListeners();
  }

  String get nombrePaisActual => _nombrePaisActual!;

  set nombrePaisActual(String nombrePais) {
    if (_nombrePaisActual != nombrePais) {
      _nombrePaisActual = nombrePais;
      paisActual = null;
      errorPais = null;
      _cargarPais(nombrePais);
    }
  }

  void _cargarPais(String nombrePais) async {
    try {
      final pais = await _paisesRepository.infoPais(nombrePais);
      if (_nombrePaisActual != nombrePais) return;
      paisActual = pais;
      if (pais == null) errorPais = 'No se ha encontrado el pais';
    } catch (e) {
      if (_nombrePaisActual != nombrePais) return;
      errorPais = e.toString();
    }
    notifyListeners();
  }
}
