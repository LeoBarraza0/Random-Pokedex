import 'package:equatable/equatable.dart';

abstract class PokemonEvent extends Equatable {
  const PokemonEvent();

  @override
  List<Object> get props => [];
}

/// Evento que se dispara al presionar el botón "Buscar Pokémon Aleatorio"
class GetRandomPokemon extends PokemonEvent {}
