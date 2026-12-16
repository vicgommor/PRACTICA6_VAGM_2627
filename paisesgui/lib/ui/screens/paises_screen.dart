import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:flutter/material.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class PaisesScreen extends StatelessWidget {
  const PaisesScreen({super.key, required this.nombreContinente});

  final String nombreContinente;

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);
    providerPaises.continenteActual = nombreContinente;
    return Scaffold(
      appBar: AppBar(
        title: Text("Paises de ${nombreContinente}"),
      ),
      body: providerPaises.errorPaises != null
          ? Center(child: Text(providerPaises.errorPaises!))
          : providerPaises.listaPaises == null
              ? const MyCircularProgressIndicator()
              : providerPaises.listaPaises!.isEmpty
                  ? const Center(child: Text("No hay datos disponibles"))
                  : Center(
            child: _creaListaPaises(providerPaises.listaPaises!),
          ),
    );
  }

  Widget _creaListaPaises(List<Pais> paises) {
    return ListView.builder(
      itemCount: paises.length,
      itemBuilder: (BuildContext context, int index) {
        return PaisCard(
          imagen: paises[index].imagen ?? '',
          nombre: paises[index].nombre,
        );
      },
    );
  }
}

class PaisCard extends StatelessWidget {
  const PaisCard({
    super.key,
    required this.imagen,
    required this.nombre,
  });

  final String imagen;
  final String nombre;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push<void>(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                InfoPaisGeneral(nombrePais: nombre),
          ),
        );
      },
      child: Card(
        child: Stack(
          children: [
            Image(
              image: NetworkImage(imagen),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned(
              bottom: 30,
              left: 20,
              child: Container(
                color: Colors.white,
                child: Text(nombre, style: Theme.of(context).textTheme.displaySmall),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
