import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/project_entry.style.dart';

/// One row of the project list: a title beside its description and links.
class ProjectEntry extends StatelessComponent {
  /// Creates a project entry.
  const ProjectEntry({required this.title, required this.description, required this.links, super.key});

  /// Project name.
  final String title;

  /// What the project is.
  final String description;

  /// Where to see more.
  final List<({String label, String href})> links;

  @override
  Component build(BuildContext context) {
    return article(classes: 'project-entry', [
      h2([.text(title)]),
      div([
        p(classes: 'body-text', [.text(description)]),
        div(classes: 'project-links body-text', [
          for (final link in links)
            a(
              href: link.href,
              target: .blank,
              attributes: {'rel': 'noreferrer'},
              [.text(link.label)],
            ),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => projectEntryStyles;
}
