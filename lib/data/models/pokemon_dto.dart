import '../../domain/entities/pokemon.dart';

class PokemonDto {
  final String name;
  final String url;

  PokemonDto({required this.name, required this.url});

  factory PokemonDto.fromJson(Map<String, dynamic> json) {
    return PokemonDto(name: json['name'], url: json['url']);
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'url': url};
  }

  Pokemon toEntity() {
    // Extract ID from URL: https://pokeapi.co/api/v2/pokemon/{id}/
    final segments = url.split('/');
    final id = segments.where((s) => s.isNotEmpty).last;

    return Pokemon(
      id: int.parse(id),
      name: name,
      imageUrl:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png',
    );
  }
}
