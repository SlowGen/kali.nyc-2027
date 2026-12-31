import 'package:jaspr/dom.dart';
import 'package:kali2027/constants/site.dart';

/// Average color of the background photo, painted before anything loads.
const backdropColor = Color('#8d675a');

/// Typewriter and menu icon color.
const inkColor = Color('#403e3c');

/// Section card borders and contact icons.
const borderColor = Color('#635b57');

/// Section card labels.
const cardTextColor = Color('#e6c8b8');

/// Body text.
const textColor = Colors.black;

/// Slightly softened text on project cards and the menu.
const softTextColor = Color.rgba(0, 0, 0, 0.87);

/// Translucent panel behind page content.
const panelColor = Color.rgba(171, 162, 157, 0.5);

/// Layout breakpoints.
abstract final class Breakpoints {
  /// Narrowest viewport that fits the two-column panels.
  static final Unit desktop = 960.px;

  /// Widest viewport that gets the stacked layout.
  static final Unit desktopBelow = 959.px;
}

/// Shared spacing.
abstract final class Space {
  /// Gutter between content and the viewport edge.
  static final Unit gutter = 16.px;

  /// Padding inside panels.
  static final Unit panel = 10.px;

  /// Gap between grid columns and rows inside panels.
  static final Unit gridGap = 30.px;

  /// Width of one column inside panels.
  static final Unit column = 400.px;
}

/// Corner radius of panels and section cards.
const panelRadius = BorderRadius.all(Radius.circular(Unit.pixels(20)));

/// Font stack for everything except the typewriter, which uses the browser default.
const sansFont = FontFamily.list([
  FontFamily('Roboto'),
  FontFamily('Helvetica'),
  FontFamily('Arial'),
  FontFamilies.sansSerif,
]);

/// Keyboard focus ring.
const focusOutline = Outline(
  color: textColor,
  style: OutlineStyle.solid,
  width: OutlineWidth(Unit.pixels(2)),
  offset: Unit.pixels(2),
);

/// Global reset, page background and shared text styles.
@css
List<StyleRule> get styles => [
  css('*, *::before, *::after').styles(boxSizing: .borderBox),
  // Cross-fade between pages in browsers that support it.
  css('@view-transition').styles(raw: {'navigation': 'auto'}),
  // Fade the new page in over the old one; the default blends both, which flashes brighter.
  css.keyframes('page-fade-in', {'from': const Styles(opacity: 0)}),
  css('::view-transition-old(root)').styles(raw: {'animation': 'none'}),
  css('::view-transition-new(root)').styles(
    raw: {'animation': 'page-fade-in 250ms ease', 'mix-blend-mode': 'normal'},
  ),
  css('html').styles(backgroundColor: backdropColor),
  css('body').styles(minHeight: 100.vh, margin: .zero, color: textColor),
  // A fixed layer rather than `background-attachment: fixed`, which iOS ignores.
  css('body::before').styles(
    content: '',
    position: .fixed(top: 0.px, left: 0.px),
    zIndex: ZIndex(-1),
    width: 100.vw,
    height: 100.vh,
    backgroundPosition: .center,
    backgroundRepeat: .noRepeat,
    backgroundSize: .cover,
    raw: {'background-image': 'url(${SiteImages.background}), url(${SiteImages.backgroundPlaceholder})'},
  ),
  css('h1, h2, p').styles(margin: .zero),
  css('a').styles(color: .inherit),
  css('a:focus-visible, button:focus-visible').styles(outline: focusOutline),
  css('.body-text').styles(
    fontFamily: sansFont,
    fontSize: 14.px,
    letterSpacing: 0.15.px,
    lineHeight: 20.02.px,
  ),
  css('.visually-hidden').styles(
    position: .absolute(),
    width: 1.px,
    height: 1.px,
    overflow: .hidden,
    whiteSpace: .noWrap,
    raw: {'clip-path': 'inset(50%)'},
  ),
];
