import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poke_db/presentation/pages/detail/screens/pokemon_detail_page.dart';
import 'package:poke_db/presentation/pages/home/screens/home_page.dart';

import '../../domain/entities/pokemon.dart';

// Kita bungkus di dalam Provider agar bisa diakses di main.dart
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true, // Untuk melihat log navigasi di konsol
    routes: [
      // Route Utama (Home)
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
        routes: [
          // Sub-route untuk Detail Pokemon
          // Path 'pokemon/:id' akan menangkap https://pokedb.app/pokemon/25
          GoRoute(
            path: 'pokemon/:id',
            builder: (context, state) {
              // Ambil parameter :id dari URL
              final idStr = state.pathParameters['id'];
              final id = int.tryParse(idStr ?? '1') ?? 1;

              // Ambil Objek Pokemon dari extra (Opsional)
              final pokemonExtra = state.extra as Pokemon?;

              return PokemonDetailPage(
                pokemonId: id,
                initialData: pokemonExtra,
              );
            },
          ),
        ],
      ),
    ],
    // Handle error jika route tidak ditemukan
    errorBuilder: (context, state) => const Scaffold(
      body: Center(child: Text('Page not found')),
    ),
  );
});