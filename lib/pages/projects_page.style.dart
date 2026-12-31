import 'package:jaspr/dom.dart';

/// Styles for the Projects page.
List<StyleRule> get projectsPageStyles => [
  // Frosted, because the list reaches down over the dark, busy rooftops.
  css('.projects-page').styles(
    backdropFilter: .blur(14.px),
    backgroundColor: const Color.rgba(171, 162, 157, 0.65),
  ),
  css('.projects-content').styles(
    maxWidth: 840.px,
    padding: .symmetric(vertical: 8.px, horizontal: 0.px),
    margin: .symmetric(vertical: 0.px, horizontal: .auto),
  ),
];
