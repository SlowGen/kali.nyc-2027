import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:kali2027/components/header.dart';
import 'package:kali2027/components/site_menu.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/constants/theme.dart';
import 'package:kali2027/pages/about_page.dart';
import 'package:kali2027/pages/contact_page.dart';
import 'package:kali2027/pages/gallery_page.dart';
import 'package:kali2027/pages/main_page.dart';
import 'package:kali2027/pages/projects_page.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

/// The whole site: a persistent header around the page for the current route.
///
/// Runs in the browser too, so moving between pages swaps only the page content. The header and background stay put.
@client
class App extends StatelessComponent {
  /// Creates the application root.
  const App({super.key});

  static const _mainId = 'main';

  @override
  Component build(BuildContext context) {
    return Router(
      routes: [
        ShellRoute(
          builder: (context, state, child) => div(
            events: {'click': _onClick},
            [
              const Header(),
              main_(id: _mainId, classes: 'site-main', attributes: {'tabindex': '-1'}, [child]),
            ],
          ),
          routes: [
            _route(AppRoutes.main, const MainPage()),
            _route(AppRoutes.about, const AboutPage()),
            _route(AppRoutes.projects, const ProjectsPage()),
            _route(AppRoutes.gallery, const GalleryPage()),
            _route(AppRoutes.contact, const ContactPage()),
          ],
        ),
      ],
    );
  }

  /// Does what a page load would after an in-site link was followed: closes the menu and starts at the top.
  void _onClick(web.Event event) {
    // Links prevent the default action only when they navigate within the site.
    if (!event.defaultPrevented) return;
    SiteMenu.close();
    (web.document.getElementById(_mainId) as web.HTMLElement?)?.focus();
    web.window.scrollTo(0.toJS, 0);
  }

  Route _route(AppRoute route, Component page) => Route(
    path: route.path,
    title: route == AppRoutes.main ? 'kali.nyc' : '${route.label} | kali.nyc',
    builder: (context, state) => page,
  );

  @css
  static List<StyleRule> get styles => [
    css('.site-main:focus').styles(raw: {'outline': 'none'}),
    css('.site-main').styles(
      display: .flex,
      padding: .only(left: Space.gutter, right: Space.gutter, bottom: Space.gutter),
      justifyContent: .center,
    ),
  ];
}
