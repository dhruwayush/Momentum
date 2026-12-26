/// What the web version needs from the browser. Does nothing on a phone.
library;

export 'browser_stub.dart' if (dart.library.js_interop) 'browser_web.dart';
export 'install_place.dart';
