import 'package:jaspr/dom.dart';

/// Styles for the typewriter's blinking cursor.
List<StyleRule> get typewriterStyles => [
  css.keyframes('typewriter-blink', {
    '0%, 100%': const Styles(opacity: 1),
    '50%': const Styles(opacity: 0),
  }),
  css('.typewriter').styles(whiteSpace: .noWrap),
  css('.typewriter-cursor').styles(
    margin: .only(left: 1.px),
    animation: Animation(name: 'typewriter-blink', duration: 1.seconds, count: double.infinity),
  ),
  css.media(MediaQuery.raw('(prefers-reduced-motion: reduce)'), [
    css('.typewriter-cursor').styles(raw: {'animation': 'none'}),
  ]),
];
