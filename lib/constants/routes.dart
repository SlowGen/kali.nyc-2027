/// A page of the site: its path and its label in menus and cards.
typedef AppRoute = ({String path, String label});

/// Site paths and labels.
abstract final class AppRoutes {
  /// Landing page.
  static const AppRoute main = (path: '/', label: 'Main');

  /// Bio.
  static const AppRoute about = (path: '/about', label: 'About');

  /// Talks, community work and work history.
  static const AppRoute projects = (path: '/projects', label: 'Projects');

  /// Photo slideshow.
  static const AppRoute gallery = (path: '/gallery', label: 'Gallery');

  /// Contact links.
  static const AppRoute contact = (path: '/contact', label: 'Contact');

  /// Every page, in menu order.
  static const List<AppRoute> all = [main, about, projects, gallery, contact];
}
