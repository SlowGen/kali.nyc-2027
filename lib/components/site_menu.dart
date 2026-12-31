import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:kali2027/components/material_icon.dart';
import 'package:kali2027/components/site_menu.style.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:universal_web/web.dart' as web;

/// Page menu behind the header's hamburger button.
///
/// Uses the browser's `popover`, so opening, Escape and clicking outside all work without JavaScript.
class SiteMenu extends StatelessComponent {
  /// Creates the page menu.
  const SiteMenu({super.key});

  static const _menuId = 'site-menu';

  /// Closes the menu if it is open.
  static void close() => (web.document.getElementById(_menuId) as web.HTMLElement?)?.hidePopover();

  @override
  Component build(BuildContext context) {
    return .fragment([
      button(
        classes: 'site-menu-button',
        type: .button,
        attributes: {'popovertarget': _menuId, 'aria-label': 'Menu'},
        [const MaterialIcon(MaterialIcon.menu)],
      ),
      nav(
        id: _menuId,
        classes: 'site-menu',
        attributes: {'popover': '', 'aria-label': 'Site'},
        [
          for (final route in AppRoutes.all) Link(to: route.path, child: .text(route.label)),
        ],
      ),
    ]);
  }

  @css
  static List<StyleRule> get styles => siteMenuStyles;
}
