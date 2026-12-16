import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class InfoPaisGeneral extends StatelessWidget {
  const InfoPaisGeneral({super.key});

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
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.ltr,
        children: [
          Image(
            image: NetworkImage(pais.imagen ?? ""),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: Text(
              pais.nombre,
              style: const TextStyle(
                fontSize: 30,
              ),
              textAlign: TextAlign.left,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Text(
              "Capital: ${pais.capital ?? ""}",
              style: const TextStyle(
                fontSize: 15,
              ),
              textAlign: TextAlign.left,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: Text(
              pais.descripcion ?? "",
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}