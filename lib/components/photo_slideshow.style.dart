import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the photo slideshow.
///
/// Photos are stacked in a fixed box, so the page does not move between portrait and landscape shots.
List<StyleRule> get photoSlideshowStyles => [
  css('.photo-slideshow', [
    css('&').styles(
      position: .relative(),
      width: Space.column,
      height: 300.px,
      maxWidth: 100.percent,
      padding: .zero,
      border: .none,
      cursor: .pointer,
      backgroundColor: Colors.transparent,
      raw: {'-webkit-tap-highlight-color': 'transparent'},
    ),
    css('img').styles(
      position: .absolute(top: 0.px, left: 0.px),
      width: 100.percent,
      height: 100.percent,
      opacity: 0,
      transition: Transition('opacity', duration: 1200.ms, curve: .easeInOut),
      raw: {'object-fit': 'contain'},
    ),
    css('img.is-current').styles(opacity: 1),
  ]),
  css.media(MediaQuery.raw('(prefers-reduced-motion: reduce)'), [
    css('.photo-slideshow img').styles(raw: {'transition': 'none'}),
  ]),
];
