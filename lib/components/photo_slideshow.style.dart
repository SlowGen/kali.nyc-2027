import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the photo slideshow.
List<StyleRule> get photoSlideshowStyles => [
  css('.photo-slideshow', [
    css('&').styles(
      padding: .symmetric(vertical: 6.px, horizontal: 8.px),
      border: .none,
      radius: .circular(4.px),
      cursor: .pointer,
      backgroundColor: Colors.transparent,
    ),
    css('img').styles(display: .block, height: 300.px),
  ]),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.photo-slideshow').styles(width: 100.percent, padding: .zero),
    // Fixed box, so the page does not jump between portrait and landscape photos.
    css('.photo-slideshow img').styles(width: 100.percent, raw: {'object-fit': 'contain'}),
  ]),
];
