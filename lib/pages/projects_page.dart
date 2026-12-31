import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/content_panel.dart';
import 'package:kali2027/components/project_carousel.dart';
import 'package:kali2027/constants/routes.dart';

/// Company, talks, community work and work history.
class ProjectsPage extends StatelessComponent {
  /// Creates the Projects page.
  const ProjectsPage({super.key});

  @override
  Component build(BuildContext context) {
    return const ContentPanel(
      route: AppRoutes.projects,
      title: 'Projects...',
      children: [ProjectCarousel()],
    );
  }
}
