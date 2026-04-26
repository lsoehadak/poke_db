import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:poke_db/core/utils/string_utils.dart';
import 'package:poke_db/domain/entities/evolution_pair.dart';

import '../../../../domain/entities/pokemon_detail.dart';

class PokemonEvolutionTab extends StatelessWidget {
  final PokemonDetail pokemonDetail;

  const PokemonEvolutionTab({super.key, required this.pokemonDetail});

  @override
  Widget build(BuildContext context) {
    return pokemonDetail.evolutionChain.isNotEmpty
        ? _buildEvolutionList()
        : _buildEmptyState();
  }

  Widget _buildEvolutionList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        return _buildEvolutionRow(pokemonDetail.evolutionChain[index]);
      },
      separatorBuilder: (context, index) {
        return const SizedBox(height: 16);
      },
      itemCount: pokemonDetail.evolutionChain.length,
    );
  }

  Widget _buildEvolutionRow(EvolutionPair evolutionChain) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Column(
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Image.network(evolutionChain.from.imageUrl),
                ),
                const SizedBox(height: 12),
                Text(
                  evolutionChain.from.name.toTitleCase(),
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                const Icon(Icons.arrow_forward, size: 24),
                const SizedBox(height: 8),
                Text(
                  evolutionChain.minLevel ?? '',
                  textAlign: .center,
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 4,
            child: Column(
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Image.network(evolutionChain.to.imageUrl),
                ),
                const SizedBox(height: 12),
                Text(
                  evolutionChain.to.name.toTitleCase(),
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Padding(
        padding: .all(32),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.egg, size: 48),
            SizedBox(height: 16),
            Text('No Evolution Chain Found', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
            SizedBox(height: 4),
            Text('This pokemon has no evolution chain data available.', textAlign: .center,),
          ],
        ),
      ),
    );
  }
}
