import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the Projects page.
List<StyleRule> get projectsPageStyles => [
  css('.projects-content').styles(
    display: .grid,
    justifyContent: .center,
    alignItems: .stretch,
    gridTemplate: GridTemplate(columns: GridTracks([GridTrack(.auto), GridTrack(.auto)])),
    gap: .all(Space.gridGap),
  ),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.projects-content').styles(
      gridTemplate: GridTemplate(columns: GridTracks([GridTrack(.minmax(TrackSize(0.px), .fr(1)))])),
      justifyItems: .center,
      gap: .all(Space.gutter),
    ),
  ]),
];
