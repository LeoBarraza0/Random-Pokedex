import 'package:equatable/equatable.dart';
import '../models/pokemon.dart';

abstract class PokemonState extends Equatable {
  const PokemonState();
  
  @override
  List<Object> get props => [];
}

/// Estado inicial: Antes de que el usuario interactúe.
class PokemonInitial extends PokemonState {}

/// Estado de carga: Mientras esperamos la respuesta de la API.
class PokemonLoading extends PokemonState {}

/// Estado de éxito: Cuando obtuvimos la información del Pokémon correctamente.
class PokemonLoaded extends PokemonState {
  final Pokemon pokemon;

  const PokemonLoaded(this.pokemon);

  // Prop importante para que Equatable sepa comparar estados y redibujar si hay cambios
  @override
  List<Object> get props => [pokemon];
}

/// Estado de error: Si hubo un problema con la red o la API.
class PokemonError extends PokemonState {
  final String message;

  const PokemonError(this.message);

  @override
  List<Object> get props => [message];
}
