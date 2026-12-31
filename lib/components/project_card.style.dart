import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for project cards.
List<StyleRule> get projectCardStyles => [
  css('.project-card', [
    css('&').styles(
      width: Space.column,
      minHeight: 150.px,
      maxWidth: 100.percent,
      padding: .only(top: 16.px, left: 16.px, right: 16.px, bottom: 24.px),
      radius: .circular(4.px),
      color: softTextColor,
      raw: {
        'box-shadow': '0 2px 1px -1px rgba(0,0,0,.2), 0 1px 1px 0 rgba(0,0,0,.14), 0 1px 3px 0 rgba(0,0,0,.12)',
      },
    ),
    css('h2').styles(
      fontFamily: sansFont,
      fontSize: 16.px,
      fontWeight: .w400,
      letterSpacing: 0.15.px,
      lineHeight: 28.px,
    ),
    css('hr').styles(
      margin: .zero,
      border: .only(
        top: .solid(color: const Color.rgba(0, 0, 0, 0.12), width: 1.px),
      ),
    ),
    css('a').styles(textDecoration: .none),
    css('a:hover').styles(textDecoration: const TextDecoration(line: .underline)),
  ]),
];
