import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the site header.
List<StyleRule> get headerStyles => [
  css('.site-header').styles(
    display: .flex,
    height: 140.px,
    padding: .all(20.px),
    justifyContent: .spaceBetween,
    alignItems: .center,
    color: inkColor,
    fontSize: 50.px,
  ),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.site-header').styles(height: 100.px, fontSize: 36.px),
  ]),
];
