import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/pokemon_color_utils.dart';
import '../../../../domain/entities/pokemon_detail.dart';

class PokemonBaseStatsTab extends StatelessWidget {
  final PokemonDetail pokemonDetail;

  const PokemonBaseStatsTab({super.key, required this.pokemonDetail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const .all(16),
        itemBuilder: (context, index) {
          return _buildStatRow(
            _formatStatName(pokemonDetail.stats.keys.elementAt(index)),
            pokemonDetail.stats.values.elementAt(index),
          );
        },
        itemCount: pokemonDetail.stats.length,
      ),
    );
  }

  Widget _buildStatRow(String label, int value) {
    final statColor = PokemonColorUtils.getStatColor(value);
    double progress = value / 255;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // Label (HP, ATK, dll)
          Expanded(
            flex: 2,
            child: SizedBox(
              child: Text(
                label,
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 1,
            child: Text(
              value.toString(),
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 6,
            child: TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: progress),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              builder: (context, animValue, child) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: animValue,
                    minHeight: 10,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(statColor),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatStatName(String name) {
    switch (name) {
      case 'hp':
        return 'HP';
      case 'attack':
        return 'Attack';
      case 'defense':
        return 'Defense';
      case 'special-attack':
        return 'Sp. Atk';
      case 'special-defense':
        return 'Sp. Def';
      case 'speed':
        return 'Speed';
      default:
        return name;
    }
  }
}
