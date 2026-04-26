import 'package:flutter/material.dart';
import 'package:poke_db/core/utils/string_utils.dart';

import '../../../../core/utils/pokemon_color_utils.dart';
import '../../../../domain/entities/pokemon_detail.dart';

class PokemonAboutTab extends StatelessWidget {
  final PokemonDetail pokemonDetail;

  const PokemonAboutTab({super.key, required this.pokemonDetail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const .all(16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            const SizedBox(height: 8),
            _buildTypeChips(),
            const SizedBox(height: 16),
            Text(
              pokemonDetail.description,
              style: const TextStyle(height: 1.6),
            ),
            const SizedBox(height: 16),
            _buildMeasurementCard(pokemonDetail),
            const SizedBox(height: 24),
            _buildBreedingSection(pokemonDetail),
            const SizedBox(height: 24),
            _buildAbilitiesSection(pokemonDetail),
          ],
        ),
      ),
    );
  }

  Widget _buildMeasurementCard(PokemonDetail pokemonDetail) {
    return Container(
      padding: const .symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 12,
            spreadRadius: 4,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildMeasurement(
              'Height',
              '${pokemonDetail.height / 10} m',
            ),
          ),
          Expanded(
            child: _buildMeasurement(
              'Weight',
              '${pokemonDetail.weight / 10} kg',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeasurement(String label, String measurement) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          measurement,
          style: const TextStyle(fontSize: 16, fontWeight: .w700),
        ),
      ],
    );
  }

  Widget _buildBreedingSection(PokemonDetail pokemonDetail) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        const Text(
          'Breeding',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const SizedBox(height: 12),
        _buildGenderRow(pokemonDetail.genderRate),
        const SizedBox(height: 12),
        _buildDetailRow('Category', pokemonDetail.category),
        const SizedBox(height: 12),
        _buildDetailRow(
          'Egg Groups',
          pokemonDetail.eggGroups.join(', ').toTitleCase(),
        ),
      ],
    );
  }

  Widget _buildGenderRow(int genderRate) {
    return Row(
      children: [
        const Expanded(
          flex: 2,
          child: Text('Gender', style: TextStyle(color: Colors.grey)),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 5,
          child: genderRate == -1
              ? const Text('Genderless', style: TextStyle(fontWeight: .w700))
              : Row(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.male_rounded, color: Colors.blue, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          '${((8 - genderRate) / 8 * 100).toStringAsFixed(1)}%',
                          style: const TextStyle(fontWeight: .w700),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Row(
                      children: [
                        const Icon(Icons.female_rounded, color: Colors.red, size: 16),
                        const SizedBox(width: 2),
                        Text(
                          '${(genderRate / 8 * 100).toStringAsFixed(1)}%',
                          style: const TextStyle(fontWeight: .w700),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildAbilitiesSection(PokemonDetail pokemonDetail) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        const Text(
          'Abilities',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          'Abilities',
          pokemonDetail.abilities.join(', ').toTitleCase(),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: const TextStyle(color: Colors.grey)),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 5,
          child: Text(value, style: const TextStyle(fontWeight: .w700)),
        ),
      ],
    );
  }

  Widget _buildTypeChips() {
    return Wrap(
      spacing: 12,
      children: pokemonDetail.types.map((type) {
        return Container(
          padding: const .symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: PokemonColorUtils.getTypeColor(type),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            type.toTitleCase(),
            style: const TextStyle(color: Colors.white, fontWeight: .w700),
          ),
        );
      }).toList(),
    );
  }
}
