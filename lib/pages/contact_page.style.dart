import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the Contact page.
List<StyleRule> get contactPageStyles => [
  css('.contact-page').styles(color: inkColor),
  css('.contact-icons').styles(
    display: .flex,
    height: 114.px,
    justifyContent: .center,
    color: borderColor,
    fontSize: 50.px,
  ),
  css('.contact-icons a').styles(display: .flex, padding: .all(30.px)),
  css('.contact-speaking').styles(
    textAlign: .center,
    fontFamily: sansFont,
    fontSize: 16.px,
    letterSpacing: 0.15.px,
    lineHeight: 28.px,
  ),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.contact-icons a').styles(
      padding: .symmetric(vertical: 30.px, horizontal: 20.px),
    ),
  ]),
];
