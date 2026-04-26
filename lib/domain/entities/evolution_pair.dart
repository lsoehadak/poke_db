import 'evolution_stage.dart';

class EvolutionPair {
  final EvolutionStage from;
  final EvolutionStage to;
  final String? minLevel; // Opsional: buat pemanis di atas panah

  EvolutionPair({required this.from, required this.to, this.minLevel});
}