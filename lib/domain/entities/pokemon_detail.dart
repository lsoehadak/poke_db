import 'package:poke_db/domain/entities/evolution_pair.dart';

class PokemonDetail {
  final int id;
  final String name;
  final int height;
  final int weight;
  final List<String> types;
  final List<String> abilities;
  final List<String> eggGroups;
  final int genderRate;
  final Map<String, int> stats;
  final String description;
  final String category;
  final List<EvolutionPair> evolutionChain;

  PokemonDetail({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.types,
    required this.abilities,
    required this.eggGroups,
    required this.genderRate,
    required this.stats,
    required this.description,
    required this.category,
    required this.evolutionChain,
  });

  String get imageUrl =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';
}
