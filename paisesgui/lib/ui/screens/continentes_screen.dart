import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:flutter/material.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/ui/screens/paises_screen.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class ContinentesScreen extends StatelessWidget {
  const ContinentesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);
    
    return Scaffold(
      body: providerPaises.errorContinentes != null
          ? Center(child: Text(providerPaises.errorContinentes!))
          : providerPaises.listaContinentes == null
              ? const MyCircularProgressIndicator()
              : providerPaises.listaContinentes!.isEmpty
                  ? const Center(child: Text("No hay datos disponibles"))
                  : Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _creaListaContinentes(providerPaises.listaContinentes!),
              ),
            ),
          ),
    );
  }
}

List<Widget> _creaListaContinentes(List<Continente> listaContinentes) {
  List<Widget> listaWidgets = [];

  for (Continente continente in listaContinentes) {
    listaWidgets.add(
      ContinenteRoundButton(
        nombre: continente.nombre,
        imagen: continente.imagen ?? "",
      ),
    );

    listaWidgets.add(
      const SizedBox(height: 20),
    );
  }

  return listaWidgets;
}

class ContinenteRoundButton extends StatelessWidget {
  const ContinenteRoundButton({
    required this.imagen,
    required this.nombre,
    super.key,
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
                PaisesScreen(nombreContinente: nombre),
          ),
        );
      },
      child: CircleAvatar(
        radius: 110,
        backgroundImage: NetworkImage(imagen),
        child: Container(
          color: Colors.white,
          child: Text(nombre, style: Theme.of(context).textTheme.displayMedium),
        ),
      ),
    );
  }
}
