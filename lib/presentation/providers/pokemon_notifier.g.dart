// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PokemonNotifier)
final pokemonProvider = PokemonNotifierProvider._();

final class PokemonNotifierProvider
    extends $AsyncNotifierProvider<PokemonNotifier, List<Pokemon>> {
  PokemonNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonNotifierHash();

  @$internal
  @override
  PokemonNotifier create() => PokemonNotifier();
}

String _$pokemonNotifierHash() => r'4cd187cf66af200b021251327d102cc70f1f1115';

abstract class _$PokemonNotifier extends $AsyncNotifier<List<Pokemon>> {
  FutureOr<List<Pokemon>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Pokemon>>, List<Pokemon>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Pokemon>>, List<Pokemon>>,
              AsyncValue<List<Pokemon>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(SearchQuery)
final searchQueryProvider = SearchQueryProvider._();

final class SearchQueryProvider extends $NotifierProvider<SearchQuery, String> {
  SearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchQueryHash();

  @$internal
  @override
  SearchQuery create() => SearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$searchQueryHash() => r'286abcff51dc844febe02639bb2e883ccab22cfd';

abstract class _$SearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(pokemonMasterList)
final pokemonMasterListProvider = PokemonMasterListProvider._();

final class PokemonMasterListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Pokemon>>,
          List<Pokemon>,
          FutureOr<List<Pokemon>>
        >
    with $FutureModifier<List<Pokemon>>, $FutureProvider<List<Pokemon>> {
  PokemonMasterListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonMasterListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonMasterListHash();

  @$internal
  @override
  $FutureProviderElement<List<Pokemon>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Pokemon>> create(Ref ref) {
    return pokemonMasterList(ref);
  }
}

String _$pokemonMasterListHash() => r'aa9370c6c8287bbf9a48363bc75d08564a999cf3';
