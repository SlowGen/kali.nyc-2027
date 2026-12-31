import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/content_panel.dart';
import 'package:kali2027/components/project_entry.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/constants/site.dart';
import 'package:kali2027/pages/projects_page.style.dart';

/// Company, talks, community work and work history.
class ProjectsPage extends StatelessComponent {
  /// Creates the Projects page.
  const ProjectsPage({super.key});

  @override
  Component build(BuildContext context) {
    return const ContentPanel(
      route: AppRoutes.projects,
      title: 'Projects...',
      classes: 'projects-page',
      children: [
        div(classes: 'projects-content', [
          ProjectEntry(
            title: 'ChecksOnMe',
            description:
                'My company, founded in NYC in 2025, builds technology for nightlife. Our first product is Julep, which lets guests open a bar tab, close out and tip from their phone, and gives bars mobile payments without replacing their POS.',
            links: [
              (label: 'checkson.me', href: SiteLinks.checksOnMe),
              (label: 'Julep', href: SiteLinks.julep),
            ],
          ),
          ProjectEntry(
            title: 'FlutterCon USA Speaker',
            description:
                'As a frequent speaker at FlutterCon, I have established subject matter expertise with Flutter Web, particularly in the usage of js_interop and creating browser and VS Code extensions. Be sure to see the demo code in my Github.',
            links: [
              (label: 'Watch my talks', href: SiteLinks.flutterConTalks),
              (label: 'Browser Extension Demo', href: SiteLinks.bookmarksDemo),
              (label: 'js_interop Demo', href: SiteLinks.trexDemo),
              (label: 'VS Code Extension Demo', href: SiteLinks.vsCodeDemo),
            ],
          ),
          ProjectEntry(
            title: 'Flutteristas Conference 2025',
            description:
                'As the Lead Project Manager, I oversaw a group of 30 women and non-binary Flutter enthusiasts in producing a global virtual conference showcasing talks from the Flutterista community.',
            links: [
              (label: 'Conference site', href: SiteLinks.flutteristas),
            ],
          ),
          ProjectEntry(
            title: 'SlowGen',
            description:
                'SlowGen is my coding handle, and the name behind all of my side projects and independent developer work.',
            links: [
              (label: 'GitHub', href: SiteLinks.github),
            ],
          ),
          ProjectEntry(
            title: 'Work History',
            description:
                'With a storied career spanning early web development, NYC hospitality, and modern startups. I have earned expertise in creating niche, greenfield applications solving complex and interesting business problems.',
            links: [
              (label: 'LinkedIn', href: SiteLinks.linkedIn),
            ],
          ),
          ProjectEntry(
            title: 'The Dandy Warhols',
            description:
                'After nearly two years of hosting a fan site on a university student server, we became "official" and my first commercial site was born. Thanks to the archives, you can see it here!',
            links: [
              (label: 'See the 1999 site', href: SiteLinks.dandyWarhols),
            ],
          ),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => projectsPageStyles;
}
