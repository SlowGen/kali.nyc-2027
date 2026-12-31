import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/content_panel.dart';
import 'package:kali2027/components/project_card.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/constants/site.dart';
import 'package:kali2027/pages/projects_page.style.dart';

/// Talks, community work and work history.
class ProjectsPage extends StatelessComponent {
  /// Creates the Projects page.
  const ProjectsPage({super.key});

  static const _demos = [
    (label: 'Browser Extension Demo', href: SiteLinks.bookmarksDemo),
    (label: 'js_interop Demo', href: SiteLinks.trexDemo),
    (label: 'VS Code Extension Demo', href: SiteLinks.vsCodeDemo),
  ];

  @override
  Component build(BuildContext context) {
    return ContentPanel(
      route: AppRoutes.projects,
      title: 'Projects...',
      children: [
        div(classes: 'projects-content', [
          ProjectCard(
            title: 'ChecksOnMe',
            href: SiteLinks.checksOnMe,
            description:
                'My company, founded in NYC in 2025, builds technology for nightlife. Our first product is Julep, which lets guests open a bar tab, close out and tip from their phone, and gives bars mobile payments without replacing their POS.',
            children: [
              hr(),
              div([_smallLink('Julep', SiteLinks.julep)]),
            ],
          ),
          ProjectCard(
            title: 'FlutterCon USA Speaker',
            href: SiteLinks.flutterConTalks,
            description:
                'As a frequent speaker at FlutterCon, I have established subject matter expertise with Flutter Web, particularly in the usage of js_interop and creating browser and VS Code extensions. Be sure to see the demo code in my Github.',
            children: [
              hr(),
              div([
                for (final (i, demo) in _demos.indexed) ...[
                  if (i > 0) .text(' || '),
                  _smallLink(demo.label, demo.href),
                ],
              ]),
            ],
          ),
          ProjectCard(
            title: 'Flutteristas Conference 2025',
            href: SiteLinks.flutteristas,
            description:
                'As the Lead Project Manager, I oversaw a group of 30 women and non-binary Flutter enthusiasts in producing a global virtual conference showcasing talks from the Flutterista community.',
            children: [br()],
          ),
          const ProjectCard(
            title: 'SlowGen',
            href: SiteLinks.github,
            description:
                'SlowGen is my coding handle, and the name behind all of my side projects and independent developer work.',
          ),
          const ProjectCard(
            title: 'Work History',
            href: SiteLinks.linkedIn,
            description:
                'With a storied career spanning early web development, NYC hospitality, and modern startups. I have earned expertise in creating niche, greenfield applications solving complex and interesting business problems.',
          ),
          const ProjectCard(
            title: 'The Dandy Warhols',
            href: SiteLinks.dandyWarhols,
            description:
                'After nearly two years of hosting a fan site on a university student server, we became "official" and my first commercial site was born. Thanks to the archives, you can see it here!',
          ),
        ]),
      ],
    );
  }

  Component _smallLink(String label, String href) => a(
    href: href,
    target: .blank,
    classes: 'body-text',
    attributes: {'rel': 'noreferrer'},
    [.text(label)],
  );

  @css
  static List<StyleRule> get styles => projectsPageStyles;
}
