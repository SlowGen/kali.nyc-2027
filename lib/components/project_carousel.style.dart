import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the project slider.
List<StyleRule> get projectCarouselStyles => [
  css('.project-carousel').styles(
    width: 904.px,
    padding: .only(top: 12.px),
  ),
  css('.project-track').styles(
    display: .flex,
    // Side padding lets the first and last slides reach the middle.
    padding: .symmetric(vertical: 0.px, horizontal: 152.px),
    overflow: .only(x: .auto, y: .hidden),
    gap: .all(20.px),
    raw: {
      'scroll-snap-type': 'x mandatory',
      'scroll-behavior': 'smooth',
      'scrollbar-width': 'none',
      'mask-image': 'linear-gradient(to right, transparent, #000 12%, #000 88%, transparent)',
    },
  ),
  css('.project-controls', [
    css('&').styles(
      display: .flex,
      padding: .symmetric(vertical: 8.px, horizontal: 0.px),
      justifyContent: .center,
      alignItems: .center,
    ),
    css('button').styles(
      display: .flex,
      width: 44.px,
      height: 44.px,
      padding: .zero,
      border: .none,
      radius: .circular(50.percent),
      cursor: .pointer,
      justifyContent: .center,
      alignItems: .center,
      color: inkColor,
      fontSize: 34.px,
      backgroundColor: Colors.transparent,
    ),
    css('button:disabled').styles(opacity: 0.3, cursor: .defaultCursor),
    css('.project-dot').styles(width: 26.px),
    css('.project-dot::before').styles(
      content: '',
      width: 10.px,
      height: 10.px,
      border: .all(style: .solid, color: borderColor, width: 2.px),
      radius: .circular(50.percent),
    ),
    css('.project-dot[aria-current]::before').styles(backgroundColor: borderColor),
  ]),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.project-carousel').styles(width: .auto),
    css('.project-track').styles(
      padding: .symmetric(vertical: 0.px, horizontal: .expression('max(5%, 50% - 300px)')),
      gap: .all(12.px),
      raw: {'mask-image': 'none'},
    ),
  ]),
  css.media(MediaQuery.raw('(prefers-reduced-motion: reduce)'), [
    css('.project-track').styles(raw: {'scroll-behavior': 'auto'}),
  ]),
];
