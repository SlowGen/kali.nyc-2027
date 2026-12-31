import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Landing page.
class MainPage extends StatelessComponent {
  /// Creates the landing page.
  const MainPage({super.key});

  @override
  Component build(BuildContext context) {
    return main_([
      h1([.text('kali.nyc')]),
    ]);
  }
}
