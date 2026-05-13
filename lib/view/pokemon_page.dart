import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/pokemon_bloc.dart';
import '../bloc/pokemon_event.dart';
import '../bloc/pokemon_state.dart';

class PokemonPage extends StatelessWidget {
  const PokemonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Random Pokedex',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.red[600],
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // BLoC Builder: Reconstruye solo esta parte cuando el estado cambia
              BlocBuilder<PokemonBloc, PokemonState>(
                builder: (context, state) {
                  if (state is PokemonInitial) {
                    return _buildMessage(
                      '¡Presiona el botón para descubrir un Pokémon aleatorio!',
                      Icons.catching_pokemon,
                      Colors.grey[600]!,
                    );
                  } else if (state is PokemonLoading) {
                    return const Column(
                      children: [
                        CircularProgressIndicator(color: Colors.red),
                        SizedBox(height: 20),
                        Text('Buscando en la hierba alta...',
                            style: TextStyle(fontSize: 18)),
                      ],
                    );
                  } else if (state is PokemonLoaded) {
                    return _buildPokemonCard(state.pokemon);
                  } else if (state is PokemonError) {
                    return _buildMessage(
                        state.message, Icons.error_outline, Colors.red);
                  }
                  return const SizedBox.shrink();
                },
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  // Agregamos el evento al BLoC
                  context.read<PokemonBloc>().add(GetRandomPokemon());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[600],
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  elevation: 5,
                ),
                icon: const Icon(Icons.search, size: 28),
                label: const Text('Descubrir Pokémon',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para mostrar mensajes iniciales o de error
  Widget _buildMessage(String text, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, size: 80, color: color),
        const SizedBox(height: 16),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 20, color: color, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // Widget auxiliar para mostrar la tarjeta del Pokémon
  Widget _buildPokemonCard(pokemon) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.white, Colors.blue[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            if (pokemon.imageUrl.isNotEmpty)
              Image.network(
                pokemon.imageUrl,
                height: 150,
                fit: BoxFit.contain,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const SizedBox(
                    height: 150,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
              )
            else
              const Icon(Icons.image_not_supported,
                  size: 100, color: Colors.grey),
            const SizedBox(height: 20),
            Text(
              pokemon.name.toUpperCase(),
              style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 2),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: pokemon.types.map<Widget>((type) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red[100],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.red[300]!),
                  ),
                  child: Text(
                    type.toString().toUpperCase(),
                    style: TextStyle(
                        color: Colors.red[900], fontWeight: FontWeight.bold),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatColumn(
                    'Altura', '${(pokemon.height / 10).toString()} m'),
                _buildStatColumn(
                    'Peso', '${(pokemon.weight / 10).toString()} kg'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.grey, fontWeight: FontWeight.bold)),
        Text(value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
