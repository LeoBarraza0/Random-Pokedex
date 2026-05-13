import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokemonRepository {
  final http.Client client;

  PokemonRepository({http.Client? client}) : client = client ?? http.Client();

  /// Obtiene un Pokémon basado en su ID.
  Future<Pokemon> getPokemon(int id) async {
    final url = Uri.parse('https://pokeapi.co/api/v2/pokemon/$id');

    try {
      final response = await client.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return Pokemon.fromJson(json);
      } else {
        throw Exception('Error al obtener el Pokémon. Código: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Fallo la conexión: $e');
    }
  }
}
