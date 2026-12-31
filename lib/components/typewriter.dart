import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:kali2027/components/typewriter.style.dart';
import 'package:universal_web/web.dart' as web;

/// Types and erases [phrases] in a loop.
///
/// The first phrase is pre-rendered, and stays put for visitors who prefer reduced motion.
@client
class Typewriter extends StatefulComponent {
  /// Creates a typewriter that loops through [phrases].
  const Typewriter({required this.phrases, super.key});

  /// The texts to type, in order.
  final List<String> phrases;

  @override
  State<Typewriter> createState() => _TypewriterState();

  @css
  static List<StyleRule> get styles => typewriterStyles;
}

class _TypewriterState extends State<Typewriter> {
  static const _typeDelay = Duration(milliseconds: 140);
  static const _eraseDelay = Duration(milliseconds: 60);
  static const _holdDelay = Duration(milliseconds: 1500);

  Timer? _timer;
  int _phrase = 0;
  late int _length = component.phrases.first.length;
  bool _erasing = true;

  @override
  void initState() {
    super.initState();
    if (kIsWeb && !web.window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      _timer = Timer(_holdDelay, _step);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _step() {
    setState(() {
      _length += _erasing ? -1 : 1;
      if (_length == 0) {
        _phrase = (_phrase + 1) % component.phrases.length;
        _erasing = false;
      }
    });
    final typed = !_erasing && _length == component.phrases[_phrase].length;
    if (typed) _erasing = true;
    _timer = Timer(
      typed
          ? _holdDelay
          : _erasing
          ? _eraseDelay
          : _typeDelay,
      _step,
    );
  }

  @override
  Component build(BuildContext context) {
    return p(classes: 'typewriter', [
      span(classes: 'visually-hidden', [.text(component.phrases.join(', '))]),
      span(
        attributes: {'aria-hidden': 'true'},
        [
          .text(component.phrases[_phrase].substring(0, _length)),
          span(classes: 'typewriter-cursor', [.text('|')]),
        ],
      ),
    ]);
  }
}
