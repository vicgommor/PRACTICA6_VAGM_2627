import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:flutter/material.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class InfoPaisGeneral extends StatelessWidget {
  const InfoPaisGeneral({super.key, required this.nombrePais});

  final String nombrePais;

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);
    providerPaises.nombrePaisActual = nombrePais;
    return Scaffold(
      appBar: AppBar(title: const Text("Informacion General")),
      body: providerPaises.errorPais != null
          ? Center(child: Text(providerPaises.errorPais!))
          : providerPaises.paisActual == null
              ? const MyCircularProgressIndicator()
              : SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image(
                  image: NetworkImage(providerPaises.paisActual!.imagen ?? ""),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    providerPaises.paisActual!.nombre,
                    style: const TextStyle(fontSize: 30),
                    textAlign: TextAlign.left,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  child: Text(
                    "Capital: ${providerPaises.paisActual!.capital ?? ""}",
                    style: const TextStyle(fontSize: 15),
                    textAlign: TextAlign.left,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    providerPaises.paisActual!.descripcion ?? "",
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => InfoPaisDetalle(
                            nombrePais: providerPaises.paisActual!.nombre,
                          ),
                        ),
                      );
                    },
                    child: const Text("Población y tiempo"),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
