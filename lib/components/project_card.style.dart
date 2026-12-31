import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for project cards.
List<StyleRule> get projectCardStyles => [
  css('.project-card', [
    css('&').styles(
      display: .flex,
      width: 600.px,
      padding: .symmetric(vertical: 28.px, horizontal: 36.px),
      radius: panelRadius,
      opacity: 0.45,
      transition: Transition('opacity', duration: 400.ms),
      flexDirection: .column,
      flex: .none,
      fontFamily: sansFont,
      backgroundColor: const Color.rgba(255, 255, 255, 0.16),
      raw: {'scroll-snap-align': 'center'},
    ),
    css('&.is-current, &:focus-within').styles(opacity: 1),
    css('h2').styles(
      color: inkColor,
      fontSize: 30.px,
      fontWeight: .w300,
      lineHeight: 38.px,
    ),
    css('p').styles(
      margin: .only(top: 10.px, bottom: 22.px),
      color: softTextColor,
      fontSize: 16.px,
      lineHeight: 26.px,
    ),
  ]),
  css('.project-links', [
    css('&').styles(
      display: .flex,
      margin: .only(top: .auto),
      flexWrap: .wrap,
      gap: .all(10.px),
    ),
    css('a').styles(
      padding: .symmetric(vertical: 7.px, horizontal: 16.px),
      border: .all(style: .solid, color: borderColor, width: 2.px),
      radius: .circular(20.px),
      color: inkColor,
      fontSize: 14.px,
      textDecoration: .none,
      lineHeight: 20.px,
    ),
    css('a:hover').styles(backgroundColor: const Color.rgba(255, 255, 255, 0.25)),
  ]),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.project-card').styles(
      width: 100.percent,
      maxWidth: 600.px,
      padding: .symmetric(vertical: 20.px, horizontal: 20.px),
    ),
    css('.project-card h2').styles(fontSize: 25.px, lineHeight: 32.px),
    css('.project-links a').styles(
      padding: .symmetric(vertical: 10.px, horizontal: 16.px),
      radius: .circular(22.px),
    ),
  ]),
];
