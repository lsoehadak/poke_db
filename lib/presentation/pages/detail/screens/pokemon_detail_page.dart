import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poke_db/core/utils/string_utils.dart';
import 'package:poke_db/domain/entities/pokemon.dart';
import 'package:poke_db/presentation/pages/detail/widgets/pokemon_about_tab.dart';
import 'package:poke_db/presentation/pages/detail/widgets/pokemon_evolution_tab.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/utils/pokemon_color_utils.dart';
import '../../../../domain/entities/pokemon_detail.dart';
import '../../../providers/pokemon_detail_provider.dart';
import '../widgets/pokemon_base_stats_tab.dart';

class PokemonDetailPage extends ConsumerWidget {
  final int pokemonId;
  final Pokemon? initialData;

  const PokemonDetailPage({
    super.key,
    required this.pokemonId,
    this.initialData,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pokemonDetail = ref.watch(pokemonDetailProvider(pokemonId));

    final String? name = initialData?.name ?? pokemonDetail.asData?.value.name;
    final String? imageUrl =
        initialData?.imageUrl ?? pokemonDetail.asData?.value.imageUrl;

    final bgColor = pokemonDetail.maybeWhen(
      data: (detail) => Color.lerp(
        PokemonColorUtils.getTypeColor(detail.types.first),
        Colors.white,
        0.35,
      ),
      orElse: () => Colors.grey[200]!,
    );

    return DefaultTabController(
      length: 3,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        color: bgColor,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            iconTheme: const IconThemeData(color: Colors.white),
            actionsIconTheme: const IconThemeData(color: Colors.white),
            title: Column(
              children: [
                Text(
                  (name ?? "...").toTitleCase(),
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  '#${pokemonId.toString().padLeft(3, '0')}',
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            centerTitle: true,
            backgroundColor: Colors.transparent,
            actions: [
              IconButton(
                onPressed: () {
                  if(name == null) return;
                  final pokemonName = name.toTitleCase();
                  final shareUrl = 'https://pokedb.app/pokemon/$pokemonId';
                  final shareUri = Uri.parse(shareUrl);
                  SharePlus.instance.share(
                    ShareParams(
                      text:
                          'Check this pokemon on PokeDB: $pokemonName\n${shareUri.toString()}',
                      subject: pokemonName,
                    ),
                  );
                },
                icon: const Icon(Icons.share),
              ),
            ],
          ),
          body: Column(
            children: [
              const SizedBox(height: 16),
              SizedBox(
                height: 200,
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/icons/il_pokeball_bg.png',
                      color: Colors.white.withValues(alpha: 0.8),
                      colorBlendMode: BlendMode.srcIn,
                    ),
                    if (imageUrl != null)
                      Hero(
                        tag: 'pokemon-image-$pokemonId',
                        child: Image.network(imageUrl),
                      )
                    else
                      const CircularProgressIndicator(color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildPokemonDetail(pokemonDetail),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingView() {
    return Padding(
      padding: const .symmetric(horizontal: 16.0, vertical: 32),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          FractionallySizedBox(
            widthFactor: 0.3,
            child: Container(
              height: 24,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 24),
          FractionallySizedBox(
            widthFactor: 0.3,
            child: Container(
              height: 24,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPokemonDetail(AsyncValue<PokemonDetail> pokemonDetail) {
    return Expanded(
      child: Container(
        padding: const .only(top: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: .circular(24),
            topRight: .circular(24),
          ),
        ),
        child: Column(
          children: [
            TabBar(
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              dividerColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              isScrollable: true,
              tabAlignment: .start,
              tabs: const [
                Tab(text: 'About'),
                Tab(text: 'Base Stats'),
                Tab(text: 'Evolution'),
              ],
            ),
            Expanded(
              child: pokemonDetail.when(
                data: (data) {
                  return TabBarView(
                    children: [
                      Center(child: PokemonAboutTab(pokemonDetail: data)),
                      Center(child: PokemonBaseStatsTab(pokemonDetail: data)),
                      Center(child: PokemonEvolutionTab(pokemonDetail: data)),
                    ],
                  );
                },
                loading: () => _buildLoadingView(),
                error: (error, stackTrace) =>
                    Center(child: Text('Error: $error')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
