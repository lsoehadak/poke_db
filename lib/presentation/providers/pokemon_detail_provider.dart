import 'package:poke_db/data/repositories/pokemon_repository_impl.dart';
import 'package:poke_db/domain/entities/pokemon_detail.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pokemon_detail_provider.g.dart';

@riverpod
Future<PokemonDetail> pokemonDetail(Ref ref, int id) {
  final repo = ref.watch(pokemonRepoProvider);
  return repo.getPokemonDetail(id);
}
