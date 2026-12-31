import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/theme.dart';

/// Styles for the hamburger button and its popover menu.
List<StyleRule> get siteMenuStyles => [
  css('.site-menu-button', [
    css('&').styles(
      display: .flex,
      padding: .all(8.px),
      margin: .only(bottom: 20.px),
      border: .none,
      radius: .circular(50.percent),
      cursor: .pointer,
      color: const Color.rgba(0, 0, 0, 0.54),
      fontSize: 24.px,
      backgroundColor: Colors.transparent,
    ),
    css('&:hover').styles(backgroundColor: const Color.rgba(0, 0, 0, 0.04)),
  ]),
  css('.site-menu', [
    css('&').styles(
      position: .absolute(top: 80.px, right: 16.px, bottom: .auto, left: .auto),
      padding: .symmetric(vertical: 8.px, horizontal: 0.px),
      margin: .zero,
      border: .none,
      radius: .circular(4.px),
      color: softTextColor,
      fontFamily: sansFont,
      fontSize: 16.px,
      letterSpacing: 0.15.px,
      lineHeight: 24.px,
      backgroundColor: Colors.transparent,
      raw: {
        'box-shadow': '0 5px 5px -3px rgba(0,0,0,.2), 0 8px 10px 1px rgba(0,0,0,.14), 0 3px 14px 2px rgba(0,0,0,.12)',
      },
    ),
    css('a', [
      css('&').styles(
        display: .block,
        padding: .symmetric(vertical: 6.px, horizontal: 16.px),
        textDecoration: .none,
      ),
      css('&:hover').styles(backgroundColor: const Color.rgba(0, 0, 0, 0.04)),
      css('&:focus-visible').styles(raw: {'outline-offset': '-2px'}),
    ]),
  ]),
  css.media(MediaQuery.screen(maxWidth: Breakpoints.desktopBelow), [
    css('.site-menu-button').styles(padding: .all(10.px), margin: .zero),
    // The menu overlaps page content here, so blur what is behind it.
    css('.site-menu').styles(
      position: .absolute(top: 72.px, right: 16.px, bottom: .auto, left: .auto),
      backdropFilter: .blur(16.px),
      backgroundColor: panelColor,
    ),
    css('.site-menu a').styles(
      padding: .symmetric(vertical: 10.px, horizontal: 16.px),
    ),
  ]),
];
