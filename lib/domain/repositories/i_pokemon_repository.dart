import 'package:poke_db/domain/entities/pokemon.dart';

import '../entities/pokemon_detail.dart';

abstract class IPokemonRepository {
  Future<List<Pokemon>> getListPokemon({int limit = 20, int offset = 0});

  Future<List<Pokemon>> getAllPokemonNames();

  Future<PokemonDetail> getPokemonDetail(int id);
}
