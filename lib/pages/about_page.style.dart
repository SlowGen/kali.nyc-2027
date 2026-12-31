import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the About page.
List<StyleRule> get aboutPageStyles => [
  css('.about-content').styles(display: .flex),
  css('.about-text').styles(
    display: .flex,
    flexDirection: .column,
    justifyContent: .spaceBetween,
    gap: .all(10.px),
  ),
  css('.about-photo').styles(padding: .only(left: Space.panel)),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.about-content').styles(
      flexDirection: .column,
      alignItems: .center,
      gap: .all(Space.gutter),
    ),
    css('.about-text').styles(gap: .all(Space.gutter)),
    css('.about-photo').styles(padding: .zero),
  ]),
];
