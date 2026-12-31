import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for section cards.
List<StyleRule> get sectionCardStyles => [
  css('.section-card', [
    css('&').styles(
      display: .block,
      padding: .symmetric(vertical: 6.px, horizontal: 8.px),
      radius: .circular(4.px),
      textDecoration: .none,
    ),
    css('&:hover').styles(backgroundColor: const Color.rgba(25, 118, 210, 0.04)),
    css('span').styles(
      display: .block,
      width: 210.px,
      height: 80.px,
      padding: .only(top: 10.px),
      border: .all(style: .solid, color: borderColor, width: 5.px),
      radius: panelRadius,
      color: cardTextColor,
      textAlign: .center,
      fontFamily: sansFont,
      fontSize: 34.px,
      fontWeight: .w100,
      textTransform: .lowerCase,
      letterSpacing: 0.25.px,
      lineHeight: 42.px,
    ),
  ]),
];
