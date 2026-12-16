import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class InfoPaisDetalle extends StatelessWidget {
  const InfoPaisDetalle({super.key});

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);

    if (providerPaises.errorPais != null) {
      return Center(
        child: Text(providerPaises.errorPais!),
      );
    }

    if (providerPaises.paisActual == null) {
      return const MyCircularProgressIndicator();
    }

    Pais pais = providerPaises.paisActual!;

    return SingleChildScrollView(
      child: Column(
        children: [
          MyWeatherInfo(
            latitud: pais.latitud,
            longitud: pais.longitud,
          ),
          Row(
            children: [
              const Expanded(
                child: Text("Población"),
              ),
              Expanded(
                child: Text("${pais.poblacion}"),
              ),
            ],
          ),
          Row(
            children: [
              const Expanded(
                child: Text("Latitud"),
              ),
              Expanded(
                child: Text("${pais.latitud}"),
              ),
            ],
          ),
          Row(
            children: [
              const Expanded(
                child: Text("Longitud"),
              ),
              Expanded(
                child: Text("${pais.longitud}"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}