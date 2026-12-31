import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the Gallery page.
List<StyleRule> get galleryPageStyles => [
  css('.gallery-content').styles(
    display: .grid,
    padding: .only(left: Space.gridGap, right: Space.gridGap, bottom: Space.gridGap),
    justifyContent: .center,
    alignItems: .center,
    gridTemplate: GridTemplate(
      columns: GridTracks([GridTrack(TrackSize(Space.column)), GridTrack(TrackSize(Space.column))]),
    ),
    gap: .all(Space.gridGap),
  ),
  css('.gallery-photo').styles(display: .flex, justifyContent: .center),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.gallery-content').styles(
      padding: .only(bottom: Space.gutter),
      gridTemplate: GridTemplate(columns: GridTracks([GridTrack(.minmax(TrackSize(0.px), .fr(1)))])),
      gap: .all(Space.gutter),
    ),
  ]),
];
