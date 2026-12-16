import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/ui/screens/paises_screen.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class ContinentesScreen extends StatelessWidget {
  const ContinentesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: providerPaises.errorContinentes != null
                ? [Text(providerPaises.errorContinentes!)]
                : _creaListaContinentes(
                    providerPaises.listaContinentes,
                  ),
          ),
        ),
      ),
    );
  }
}

List<Widget> _creaListaContinentes(
    List<Continente>? listaContinentes) {
  if (listaContinentes == null) {
    return [const MyCircularProgressIndicator()];
  }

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
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                PaisesScreen(nombreContinente: nombre),
          ),
        );
      },
      child: CircleAvatar(
        radius: 110,
        backgroundImage: NetworkImage(imagen),
        child: Text(
          nombre,
          style: Theme.of(context)
              .textTheme
              .displayMedium!
              .copyWith(backgroundColor: Colors.transparent),
        ),
      ),
    );
  }
}