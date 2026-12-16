import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paisesgui/providers/paises_provider.dart';
import 'package:paisesgui/providers/weather_provider.dart';
import 'package:paisesgui/ui/screens/continentes_screen.dart';
import 'package:paisesgui/themes/tema_paises.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => PaisesProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => WeatherProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Material App',
        theme: temaPaises,
        home: const ContinentesScreen(),
      ),
    );
  }
}