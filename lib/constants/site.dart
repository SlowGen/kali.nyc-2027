/// External URLs used across the site.
abstract final class SiteLinks {
  /// Contact email.
  static const email = 'mailto:info@kali.nyc';

  /// GitHub profile.
  static const github = 'https://github.com/slowgen';

  /// LinkedIn profile.
  static const linkedIn = 'https://www.linkedin.com/in/kali-nfn/';

  /// Speaker profile.
  static const sessionize = 'https://sessionize.com/kali/';

  /// FlutterCon USA talk recordings.
  static const flutterConTalks = 'https://www.youtube.com/playlist?list=PLsUxGwS800yXFNiS08rLEO1B2uoFEzs_f';

  /// Home of the Humpday Q&A livestream.
  static const humpdayQa = 'https://www.youtube.com/@FlutterCommunity';

  /// Browser extension demo code.
  static const bookmarksDemo = 'https://github.com/slowGen/bookmarks-demo';

  /// js_interop demo code.
  static const trexDemo = 'https://github.com/slowGen/trex';

  /// VS Code extension demo code.
  static const vsCodeDemo = 'https://github.com/SlowGen/ext_poc';

  /// Kali's company.
  static const checksOnMe = 'https://checkson.me';

  /// The first ChecksOnMe product.
  static const julep = 'https://www.gojulep.com';

  /// Flutteristas Conference 2025.
  static const flutteristas = 'https://flutteristas.org/flutteristas-conference/2025';

  /// Archived 1999 Dandy Warhols site.
  static const dandyWarhols = 'https://web.archive.org/web/19990504204259/http://www.dandywarhols.com/welcome2.html';
}

/// Paths to static images under `web/images/`.
abstract final class SiteImages {
  /// Full-page sunset background.
  static const background = '/images/background.jpg';

  /// A 32px copy of [background], embedded in every page to show while the full photo loads.
  static const backgroundPlaceholder =
      'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD/2wBDAA0JCgsKCA0LCgsODg0PEyAVExISEyccHhcgLikxMC4pLSwzOko+MzZGNywtQFdBRkxOUlNSMj5aYVpQYEpRUk//2wBDAQ4ODhMREyYVFSZPNS01T09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0//wAARCAAeACADASIAAhEBAxEB/8QAGQAAAgMBAAAAAAAAAAAAAAAAAwQBBQYC/8QAKBAAAgIBAwIEBwAAAAAAAAAAAQIAAxESITEEIgUGE1EVM0FCYZGh/8QAFgEBAQEAAAAAAAAAAAAAAAAAAwAE/8QAHBEAAgIDAQEAAAAAAAAAAAAAAQIAEQQhQQMy/9oADAMBAAIRAxEAPwA1KHHYfpHUBZVy444lclmV7SMDkQ1FoI2wTBHqCNTS+OwO436eM43ilxCncyTaqZA5PsYL5jbgmV3L4FRC7rKaWVbHOo8BRn9zj4z0tbEBmPv28TNN1B1B9CggY2gjfqrKlR+DjiEuOOmOcx+CaW7x+hSvonUMZJC/zeLDzIFZw1TuPtOQJQK25EFcd88xlUAVM7OWNmf/2Q==';

  /// Portrait on the About page.
  static const headshot = '/images/headshot.jpg';

  /// Slideshow photos, in display order.
  static const gallery = [
    '/images/gallery/turtlepond.jpg',
    '/images/gallery/bernie.jpg',
    '/images/gallery/dirty.jpg',
    '/images/gallery/east.jpg',
    '/images/gallery/gridmat.jpg',
    '/images/gallery/hubble.jpg',
    '/images/gallery/north.jpg',
    '/images/gallery/self.jpg',
    '/images/gallery/selfie.jpg',
    '/images/gallery/skylight.jpg',
    '/images/gallery/south.jpg',
    '/images/gallery/two.jpg',
    '/images/gallery/west.jpg',
    '/images/gallery/aliens.jpg',
  ];
}
