import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/material_icon.dart';
import 'package:kali2027/components/project_card.dart';
import 'package:kali2027/components/project_carousel.style.dart';
import 'package:kali2027/constants/projects.dart';
import 'package:universal_web/web.dart' as web;

/// Horizontal slider of [projects].
///
/// The track is a native scroll-snap container, so swiping and scrolling work without JavaScript;
/// the arrows and dots scroll it.
@client
class ProjectCarousel extends StatefulComponent {
  /// Creates the project slider.
  const ProjectCarousel({super.key});

  @override
  State<ProjectCarousel> createState() => _ProjectCarouselState();

  @css
  static List<StyleRule> get styles => projectCarouselStyles;
}

class _ProjectCarouselState extends State<ProjectCarousel> {
  final GlobalNodeKey<web.HTMLElement> _track = GlobalNodeKey();
  int _current = 0;

  /// Scroll distance between neighboring slides.
  double _step(web.HTMLElement track) => (track.scrollWidth - track.clientWidth) / (projects.length - 1);

  void _onScroll() {
    final track = _track.currentNode;
    if (track == null) return;
    final index = (track.scrollLeft / _step(track)).round().clamp(0, projects.length - 1);
    if (index != _current) setState(() => _current = index);
  }

  void _goTo(int index) {
    final track = _track.currentNode;
    if (track == null) return;
    track.scrollLeft = _step(track) * index;
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'project-carousel', [
      div(
        key: _track,
        classes: 'project-track',
        attributes: {'role': 'region', 'aria-label': 'Projects', 'tabindex': '0'},
        events: {'scroll': (_) => _onScroll()},
        [
          for (final (i, project) in projects.indexed) ProjectCard(project, isCurrent: i == _current),
        ],
      ),
      div(classes: 'project-controls', [
        button(
          type: .button,
          disabled: _current == 0,
          onClick: () => _goTo(_current - 1),
          attributes: {'aria-label': 'Previous project'},
          [const MaterialIcon(MaterialIcon.chevronLeft)],
        ),
        for (final (i, project) in projects.indexed)
          button(
            classes: 'project-dot',
            type: .button,
            onClick: () => _goTo(i),
            attributes: {'aria-label': project.title, if (i == _current) 'aria-current': 'true'},
            [],
          ),
        button(
          type: .button,
          disabled: _current == projects.length - 1,
          onClick: () => _goTo(_current + 1),
          attributes: {'aria-label': 'Next project'},
          [const MaterialIcon(MaterialIcon.chevronRight)],
        ),
      ]),
    ]);
  }
}
