import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:flutter/material.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class InfoPaisDetalle extends StatelessWidget {
  const InfoPaisDetalle({
    super.key,
    required this.nombrePais,
  });

  final String nombrePais;

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);
    providerPaises.nombrePaisActual = nombrePais;
    return Scaffold(
      appBar: AppBar(title: const Text("Población y tiempo")),
      body: providerPaises.errorPais != null
          ? Center(child: Text(providerPaises.errorPais!))
          : providerPaises.paisActual == null
              ? const MyCircularProgressIndicator()
              : SingleChildScrollView(
            child: Column(
              children: [
                MyWeatherInfo(
                  longitud: providerPaises.paisActual!.longitud,
                  latitud: providerPaises.paisActual!.latitud,
                ),
                Row(
                  children: [
                    const Expanded(child: Text("Población")),
                    Expanded(child: Text("${providerPaises.paisActual!.poblacion}")),
                  ],
                ),
                Row(
                  children: [
                    const Expanded(child: Text("Latitud")),
                    Expanded(child: Text("${providerPaises.paisActual!.latitud}")),
                  ],
                ),
                Row(
                  children: [
                    const Expanded(child: Text("Longitud")),
                    Expanded(child: Text("${providerPaises.paisActual!.longitud}")),
                  ],
                ),
              ],
            ),
          ),
    );
  }
}
