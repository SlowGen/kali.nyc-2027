import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/project_card.style.dart';

/// A project: linked title, description and optional [children] below.
class ProjectCard extends StatelessComponent {
  /// Creates a project card.
  const ProjectCard({
    required this.title,
    required this.href,
    required this.description,
    this.children = const [],
    super.key,
  });

  /// Project name.
  final String title;

  /// Where the title links to.
  final String href;

  /// What the project is.
  final String description;

  /// Extra content under the description.
  final List<Component> children;

  @override
  Component build(BuildContext context) {
    return article(classes: 'project-card', [
      h2([
        a(
          href: href,
          target: .blank,
          attributes: {'rel': 'noreferrer'},
          [.text(title)],
        ),
      ]),
      p(classes: 'body-text', [.text(description)]),
      ...children,
    ]);
  }

  @css
  static List<StyleRule> get styles => projectCardStyles;
}
