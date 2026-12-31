import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/section_card.dart';
import 'package:kali2027/components/section_nav.style.dart';
import 'package:kali2027/constants/routes.dart';

/// Cards linking to every page except [current].
class SectionNav extends StatelessComponent {
  /// Creates the section navigation for the [current] page.
  const SectionNav({required this.current, super.key});

  /// The page being shown.
  final AppRoute current;

  @override
  Component build(BuildContext context) {
    return nav(
      classes: 'section-nav',
      attributes: {'aria-label': 'Sections'},
      [
        for (final route in AppRoutes.all)
          if (route != current) SectionCard(route),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => sectionNavStyles;
}
