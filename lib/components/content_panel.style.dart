import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the translucent page panel.
List<StyleRule> get contentPanelStyles => [
  css('.content-panel', [
    css('&').styles(
      minWidth: 0.px,
      maxWidth: 1020.px,
      padding: .all(Space.panel),
      radius: panelRadius,
      backgroundColor: panelColor,
    ),
    css('h1').styles(
      color: inkColor,
      fontFamily: sansFont,
      fontSize: 24.px,
      fontWeight: .w400,
      lineHeight: 32.px,
    ),
  ]),
];
