import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/section_card.style.dart';
import 'package:kali2027/constants/routes.dart';

/// Rounded outline card linking to a page.
class SectionCard extends StatelessComponent {
  /// Creates a card for [route].
  const SectionCard(this.route, {super.key});

  /// The page this card opens.
  final AppRoute route;

  @override
  Component build(BuildContext context) {
    return a(href: route.path, classes: 'section-card', [
      span([.text(route.label)]),
    ]);
  }

  @css
  static List<StyleRule> get styles => sectionCardStyles;
}
