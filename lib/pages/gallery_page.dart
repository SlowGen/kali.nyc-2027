import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/content_panel.dart';
import 'package:kali2027/components/photo_slideshow.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/constants/site.dart';
import 'package:kali2027/pages/gallery_page.style.dart';

/// Photo slideshow with a short introduction.
class GalleryPage extends StatelessComponent {
  /// Creates the Gallery page.
  const GalleryPage({super.key});

  @override
  Component build(BuildContext context) {
    return ContentPanel(
      route: AppRoutes.gallery,
      title: 'Gallery...',
      children: [
        div(classes: 'gallery-content', [
          p(classes: 'body-text', [
            .text(
              'Just a hobby of mine and a bit of how I see the world. All photos taken by me except for the galaxy, that one was taken by Hubble.',
            ),
          ]),
          div(classes: 'gallery-photo', [const PhotoSlideshow(photos: SiteImages.gallery)]),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => galleryPageStyles;
}
