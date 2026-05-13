import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/pokemon_bloc.dart';
import 'repositories/pokemon_repository.dart';
import 'view/pokemon_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider inyecta el PokemonBloc en el árbol de widgets para que cualquier widget hijo pueda acceder a él.
    return MaterialApp(
      title: 'Pokedex Bloc Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Roboto', // Puedes cambiarlo por Google Fonts si lo deseas
      ),
      // Aquí es donde inyectamos la lógica a la vista
      home: BlocProvider(
        create: (context) => PokemonBloc(repository: PokemonRepository()),
        child: const PokemonPage(),
      ),
    );
  }
}
