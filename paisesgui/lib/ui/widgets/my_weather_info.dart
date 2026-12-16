import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paisesgui/providers/weather_provider.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class MyWeatherInfo extends StatelessWidget {
  const MyWeatherInfo({
    required this.latitud,
    required this.longitud,
    super.key,
  });

  final double? latitud;
  final double? longitud;

  @override
  Widget build(BuildContext context) {
    var weather = Provider.of<WeatherProvider>(context);
    if (latitud == null || longitud == null) {
      return const Center(child: Text('No hay coordenadas disponibles'));
    }
    weather.cargarClima(latitud!, longitud!);
    if (weather.error != null) {
      return Center(child: Text(weather.error!));
    }
    if (weather.info == null) {
      return const MyCircularProgressIndicator();
    }
    if (weather.info['current_weather'] == null) {
      return const Center(child: Text('No hay información del tiempo'));
    }
            String temperatura =
                weather.info["current_weather"]["temperature"].toString();
            String velViento =
                weather.info["current_weather"]["windspeed"].toString();
            String direccionViento =
                weather.info["current_weather"]["winddirection"].toString();
            String codigo =
                weather.info["current_weather"]["weathercode"].toString();

            return Column(
              children: [
                _obtenerIconoTiempo(codigo),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.thermostat,
                      size: 35,
                    ),
                    Text(
                      "$temperaturaº",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wind_power, size: 35),
                    const SizedBox(width: 30),
                    Text(
                      "$velViento km/h",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(width: 30),
                    obtenerWidgetDireccionViento(direccionViento, context),
                  ],
                ),
              ],
            );
  }

  Widget obtenerWidgetDireccionViento(
      String direccionViento, BuildContext context) {
    double dir = double.parse(direccionViento);
    late Icon icono;
    late String nombreViento;

    if (dir >= 22.5 && dir < 67.5) {
      icono = const Icon(Icons.north_east);
      nombreViento = "Gregal";
    } else if (dir >= 67.5 && dir < 112.5) {
      icono = const Icon(Icons.east);
      nombreViento = "Levante";
    } else if (dir >= 112.5 && dir < 157.5) {
      icono = const Icon(Icons.south_east);
      nombreViento = "Jaloque";
    } else if (dir >= 157.5 && dir < 202.5) {
      icono = const Icon(Icons.south);
      nombreViento = "Mediodía";
    } else if (dir >= 202.5 && dir < 247.5) {
      icono = const Icon(Icons.south_west);
      nombreViento = "Lebeche";
    } else if (dir >= 247.5 && dir < 292.5) {
      icono = const Icon(Icons.west);
      nombreViento = "Poniente";
    } else if (dir >= 292.5 && dir < 337.5) {
      icono = const Icon(Icons.north_west);
      nombreViento = "Mistral";
    } else {
      icono = const Icon(Icons.north);
      nombreViento = "Tramontana";
    }

    return Row(children: [
      Text(
        nombreViento,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      icono,
    ]);
  }

  // Codigos de https://open-meteo.com/en/docs/dwd-api

  Widget _obtenerIconoTiempo(String value) {
    Set<String> sol = <String>{"0"};
    Set<String> pocasNubes = <String>{"1", "2", "3"};
    Set<String> nubes = <String>{"45", "48"};
    Set<String> lluviaSuave = <String>{"51", "53", "55"};
    Set<String> lluvia = <String>{
      "61",
      "63",
      "65",
      "66",
      "67",
      "80",
      "81",
      "82",
      "95",
      "96",
      "99"
    };
    Set<String> neu = <String>{"71", "73", "75", "77", "85", "86"};

    if (sol.contains(value)) {
      return Image.asset("assets/icons/png/soleado.png");
    }
    if (pocasNubes.contains(value)) {
      return Image.asset("assets/icons/png/poco_nublado.png");
    }
    if (nubes.contains(value)) {
      return Image.asset("assets/icons/png/nublado.png");
    }
    if (lluviaSuave.contains(value)) {
      return Image.asset("assets/icons/png/lluvia_debil.png");
    }
    if (lluvia.contains(value)) {
      return Image.asset("assets/icons/png/lluvia.png");
    }
    if (neu.contains(value)) {
      return Image.asset("assets/icons/png/nieve.png");
    }

    return Image.asset("assets/icons/png/poco_nublado.png");
  }
}
