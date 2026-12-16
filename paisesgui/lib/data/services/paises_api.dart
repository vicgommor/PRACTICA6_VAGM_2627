import 'dart:convert';
import 'package:http/http.dart' as http;

class PaisesApi {
  String urlBase;

  PaisesApi(this.urlBase);

  Future<List<dynamic>> getContinentes() async {
    String url = "$urlBase/continentes";
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      String body = utf8.decode(response.bodyBytes);
      final bodyJSON = jsonDecode(body);
      return bodyJSON as List;
    } else {
      throw Exception('Error al obtener los datos: ${response.statusCode}');
    }
  }

  Future<List<dynamic>> getPaises(String continente) async {
    String url = "$urlBase/paises/$continente";
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      String body = utf8.decode(response.bodyBytes);
      final bodyJSON = jsonDecode(body);
      return bodyJSON as List;
    } else {
      throw Exception('Error al obtener los datos: ${response.statusCode}');
    }
  }

  Future<dynamic> infoPais(String pais) async {
    String url = "$urlBase/infoPais/$pais";
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      String body = utf8.decode(response.bodyBytes);
      final bodyJSON = jsonDecode(body);
      return bodyJSON;
    } else {
      throw Exception('Error al obtener los datos: ${response.statusCode}');
    }
  }
}
