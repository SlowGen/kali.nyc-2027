import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/pages/main_page.dart';

/// Root of the site; maps each route to its page.
class App extends StatelessComponent {
  /// Creates the application root.
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(
      routes: [
        Route(path: AppRoutes.main.path, title: 'kali.nyc', builder: (context, state) => const MainPage()),
      ],
    );
  }
}
