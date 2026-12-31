import 'package:kali2027/constants/site.dart';

/// A project: its name, what it is, and where to see more.
typedef Project = ({String title, String description, List<({String label, String href})> links});

/// Everything on the Projects page, in display order.
const List<Project> projects = [
  (
    title: 'ChecksOnMe',
    description:
        'My company, founded in NYC in 2025, builds technology for nightlife. Our first product is Julep, which lets guests open a bar tab, close out and tip from their phone, and gives bars mobile payments without replacing their POS.',
    links: [
      (label: 'checkson.me', href: SiteLinks.checksOnMe),
      (label: 'Julep', href: SiteLinks.julep),
    ],
  ),
  (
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
  (
    title: 'Flutteristas Conference 2025',
    description:
        'As the Lead Project Manager, I oversaw a group of 30 women and non-binary Flutter enthusiasts in producing a global virtual conference showcasing talks from the Flutterista community.',
    links: [
      (label: 'Conference site', href: SiteLinks.flutteristas),
    ],
  ),
  (
    title: 'SlowGen',
    description:
        'SlowGen is my coding handle, and the name behind all of my side projects and independent developer work.',
    links: [
      (label: 'GitHub', href: SiteLinks.github),
    ],
  ),
  (
    title: 'Work History',
    description:
        'With a storied career spanning early web development, NYC hospitality, and modern startups. I have earned expertise in creating niche, greenfield applications solving complex and interesting business problems.',
    links: [
      (label: 'LinkedIn', href: SiteLinks.linkedIn),
    ],
  ),
  (
    title: 'The Dandy Warhols',
    description:
        'After nearly two years of hosting a fan site on a university student server, we became "official" and my first commercial site was born. Thanks to the archives, you can see it here!',
    links: [
      (label: 'See the 1999 site', href: SiteLinks.dandyWarhols),
    ],
  ),
];
