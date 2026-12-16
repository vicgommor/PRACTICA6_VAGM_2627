class Pais {

  late String nombre; // Declaramos el nombre , e indicamos que lo inicializaremos después
  String? capital; 
  String? poblacion;
  String? imagen;
  String? descripcion;
  double? latitud;
  double? longitud;

  Pais({
    required this.nombre,
    this.capital,
    this.poblacion,
    this.imagen,
    this.descripcion,
    this.latitud,
    this.longitud,
  });

  /* 
  Constructor con nombre a partir de un diccionario.
  */
  Pais.fromJSON(Map<String, dynamic> json) {
    nombre = json["nombre"] ?? "";
    capital = json["capital"] ?? "";
    poblacion = json["poblacion"] ?? "";
    imagen = json["imagen"] ?? "";
    descripcion = json["descripcion"] ?? "";
    if (json["latitud"] != null) {
      latitud = double.parse(json["latitud"].toString());
    }
    if (json["longitud"] != null) {
      longitud = double.parse(json["longitud"].toString());
    }
  }

  @override
  String toString() {
    return "País: $nombre, capital: $capital, población: $poblacion, imagen: $imagen, descripción: $descripcion, coordenadas: ($latitud, $longitud)";
  }
}
