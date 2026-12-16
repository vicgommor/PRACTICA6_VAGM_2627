import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_nav.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class PaisesScreen extends StatelessWidget {
  const PaisesScreen({
    super.key,
    required this.nombreContinente,
  });

  final String nombreContinente;

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);

    providerPaises.continenteActual = nombreContinente;

    return Scaffold(
      appBar: AppBar(
        title: Text(nombreContinente),
      ),
      body: Center(
        child: providerPaises.errorPaises != null
            ? Text(providerPaises.errorPaises!)
            : _creaListaPaises(providerPaises.listaPaises),
      ),
    );
  }

  Widget _creaListaPaises(List<Pais>? paises) {
    if (paises == null) {
      return const MyCircularProgressIndicator();
    }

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
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                InfoPaisNav(nombrePais: nombre),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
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
              child: Text(
                nombre,
                style: Theme.of(context)
                    .textTheme
                    .displaySmall!
                    .copyWith(
                      backgroundColor: Colors.transparent,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}