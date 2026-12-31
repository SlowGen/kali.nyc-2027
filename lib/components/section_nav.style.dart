import 'package:jaspr/dom.dart';

/// Styles for the row of section cards.
List<StyleRule> get sectionNavStyles => [
  css('.section-nav').styles(
    display: .flex,
    flexWrap: .wrap,
    justifyContent: .center,
    alignItems: .center,
  ),
];
