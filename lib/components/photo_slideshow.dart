import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/photo_slideshow.style.dart';

/// Shows one of [photos] at a time, moving on every five seconds or when clicked.
@client
class PhotoSlideshow extends StatefulComponent {
  /// Creates a slideshow of image URLs.
  const PhotoSlideshow({required this.photos, super.key});

  /// Image URLs, in display order.
  final List<String> photos;

  @override
  State<PhotoSlideshow> createState() => _PhotoSlideshowState();

  @css
  static List<StyleRule> get styles => photoSlideshowStyles;
}

class _PhotoSlideshowState extends State<PhotoSlideshow> {
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 5), _next);
  }

  void _next() {
    setState(() => _index = (_index + 1) % component.photos.length);
    _schedule();
  }

  @override
  Component build(BuildContext context) {
    return button(
      classes: 'photo-slideshow',
      type: .button,
      onClick: _next,
      attributes: {'aria-label': 'Next photo'},
      [img(src: component.photos[_index], alt: '')],
    );
  }
}
