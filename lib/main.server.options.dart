// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:kali2027/components/content_panel.dart' as _content_panel;
import 'package:kali2027/components/header.dart' as _header;
import 'package:kali2027/components/photo_slideshow.dart' as _photo_slideshow;
import 'package:kali2027/components/project_card.dart' as _project_card;
import 'package:kali2027/components/project_carousel.dart' as _project_carousel;
import 'package:kali2027/components/section_card.dart' as _section_card;
import 'package:kali2027/components/section_nav.dart' as _section_nav;
import 'package:kali2027/components/site_menu.dart' as _site_menu;
import 'package:kali2027/components/typewriter.dart' as _typewriter;
import 'package:kali2027/constants/theme.dart' as _theme;
import 'package:kali2027/pages/about_page.dart' as _about_page;
import 'package:kali2027/pages/contact_page.dart' as _contact_page;
import 'package:kali2027/pages/gallery_page.dart' as _gallery_page;
import 'package:kali2027/pages/main_page.dart' as _main_page;
import 'package:kali2027/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _photo_slideshow.PhotoSlideshow:
        ClientTarget<_photo_slideshow.PhotoSlideshow>(
          'photo_slideshow',
          params: __photo_slideshowPhotoSlideshow,
        ),
    _project_carousel.ProjectCarousel:
        ClientTarget<_project_carousel.ProjectCarousel>('project_carousel'),
    _typewriter.Typewriter: ClientTarget<_typewriter.Typewriter>(
      'typewriter',
      params: __typewriterTypewriter,
    ),
  },
  styles: () => [
    ..._theme.styles,
    ..._app.App.styles,
    ..._content_panel.ContentPanel.styles,
    ..._header.Header.styles,
    ..._photo_slideshow.PhotoSlideshow.styles,
    ..._project_card.ProjectCard.styles,
    ..._project_carousel.ProjectCarousel.styles,
    ..._section_card.SectionCard.styles,
    ..._section_nav.SectionNav.styles,
    ..._site_menu.SiteMenu.styles,
    ..._typewriter.Typewriter.styles,
    ..._about_page.AboutPage.styles,
    ..._contact_page.ContactPage.styles,
    ..._gallery_page.GalleryPage.styles,
    ..._main_page.MainPage.styles,
  ],
);

Map<String, Object?> __photo_slideshowPhotoSlideshow(
  _photo_slideshow.PhotoSlideshow c,
) => {'photos': c.photos};
Map<String, Object?> __typewriterTypewriter(_typewriter.Typewriter c) => {
  'phrases': c.phrases,
};
