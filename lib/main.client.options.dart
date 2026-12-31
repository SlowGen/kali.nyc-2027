// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:kali2027/components/photo_slideshow.dart'
    deferred as _photo_slideshow;
import 'package:kali2027/components/project_carousel.dart'
    deferred as _project_carousel;
import 'package:kali2027/components/typewriter.dart' deferred as _typewriter;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(clients: _$clients);

// A top-level function, so hot reload picks up added or removed clients.
Map<String, ClientLoader> _$clients() => {
  'photo_slideshow': ClientLoader(
    (p) => _photo_slideshow.PhotoSlideshow(
      photos: p.get<List<Object?>>('photos').cast<String>(),
    ),
    loader: _photo_slideshow.loadLibrary,
    libraryId: kDebugMode
        ? 'package:kali2027/components/photo_slideshow.dart'
        : null,
  ),
  'project_carousel': ClientLoader(
    (p) => _project_carousel.ProjectCarousel(),
    loader: _project_carousel.loadLibrary,
    libraryId: kDebugMode
        ? 'package:kali2027/components/project_carousel.dart'
        : null,
  ),
  'typewriter': ClientLoader(
    (p) => _typewriter.Typewriter(
      phrases: p.get<List<Object?>>('phrases').cast<String>(),
    ),
    loader: _typewriter.loadLibrary,
    libraryId: kDebugMode
        ? 'package:kali2027/components/typewriter.dart'
        : null,
  ),
};
