// Copyright 2024 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'isolates.dart';
import 'model.dart' as model;

part 'providers.g.dart';

const backgroundWorkerCount = 4;

/// A provider for the wordlist to use when generating the crossword.
@riverpod
Future<BuiltSet<String>> wordList(WordListRef ref, int categoryId) async {
  final re = RegExp(r'^[a-z]+$');
  final connectivityResult = await (Connectivity().checkConnectivity());

  // Mapa de categoryId a nombre de archivo de asset
  final categoryAssetMap = {
    1: 'animales.txt',
    2: 'paises.txt',
    3: 'tecnologia.txt',
    4: 'comida.txt',
    5: 'espacio.txt',
    6: 'historia.txt',
  };

  Future<BuiltSet<String>> loadFromLocalAsset(int catId) async {
    final assetName = categoryAssetMap[catId];
    if (assetName == null) {
      return BuiltSet<String>();
    }
    final wordList = await rootBundle.loadString('assets/$assetName');
    final words = const LineSplitter().convert(wordList);
    return words.toBuiltSet().rebuild(
      (b) => b
        ..map((word) => word.toLowerCase().trim())
        ..where((word) => word.length > 2)
        ..where((word) => re.hasMatch(word)),
    );
  }

  if (connectivityResult != ConnectivityResult.none) {
    try {
      final response = await Supabase.instance.client
          .from('words')
          .select('word')
          .eq('category_id', categoryId);

      final words = List<String>.from(response.map((row) => row['word']));

      if (words.isEmpty) {
        return await loadFromLocalAsset(categoryId);
      }

      return words.toBuiltSet().rebuild(
        (b) => b
          ..map((word) => word.toLowerCase().trim())
          ..where((word) => word.length > 2)
          ..where((word) => re.hasMatch(word)),
      );
    } catch (e) {
      // Fallback to local asset if Supabase fails
      return await loadFromLocalAsset(categoryId);
    }
  } else {
    // Load from local asset if there is no connection
    return await loadFromLocalAsset(categoryId);
  }
}

/// An enumeration for different sizes of [model.Crossword]s.
enum CrosswordSize {
  small(width: 20, height: 11),
  medium(width: 40, height: 22),
  large(width: 80, height: 44),
  xlarge(width: 160, height: 88),
  xxlarge(width: 500, height: 500);

  const CrosswordSize({required this.width, required this.height});

  final int width;
  final int height;
  String get label => '$width x $height';
}

/// A provider that holds the current size of the crossword to generate.
@Riverpod(keepAlive: true)
class Size extends _$Size {
  var _size = CrosswordSize.medium;

  @override
  CrosswordSize build() => _size;

  void setSize(CrosswordSize size) {
    _size = size;
    ref.invalidateSelf();
  }
}

@riverpod
Stream<model.WorkQueue> workQueue(WorkQueueRef ref, int categoryId) async* {
  final size = ref.watch(sizeProvider);
  final wordListAsync = ref.watch(wordListProvider(categoryId));
  final emptyCrossword = model.Crossword.crossword(
    width: size.width,
    height: size.height,
  );
  final emptyWorkQueue = model.WorkQueue.from(
    crossword: emptyCrossword,
    candidateWords: BuiltSet<String>(),
    startLocation: model.Location.at(0, 0),
  );

  yield* wordListAsync.when(
    data: (wordList) => exploreCrosswordSolutions(
      crossword: emptyCrossword,
      wordList: wordList,
      maxWorkerCount: backgroundWorkerCount,
    ),
    error: (error, stackTrace) async* {
      debugPrint('Error loading word list: $error');
      yield emptyWorkQueue;
    },
    loading: () async* {
      yield emptyWorkQueue;
    },
  );
}

@riverpod
class Puzzle extends _$Puzzle {
  model.CrosswordPuzzleGame _puzzle = model.CrosswordPuzzleGame.from(
    crossword: model.Crossword.crossword(width: 0, height: 0),
    candidateWords: BuiltSet<String>(),
  );

  @override
  model.CrosswordPuzzleGame build(int categoryId) {
    final size = ref.watch(sizeProvider);
    final wordList = ref.watch(wordListProvider(categoryId)).value;
    final workQueue = ref.watch(workQueueProvider(categoryId)).value;

    if (wordList != null &&
        workQueue != null &&
        workQueue.isCompleted &&
        (_puzzle.crossword.height != size.height ||
            _puzzle.crossword.width != size.width ||
            _puzzle.crossword != workQueue.crossword)) {
      compute(_puzzleFromCrosswordTrampoline, (
        workQueue.crossword,
        wordList,
      )).then((puzzle) {
        _puzzle = puzzle;
        ref.invalidateSelf();
      });
    }

    if (_puzzle.solved && _puzzle.score.endTime == null) {
      _puzzle = _puzzle.rebuild((b) => b.score.endTime = DateTime.now());
    }

    return _puzzle;
  }

  Future<void> selectWord({
    required model.Location location,
    required String word,
    required model.Direction direction,
  }) async {
    final candidate = await compute(_puzzleSelectWordTrampoline, (
      _puzzle,
      location,
      word,
      direction,
    ));

    if (candidate != null) {
      _puzzle = candidate;
      ref.invalidateSelf();
    } else {
      debugPrint('Invalid word selection: $word');
    }
  }

  bool canSelectWord({
    required model.Location location,
    required String word,
    required model.Direction direction,
  }) {
    return _puzzle.canSelectWord(
      location: location,
      word: word,
      direction: direction,
    );
  }
}

// Trampoline functions to disentangle these Isolate target calls from the
// unsendable reference to the [Puzzle] provider.

Future<model.CrosswordPuzzleGame> _puzzleFromCrosswordTrampoline(
  (model.Crossword, BuiltSet<String>) args,
) async =>
    model.CrosswordPuzzleGame.from(crossword: args.$1, candidateWords: args.$2);

model.CrosswordPuzzleGame? _puzzleSelectWordTrampoline(
  (model.CrosswordPuzzleGame, model.Location, String, model.Direction) args,
) => args.$1.selectWord(location: args.$2, word: args.$3, direction: args.$4);
