import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/entities/pokemon.dart';

part 'pokemon_notifier.g.dart';

@riverpod
class PokemonNotifier extends _$PokemonNotifier {
  int _offset = 0;
  final int _limit = 20;
  bool _isFetchingMore = false;

  @override
  FutureOr<List<Pokemon>> build() async {
    _offset = 0;
    return _fetchData();
  }

  Future<List<Pokemon>> _fetchData() async {
    final repo = ref.read(pokemonRepoProvider);
    return repo.getListPokemon(limit: _limit, offset: _offset);
  }

  Future<void> loadMore() async {
    debugPrint('loadMore...');
    debugPrint('isFetchingMore: $_isFetchingMore');
    debugPrint('offset: $_offset');

    final previousState = state.value ?? [];

    if (_isFetchingMore) return;

    _isFetchingMore = true;

    state = const AsyncLoading<List<Pokemon>>().copyWithPrevious(
      AsyncData(previousState),
    );

    state = await AsyncValue.guard<List<Pokemon>>(() async {
      _offset += _limit;

      try {
        final newPokemon = await _fetchData();
        return [...previousState, ...newPokemon];
      } catch (e) {
        _offset -= _limit;
        rethrow;
      }
    });

    _isFetchingMore = false;
  }
}

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void update(String query) => state = query;
}

@Riverpod(keepAlive: true)
Future<List<Pokemon>> pokemonMasterList(Ref ref) async {
  final repo = ref.watch(pokemonRepoProvider);
  return repo.getAllPokemonNames();
}
