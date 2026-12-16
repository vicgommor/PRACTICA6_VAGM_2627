import 'package:paisesgui/data/services/paises_api.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/domain/entities/pais.dart';

class PaisesRepository {
  late final String urlBase;
  late PaisesApi api;

  PaisesRepository(this.urlBase) {
    api = PaisesApi(urlBase);
  }

  Future<List<Continente>> getContinentes() async {
    List<dynamic> continentesJSON = await api.getContinentes();
    List<Continente> continentes = [];

    for (Map<String, dynamic> continenteJSON in continentesJSON) {
      continentes.add(Continente.fromJSON(continenteJSON));
    }

    return continentes;
  }

  Future<List<Pais>> getPaises(String continente) async {
    List<dynamic> paisesJSON;
    paisesJSON = await api.getPaises(continente);

    List<Pais> listaPaises = [];

    for (Map<String, dynamic> paisJSON in paisesJSON) {
      listaPaises.add(Pais.fromJSON(paisJSON));
    }

    return listaPaises;
  }

  Future<Pais?> infoPais(String nombrePais) async {
    var paisJSON = await api.infoPais(nombrePais);

    if (paisJSON == null) {
      return null;
    }

    Pais p = Pais.fromJSON(paisJSON);

    return p;
  }
}
