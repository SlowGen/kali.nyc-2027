import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/content_panel.style.dart';
import 'package:kali2027/components/section_nav.dart';
import 'package:kali2027/constants/routes.dart';

/// Translucent page panel: a heading, the page's content, then links to the other pages.
class ContentPanel extends StatelessComponent {
  /// Creates the panel for the [route] page.
  const ContentPanel({required this.route, required this.title, required this.children, this.classes = '', super.key});

  /// The page this panel belongs to.
  final AppRoute route;

  /// Page heading.
  final String title;

  /// Extra CSS classes for page-specific styling.
  final String classes;

  /// Page content.
  final List<Component> children;

  @override
  Component build(BuildContext context) {
    return div(classes: 'content-panel $classes'.trim(), [
      h1([.text(title)]),
      ...children,
      SectionNav(current: route),
    ]);
  }

  @css
  static List<StyleRule> get styles => contentPanelStyles;
}
