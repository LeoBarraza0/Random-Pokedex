import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/pokemon_repository.dart';
import 'pokemon_event.dart';
import 'pokemon_state.dart';

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  final PokemonRepository repository;

  // El BLoC inicializa con el estado "PokemonInitial"
  PokemonBloc({required this.repository}) : super(PokemonInitial()) {
    // Definimos qué hacer cuando llega un evento "GetRandomPokemon"
    on<GetRandomPokemon>((event, emit) async {
      // 1. Emitir estado de CARGA
      emit(PokemonLoading());

      try {
        // 2. Ejecutar la lógica (Generar ID aleatorio entre 1 y 898 y llamar al repo)
        final randomId = Random().nextInt(898) + 1;
        final pokemon = await repository.getPokemon(randomId);

        // 3. Emitir estado de ÉXITO
        emit(PokemonLoaded(pokemon));
      } catch (e) {
        // 4. Emitir estado de ERROR si algo falla
        emit(const PokemonError(
            'No se pudo atrapar al Pokémon. Verifica tu conexión.'));
      }
    });
  }
}
