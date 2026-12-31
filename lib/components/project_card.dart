import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/project_card.style.dart';
import 'package:kali2027/constants/projects.dart';

/// One slide of the project carousel.
class ProjectCard extends StatelessComponent {
  /// Creates a card for [project].
  const ProjectCard(this.project, {required this.isCurrent, super.key});

  /// The project to show.
  final Project project;

  /// Whether this is the slide in focus.
  final bool isCurrent;

  @override
  Component build(BuildContext context) {
    return article(classes: isCurrent ? 'project-card is-current' : 'project-card', [
      h2([.text(project.title)]),
      p([.text(project.description)]),
      div(classes: 'project-links', [
        for (final link in project.links)
          a(
            href: link.href,
            target: .blank,
            attributes: {'rel': 'noreferrer'},
            [.text(link.label)],
          ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => projectCardStyles;
}
