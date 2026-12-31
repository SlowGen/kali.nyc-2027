import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// A decorative Material icon, sized by the surrounding font size.
class MaterialIcon extends StatelessComponent {
  /// Creates an icon from the SVG path [data].
  const MaterialIcon(this.data, {super.key});

  /// Hamburger menu.
  static const menu = 'M3 18h18v-2H3v2zm0-5h18v-2H3v2zm0-7v2h18V6H3z';

  /// Envelope.
  static const mail =
      'M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 14H4V8l8 5 8-5v10zm-8-7L4 6h16l-8 5z';

  /// Angle brackets.
  static const code = 'M9.4 16.6 4.8 12l4.6-4.6L8 6l-6 6 6 6 1.4-1.4zm5.2 0 4.6-4.6-4.6-4.6L16 6l6 6-6 6-1.4-1.4z';

  /// Document page.
  static const description =
      'M8 16h8v2H8zm0-4h8v2H8zm6-10H6c-1.1 0-2 .9-2 2v16c0 1.1.89 2 1.99 2H18c1.1 0 2-.9 2-2V8l-6-6zm4 18H6V4h7v5h5v11z';

  /// Left chevron.
  static const chevronLeft = 'M15.41 7.41 14 6l-6 6 6 6 1.41-1.41L10.83 12z';

  /// Right chevron.
  static const chevronRight = 'M10 6 8.59 7.41 13.17 12l-4.58 4.59L10 18l6-6z';

  /// SVG path data on a 24×24 grid.
  final String data;

  @override
  Component build(BuildContext context) {
    return svg(
      viewBox: '0 0 24 24',
      width: 1.em,
      height: 1.em,
      attributes: {'aria-hidden': 'true'},
      [path(d: data, fill: .currentColor, [])],
    );
  }
}
