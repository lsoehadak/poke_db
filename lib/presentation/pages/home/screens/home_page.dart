import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_db/domain/entities/pokemon.dart';
import 'package:poke_db/presentation/pages/home/widgets/item_pokemon_card.dart';
import 'package:poke_db/presentation/providers/pokemon_notifier.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.text = ref.read(searchQueryProvider);
  }

  void _onScroll() {
    final query = ref.read(searchQueryProvider);

    if (query.isNotEmpty) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 150) {
      ref.read(pokemonProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pokemonState = ref.watch(pokemonProvider);
    final query = ref.watch(searchQueryProvider);
    final masterListState = ref.watch(pokemonMasterListProvider);

    ref.listen<AsyncValue<List<Pokemon>>>(pokemonProvider, (previous, next) {
      // Cek jika state berubah menjadi Error DAN kita sudah punya data lama
      if (next is AsyncError && next.hasValue) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal memuat lebih banyak: ${next.error}'),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            _buildAppBar(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => ref.refresh(pokemonProvider.future),
                child: pokemonState.when(
                  data: (pokemon) => query.isEmpty
                      ? _buildListOfPokemon(pokemon)
                      : _buildSearchListOfPokemon(query, masterListState),
                  error: (err, stack) {
                    if (pokemonState.hasValue) {
                      return _buildListOfPokemon(pokemonState.value!);
                    }
                    return _buildErrorView(err, stack);
                  },
                  loading: () {
                    if (pokemonState.hasValue) {
                      return _buildListOfPokemon(pokemonState.value!);
                    }
                    return _buildLoadingView();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListOfPokemon(List<Pokemon> data, {bool isSearchMode = false}) {
    return GridView.builder(
      key: PageStorageKey(isSearchMode ? 'search_view' : 'home_view'),
      padding: const EdgeInsets.all(16),
      controller: _scrollController,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: isSearchMode ? data.length : data.length + 1,
      itemBuilder: (context, index) {
        if (index == data.length && !isSearchMode) {
          return const Center(child: CircularProgressIndicator());
        }

        if (index < data.length) {
          final pokemon = data[index];
          return ItemPokemonCard(
            pokemon: pokemon,
            onTap: () {
              context.go('/pokemon/${pokemon.id}', extra: pokemon);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildSearchListOfPokemon(
    String query,
    AsyncValue<List<Pokemon>> masterList,
  ) {
    return masterList.when(
      data: (masterPokemon) {
        final filteredPokemon = masterPokemon.where((pokemon) {
          final pokemonName = pokemon.name.toLowerCase();
          final queryLower = query.toLowerCase();
          return pokemonName.contains(queryLower);
        }).toList();
        return _buildListOfPokemon(filteredPokemon, isSearchMode: true);
      },
      error: (error, stackTrace) => _buildErrorView(error, stackTrace),
      loading: () => _buildLoadingView(),
    );
  }

  Widget _buildErrorView(Object error, StackTrace stackTrace) {
    return Center(child: Text('Terjadi kesalahan: $error'));
  }

  Widget _buildLoadingView() {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildAppBar() {
    return Container(
      padding: const .all(16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'PokeDB',
            style: Theme.of(
              context,
            ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Welcome to PokeDB, a collection of Pokemon! Search for Pokemon by name.',
            style: TextStyle(height: 1.6),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            onChanged: (value) =>
                ref.read(searchQueryProvider.notifier).update(value),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.black.withAlpha(12),
              isDense: true,
              hintText: 'Search Pokemon',
              hintStyle: TextStyle(color: Colors.grey[600]),
              prefixIcon: const Icon(Icons.search),
              suffixIcon: ref.read(searchQueryProvider).isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        ref.read(searchQueryProvider.notifier).update('');
                        _searchController.clear();
                      },
                      icon: const Icon(Icons.clear),
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
