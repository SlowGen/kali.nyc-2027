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

  @override
  Component build(BuildContext context) {
    return ContentPanel(
      route: AppRoutes.about,
      title: 'About Me...',
      children: [
        div(classes: 'about-content', [
          div(classes: 'about-text', [
            p(classes: 'body-text', [
              .text(
                "Originally from Oregon, my passion for technology led me on a journey that began as a webmaster for The Dandy Warhols. My career path took a turn into NYC's hospitality scene, but my heart always belonged to tech. After many years of dedicated service, I knew it was time to get back to coding.",
              ),
            ]),
            p(classes: 'body-text', [
              .text(
                "This journey eventually led me to Flutter, a technology that I've been a devoted advocate for since 2020. My work goes beyond standard cross-platform development and I became the 'go-to' person for creating browser extensions and navigating the complexities of js_interop. My commitment to the community is also a huge part of my story: as a proud Flutterista, I was Program Manager for the Flutteristas Conference 2025. I have ",
              ),
              _link('spoken at FlutterCon USA', SiteLinks.flutterConTalks),
              .text(" several times and am on the Program Committee, and I'm a frequent guest on "),
              _link('Humpday Q&A', SiteLinks.humpdayQa),
              .text(', a Flutter community livestream.'),
            ]),
            p(classes: 'body-text', [
              .text('In 2025, I started my own company, '),
              _link('ChecksOnMe', SiteLinks.checksOnMe),
              .text(
                ', building technology for nightlife. It brings the two halves of my career together: my years in hospitality and my love of tech.',
              ),
            ]),
            p(classes: 'body-text', [
              .text(
                "I love hard, niche problems and the people who solve them together. If you're building something interesting with Flutter, come say hi.",
              ),
            ]),
          ]),
          div(classes: 'about-photo', [
            img(src: SiteImages.headshot, alt: 'headshot', width: 200, height: 300),
          ]),
        ]),
      ],
    );
  }

  Component _link(String label, String href) =>
      a(href: href, target: .blank, attributes: {'rel': 'noopener'}, [.text(label)]);

  @css
  static List<StyleRule> get styles => aboutPageStyles;
}
