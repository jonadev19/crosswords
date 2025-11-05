// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$wordListHash() => r'25f083b601bff945ae0223cffbc1df2ab156ad55';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// A provider for the wordlist to use when generating the crossword.
///
/// Copied from [wordList].
@ProviderFor(wordList)
const wordListProvider = WordListFamily();

/// A provider for the wordlist to use when generating the crossword.
///
/// Copied from [wordList].
class WordListFamily extends Family<AsyncValue<BuiltSet<String>>> {
  /// A provider for the wordlist to use when generating the crossword.
  ///
  /// Copied from [wordList].
  const WordListFamily();

  /// A provider for the wordlist to use when generating the crossword.
  ///
  /// Copied from [wordList].
  WordListProvider call(int categoryId) {
    return WordListProvider(categoryId);
  }

  @override
  WordListProvider getProviderOverride(covariant WordListProvider provider) {
    return call(provider.categoryId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'wordListProvider';
}

/// A provider for the wordlist to use when generating the crossword.
///
/// Copied from [wordList].
class WordListProvider extends AutoDisposeFutureProvider<BuiltSet<String>> {
  /// A provider for the wordlist to use when generating the crossword.
  ///
  /// Copied from [wordList].
  WordListProvider(int categoryId)
    : this._internal(
        (ref) => wordList(ref as WordListRef, categoryId),
        from: wordListProvider,
        name: r'wordListProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$wordListHash,
        dependencies: WordListFamily._dependencies,
        allTransitiveDependencies: WordListFamily._allTransitiveDependencies,
        categoryId: categoryId,
      );

  WordListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
  }) : super.internal();

  final int categoryId;

  @override
  Override overrideWith(
    FutureOr<BuiltSet<String>> Function(WordListRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: WordListProvider._internal(
        (ref) => create(ref as WordListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<BuiltSet<String>> createElement() {
    return _WordListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WordListProvider && other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin WordListRef on AutoDisposeFutureProviderRef<BuiltSet<String>> {
  /// The parameter `categoryId` of this provider.
  int get categoryId;
}

class _WordListProviderElement
    extends AutoDisposeFutureProviderElement<BuiltSet<String>>
    with WordListRef {
  _WordListProviderElement(super.provider);

  @override
  int get categoryId => (origin as WordListProvider).categoryId;
}

String _$workQueueHash() => r'472a7d123d6fe1eaf56c8e3b56c6ddafd58631c1';

/// See also [workQueue].
@ProviderFor(workQueue)
const workQueueProvider = WorkQueueFamily();

/// See also [workQueue].
class WorkQueueFamily extends Family<AsyncValue<model.WorkQueue>> {
  /// See also [workQueue].
  const WorkQueueFamily();

  /// See also [workQueue].
  WorkQueueProvider call(int categoryId) {
    return WorkQueueProvider(categoryId);
  }

  @override
  WorkQueueProvider getProviderOverride(covariant WorkQueueProvider provider) {
    return call(provider.categoryId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'workQueueProvider';
}

/// See also [workQueue].
class WorkQueueProvider extends AutoDisposeStreamProvider<model.WorkQueue> {
  /// See also [workQueue].
  WorkQueueProvider(int categoryId)
    : this._internal(
        (ref) => workQueue(ref as WorkQueueRef, categoryId),
        from: workQueueProvider,
        name: r'workQueueProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$workQueueHash,
        dependencies: WorkQueueFamily._dependencies,
        allTransitiveDependencies: WorkQueueFamily._allTransitiveDependencies,
        categoryId: categoryId,
      );

  WorkQueueProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
  }) : super.internal();

  final int categoryId;

  @override
  Override overrideWith(
    Stream<model.WorkQueue> Function(WorkQueueRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: WorkQueueProvider._internal(
        (ref) => create(ref as WorkQueueRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<model.WorkQueue> createElement() {
    return _WorkQueueProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkQueueProvider && other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin WorkQueueRef on AutoDisposeStreamProviderRef<model.WorkQueue> {
  /// The parameter `categoryId` of this provider.
  int get categoryId;
}

class _WorkQueueProviderElement
    extends AutoDisposeStreamProviderElement<model.WorkQueue>
    with WorkQueueRef {
  _WorkQueueProviderElement(super.provider);

  @override
  int get categoryId => (origin as WorkQueueProvider).categoryId;
}

String _$sizeHash() => r'e551985965bf4119e8d90c0e8aa4f4d68a555b73';

/// A provider that holds the current size of the crossword to generate.
///
/// Copied from [Size].
@ProviderFor(Size)
final sizeProvider = NotifierProvider<Size, CrosswordSize>.internal(
  Size.new,
  name: r'sizeProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$sizeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Size = Notifier<CrosswordSize>;
String _$puzzleHash() => r'3f3b109133280cc147a803eecf13935d97c39c48';

abstract class _$Puzzle
    extends BuildlessAutoDisposeNotifier<model.CrosswordPuzzleGame> {
  late final int categoryId;

  model.CrosswordPuzzleGame build(int categoryId);
}

/// See also [Puzzle].
@ProviderFor(Puzzle)
const puzzleProvider = PuzzleFamily();

/// See also [Puzzle].
class PuzzleFamily extends Family<model.CrosswordPuzzleGame> {
  /// See also [Puzzle].
  const PuzzleFamily();

  /// See also [Puzzle].
  PuzzleProvider call(int categoryId) {
    return PuzzleProvider(categoryId);
  }

  @override
  PuzzleProvider getProviderOverride(covariant PuzzleProvider provider) {
    return call(provider.categoryId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'puzzleProvider';
}

/// See also [Puzzle].
class PuzzleProvider
    extends AutoDisposeNotifierProviderImpl<Puzzle, model.CrosswordPuzzleGame> {
  /// See also [Puzzle].
  PuzzleProvider(int categoryId)
    : this._internal(
        () => Puzzle()..categoryId = categoryId,
        from: puzzleProvider,
        name: r'puzzleProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$puzzleHash,
        dependencies: PuzzleFamily._dependencies,
        allTransitiveDependencies: PuzzleFamily._allTransitiveDependencies,
        categoryId: categoryId,
      );

  PuzzleProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
  }) : super.internal();

  final int categoryId;

  @override
  model.CrosswordPuzzleGame runNotifierBuild(covariant Puzzle notifier) {
    return notifier.build(categoryId);
  }

  @override
  Override overrideWith(Puzzle Function() create) {
    return ProviderOverride(
      origin: this,
      override: PuzzleProvider._internal(
        () => create()..categoryId = categoryId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<Puzzle, model.CrosswordPuzzleGame>
  createElement() {
    return _PuzzleProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PuzzleProvider && other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PuzzleRef on AutoDisposeNotifierProviderRef<model.CrosswordPuzzleGame> {
  /// The parameter `categoryId` of this provider.
  int get categoryId;
}

class _PuzzleProviderElement
    extends
        AutoDisposeNotifierProviderElement<Puzzle, model.CrosswordPuzzleGame>
    with PuzzleRef {
  _PuzzleProviderElement(super.provider);

  @override
  int get categoryId => (origin as PuzzleProvider).categoryId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
