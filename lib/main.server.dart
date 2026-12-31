/// The entrypoint for the **server** environment.
///
/// The [main] method will only be executed on the server during pre-rendering.
/// To run code on the client, check the `main.client.dart` file.
library;

import 'package:jaspr/dom.dart';
// Server-specific Jaspr import.
import 'package:jaspr/server.dart';
import 'package:kali2027/app.dart';
import 'package:kali2027/constants/site.dart';
import 'package:kali2027/constants/theme.dart';
// This file is generated automatically by Jaspr, do not remove or edit.
import 'package:kali2027/main.server.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    Document(
      title: 'kali.nyc',
      lang: 'en',
      // Draws the page behind the phone's navigation bar.
      viewport: 'width=device-width, initial-scale=1.0, viewport-fit=cover',
      head: [
        link(href: '/favicon.ico', rel: 'icon', type: 'image/x-icon'),
        link(href: SiteImages.background, rel: 'preload', as: 'image'),
        // Font preloads are ignored without `crossorigin`.
        link(
          href: robotoUrl,
          rel: 'preload',
          as: 'font',
          type: 'font/woff2',
          attributes: {'crossorigin': ''},
        ),
      ],
      body: const App(),
    ),
  );
}
