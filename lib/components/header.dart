import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/header.style.dart';
import 'package:kali2027/components/site_menu.dart';
import 'package:kali2027/components/typewriter.dart';

/// Site header: animated tagline and page menu.
class Header extends StatelessComponent {
  /// Creates the site header.
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    return header(classes: 'site-header', [
      const Typewriter(phrases: ['kali.nyc', 'ceo / cto', 'software engineer']),
      const SiteMenu(),
    ]);
  }

  @css
  static List<StyleRule> get styles => headerStyles;
}
