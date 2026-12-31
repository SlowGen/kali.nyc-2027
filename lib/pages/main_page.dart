import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/section_nav.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/pages/main_page.style.dart';

/// Landing page: a grid of section cards.
class MainPage extends StatelessComponent {
  /// Creates the landing page.
  const MainPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'main-page', [
      h1(classes: 'visually-hidden', [.text('kali.nyc')]),
      const SectionNav(current: AppRoutes.main),
    ]);
  }

  @css
  static List<StyleRule> get styles => mainPageStyles;
}
