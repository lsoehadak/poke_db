import '../../domain/entities/evolution_pair.dart';
import '../../domain/entities/evolution_stage.dart';
import '../../domain/entities/pokemon_detail.dart';

class PokemonDetailDto {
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
  final List<EvolutionPair> evolutionChain; // Tambahkan ini

  PokemonDetailDto({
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
    required this.evolutionChain, // Tambahkan ini
  });

  // Helper untuk mengambil ID dari URL PokeAPI
  static int _extractIdFromUrl(String url) {
    // Contoh URL: https://pokeapi.co/api/v2/pokemon-species/1/
    final parts = url.split('/');
    return int.parse(parts[parts.length - 2]);
  }

  // Logic parsing evolution yang rekursif
  static List<EvolutionPair> _parseEvolution(Map<String, dynamic> chain) {
    List<EvolutionPair> pairs = [];

    void extract(Map<String, dynamic> node) {
      if (node['evolves_to'] != null && node['evolves_to'].isNotEmpty) {
        for (var next in node['evolves_to']) {
          // Buat objek Pokémon asal (from)
          final from = EvolutionStage(
            id: _extractIdFromUrl(node['species']['url']),
            name: node['species']['name'],
          );

          // Buat objek Pokémon tujuan (to)
          final to = EvolutionStage(
            id: _extractIdFromUrl(next['species']['url']),
            name: next['species']['name'],
          );

          String? levelInfo;
          if (next['evolution_details'] != null && next['evolution_details'].isNotEmpty) {
            final details = next['evolution_details'][0];

            if (details['min_level'] != null) {
              levelInfo = "Lvl ${details['min_level']}";
            } else if (details['item'] != null) {
              // Pakai helper buat 'thunder-stone' -> 'Thunder Stone'
              levelInfo = _formatTrigger(details['item']['name']);
            } else if (details['min_happiness'] != null) {
              String time = details['time_of_day'] ?? "";
              levelInfo = "High Happiness ${time.isNotEmpty ? 'at ${_formatTrigger(time)}' : ''}";
            } else if (details['trigger'] != null) {
              // Pakai helper buat 'level-up' -> 'Level Up' atau 'trade' -> 'Trade'
              levelInfo = _formatTrigger(details['trigger']['name']);
            }
          }

          pairs.add(EvolutionPair(from: from, to: to, minLevel: levelInfo));

          // Panggil lagi untuk anak selanjutnya (Recursive)
          extract(next);
        }
      }
    }

    extract(chain);
    return pairs;
  }

  static String _formatTrigger(String text) {
    if (text.isEmpty) return "";

    // 1. Ganti tanda hubung dengan spasi: 'level-up' -> 'level up'
    String formatted = text.replaceAll('-', ' ');

    // 2. Bikin jadi Title Case: 'level up' -> 'Level Up'
    return formatted.split(' ').map((word) {
      if (word.isEmpty) return "";
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  factory PokemonDetailDto.fromJoinedJson(
    Map<String, dynamic> pokemonJson,
    Map<String, dynamic> speciesJson,
    Map<String, dynamic> evolutionJson, // Tambahkan parameter ketiga
  ) {
    // 1. Parsing Stats
    final Map<String, int> statMap = {
      for (var s in pokemonJson['stats'])
        s['stat']['name']: s['base_stat'] as int,
    };

    // 2. Parsing Types
    final List<String> typeList = (pokemonJson['types'] as List)
        .map((t) => t['type']['name'].toString())
        .toList();

    // 3. Parsing Deskripsi
    final description = (speciesJson['flavor_text_entries'] as List)
        .firstWhere(
          (e) => e['language']['name'] == 'en',
          orElse: () => {'flavor_text': ''},
        )['flavor_text']
        .toString()
        .replaceAll('\n', ' ')
        .replaceAll('\f', ' ');

    // 4. Parsing Category
    final category = (speciesJson['genera'] as List).firstWhere(
      (e) => e['language']['name'] == 'en',
      orElse: () => {'genus': ''},
    )['genus'];

    // 5. Parsing Evolution Chain
    final evolutionChain = _parseEvolution(evolutionJson['chain']);

    final List<String> abilities = (pokemonJson['abilities'] as List)
        .map((a) => a['ability']['name'].toString())
        .toList();

    final List<String> eggGroups = (speciesJson['egg_groups'] as List)
        .map((e) => e['name'].toString())
        .toList();

    final int genderRate = speciesJson['gender_rate'];

    return PokemonDetailDto(
      id: pokemonJson['id'],
      name: pokemonJson['name'],
      height: pokemonJson['height'],
      weight: pokemonJson['weight'],
      types: typeList,
      stats: statMap,
      abilities: abilities,
      eggGroups: eggGroups,
      genderRate: genderRate,
      description: description,
      category: category,
      evolutionChain: evolutionChain,
    );
  }

  // Mapping ke Entity untuk digunakan di UI
  PokemonDetail toEntity() {
    return PokemonDetail(
      id: id,
      name: name,
      height: height,
      weight: weight,
      types: types,
      stats: stats,
      abilities: abilities,
      eggGroups: eggGroups,
      genderRate: genderRate,
      description: description,
      category: category,
      evolutionChain: evolutionChain, // Jangan lupa ini di Entity juga
    );
  }
}
