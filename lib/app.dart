import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:kali2027/components/header.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/constants/theme.dart';
import 'package:kali2027/pages/about_page.dart';
import 'package:kali2027/pages/contact_page.dart';
import 'package:kali2027/pages/gallery_page.dart';
import 'package:kali2027/pages/main_page.dart';
import 'package:kali2027/pages/projects_page.dart';

/// Site shell: the header, then the page for the current route.
class App extends StatelessComponent {
  /// Creates the application root.
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return .fragment([
      const Header(),
      main_(classes: 'site-main', [
        Router(
          routes: [
            _route(AppRoutes.main, const MainPage()),
            _route(AppRoutes.about, const AboutPage()),
            _route(AppRoutes.projects, const ProjectsPage()),
            _route(AppRoutes.gallery, const GalleryPage()),
            _route(AppRoutes.contact, const ContactPage()),
          ],
        ),
      ]),
    ]);
  }

  Route _route(AppRoute route, Component page) => Route(
    path: route.path,
    title: route == AppRoutes.main ? 'kali.nyc' : '${route.label} | kali.nyc',
    builder: (context, state) => page,
  );

  @css
  static List<StyleRule> get styles => [
    css('.site-main').styles(
      display: .flex,
      padding: .only(left: Space.gutter, right: Space.gutter, bottom: Space.gutter),
      justifyContent: .center,
    ),
  ];
}
