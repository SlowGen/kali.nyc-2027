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
// This file is generated automatically by Jaspr, do not remove or edit.
import 'package:kali2027/main.server.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    Document(
      title: 'kali.nyc',
      lang: 'en',
      head: [
        link(href: '/favicon.ico', rel: 'icon', type: 'image/x-icon'),
        link(href: SiteImages.background, rel: 'preload', as: 'image'),
      ],
      body: const App(),
    ),
  );
}
