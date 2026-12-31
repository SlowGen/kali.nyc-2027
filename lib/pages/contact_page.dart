import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/content_panel.dart';
import 'package:kali2027/components/material_icon.dart';
import 'package:kali2027/constants/routes.dart';
import 'package:kali2027/constants/site.dart';
import 'package:kali2027/pages/contact_page.style.dart';

/// Email, profile and speaking links.
class ContactPage extends StatelessComponent {
  /// Creates the Contact page.
  const ContactPage({super.key});

  static const _links = [
    (href: SiteLinks.email, label: 'Email', icon: MaterialIcon.mail),
    (href: SiteLinks.github, label: 'GitHub', icon: MaterialIcon.code),
    (href: SiteLinks.linkedIn, label: 'LinkedIn', icon: MaterialIcon.description),
  ];

  @override
  Component build(BuildContext context) {
    return ContentPanel(
      route: AppRoutes.contact,
      title: 'Get in touch!',
      classes: 'contact-page',
      children: [
        div(classes: 'contact-icons', [
          for (final link in _links)
            a(
              href: link.href,
              target: .blank,
              attributes: {'rel': 'noopener', 'aria-label': link.label},
              [MaterialIcon(link.icon)],
            ),
        ]),
        p(classes: 'contact-speaking', [
          a(
            href: SiteLinks.sessionize,
            target: .blank,
            attributes: {'rel': 'noopener'},
            [.text('Speaking Engagements')],
          ),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => contactPageStyles;
}
