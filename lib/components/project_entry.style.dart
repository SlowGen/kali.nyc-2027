import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the rows of the project list.
List<StyleRule> get projectEntryStyles => [
  css('.project-entry', [
    css('&').styles(
      display: .grid,
      padding: .symmetric(vertical: 14.px, horizontal: 0.px),
      gridTemplate: GridTemplate(
        columns: GridTracks([GridTrack(TrackSize(210.px)), GridTrack(.minmax(TrackSize(0.px), .fr(1)))]),
      ),
      gap: .all(Space.gridGap),
    ),
    css('& + &').styles(
      border: .only(
        top: .solid(color: const Color.rgba(64, 62, 60, 0.25), width: 1.px),
      ),
    ),
    css('h2').styles(
      color: inkColor,
      fontFamily: sansFont,
      fontSize: 18.px,
      fontWeight: .w400,
      lineHeight: 22.px,
    ),
  ]),
  css('.project-links').styles(
    display: .flex,
    margin: .only(top: 4.px),
    flexWrap: .wrap,
    gap: Gap(row: 2.px, column: 20.px),
    color: inkColor,
  ),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.project-entry').styles(
      gridTemplate: GridTemplate(columns: GridTracks([GridTrack(.minmax(TrackSize(0.px), .fr(1)))])),
      gap: .all(4.px),
    ),
    // Taller lines, so the links are easier to tap.
    css('.project-links').styles(lineHeight: 32.px),
  ]),
];
