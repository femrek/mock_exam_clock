import 'package:audioplayers/audioplayers.dart';
import 'package:exam_clock/data/datasources/objectbox_store.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Dependency injection module for local persistence and media singletons.
@module
abstract class StorageModule {
  /// Provides the initialized `SharedPreferences` instance for settings.
  @preResolve
  @singleton
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  /// Provides the initialized ObjectBox store for presets and session history.
  @preResolve
  @singleton
  Future<ObjectBoxStore> get objectBoxStore => ObjectBoxStore.create();

  /// Shared audio player instance for exam reminder chimes.
  @lazySingleton
  AudioPlayer get audioPlayer => AudioPlayer();

  /// UUID generator for custom preset and reminder identifiers.
  @lazySingleton
  Uuid get uuid => const Uuid();
}
