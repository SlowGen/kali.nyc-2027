import 'package:jaspr/dom.dart';

/// Styles for the landing page: two columns of cards, or one where two do not fit.
List<StyleRule> get mainPageStyles => [
  css('.main-page .section-nav').styles(maxWidth: 462.px, gap: .all(10.px)),
];
