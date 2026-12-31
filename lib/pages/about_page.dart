import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/content_panel.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/constants/site.dart';
import 'package:kali2027/pages/about_page.style.dart';

/// Bio and headshot.
class AboutPage extends StatelessComponent {
  /// Creates the About page.
  const AboutPage({super.key});

  static const _bio = [
    "Originally from Oregon, my passion for technology led me on a journey that began as a webmaster for The Dandy Warhols. My career path took a turn into NYC's hospitality scene, but my heart always belonged to tech. After many years of dedicated service, I knew it was time to get back to coding.",
    "This journey eventually led me to Flutter, a technology that I've been a devoted advocate for since 2020. My work goes beyond standard cross-platform development and I've become the 'go-to' person for creating browser extensions and navigating the complexities of js_interop. My commitment to the community is also a huge part of my story, as a proud Flutterista I have served as the Program Manager for the Flutteristas Conference 2025 and also had the privilege of sharing my expertise through speaking FlutterCon USA.",
    "My path is a testament to the power of a relentless pursuit of knowledge. I'm excited to continue building innovative solutions and contributing to the vibrant Flutter ecosystem.",
  ];

  @override
  Component build(BuildContext context) {
    return ContentPanel(
      route: AppRoutes.about,
      title: 'About Me...',
      children: [
        div(classes: 'about-content', [
          div(classes: 'about-text', [
            for (final paragraph in _bio) p(classes: 'body-text', [.text(paragraph)]),
          ]),
          div(classes: 'about-photo', [
            img(src: SiteImages.headshot, alt: 'headshot', width: 200, height: 300),
          ]),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => aboutPageStyles;
}
