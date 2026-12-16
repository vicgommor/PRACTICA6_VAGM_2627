import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';

class InfoPaisNav extends StatefulWidget {
  const InfoPaisNav({
    super.key,
    required this.nombrePais,
  });

  final String nombrePais;

  @override
  State<InfoPaisNav> createState() => _InfoPaisNavState();
}

class _InfoPaisNavState extends State<InfoPaisNav> {
  int indexActual = 0;

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);

    providerPaises.nombrePaisActual = widget.nombrePais;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nombrePais),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: indexActual,
        onDestinationSelected: (int index) {
          setState(() {
            indexActual = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.info),
            label: 'General',
          ),
          NavigationDestination(
            icon: Icon(Icons.public),
            label: 'Detalle',
          ),
        ],
      ),
      body: <Widget>[
        const InfoPaisGeneral(),
        const InfoPaisDetalle(),
      ][indexActual],
    );
  }
}