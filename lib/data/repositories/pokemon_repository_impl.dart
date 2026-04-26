import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_db/core/utils/api_client.dart';
import 'package:poke_db/data/models/pokemon_dto.dart';
import 'package:poke_db/domain/entities/pokemon.dart';
import 'package:poke_db/domain/repositories/i_pokemon_repository.dart';

import '../../domain/entities/pokemon_detail.dart';
import '../models/pokemon_detail_dto.dart';

final pokemonRepoProvider = Provider<IPokemonRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return PokemonRepositoryImpl(dio);
});

class PokemonRepositoryImpl extends IPokemonRepository {
  final Dio _dio;

  PokemonRepositoryImpl(this._dio);

  @override
  Future<List<Pokemon>> getListPokemon({int limit = 50, int offset = 0}) async {
    try {
      final response = await _dio.get(
        'pokemon',
        queryParameters: {'limit': limit, 'offset': offset},
      );

      final result = response.data['results'] as List;
      final pokemonList = result.map((e) => PokemonDto.fromJson(e)).toList();
      return pokemonList.map((e) => e.toEntity()).toList();
    } on DioException catch (e) {
      throw Exception('Masalah koneksi: ${e.message}');
    } catch (e) {
      throw Exception('Gagal memproses data Pokemon');
    }
  }

  @override
  Future<List<Pokemon>> getAllPokemonNames() async {
    try {
      final response = await _dio.get(
        'pokemon',
        queryParameters: {'limit': 2000, 'offset': 0},
      );

      final result = response.data['results'] as List;
      final pokemonList = result.map((e) => PokemonDto.fromJson(e)).toList();
      return pokemonList.map((e) => e.toEntity()).toList();
    } on DioException catch (e) {
      throw Exception('Masalah koneksi: ${e.message}');
    } catch (e) {
      throw Exception('Gagal memproses data Pokemon');
    }
  }

  @override
  Future<PokemonDetail> getPokemonDetail(int id) async {
    try {
      final pokemonResponse = await _dio.get('pokemon/$id');
      final pokemonJson = pokemonResponse.data;

      final String speciesUrl = pokemonJson['species']['url'];
      final speciesResponse = await _dio.get(speciesUrl);
      final speciesJson = speciesResponse.data;

      final String evolutionUrl = speciesJson['evolution_chain']['url'];
      final evolutionResponse = await _dio.get(evolutionUrl);
      final evolutionJson = evolutionResponse.data;

      return PokemonDetailDto.fromJoinedJson(
        pokemonJson,
        speciesJson,
        evolutionJson,
      ).toEntity();
    } on DioException catch (e) {
      throw Exception('Masalah koneksi: ${e.message}');
    } catch (e) {
      throw Exception('Gagal memproses data Pokemon');
    }
  }
}
