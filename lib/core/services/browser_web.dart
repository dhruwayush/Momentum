import 'dart:js_interop';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'install_place.dart';

// The other half is in web/momentum.js.

@JS('momentum.onBack')
external set _onBack(JSFunction goBack);

@JS('momentum.installPlace')
external String? get _installPlace;

@JS('momentum.timerStarted')
external void browserTimerStarted();

@JS('momentum.timerStopped')
external void browserTimerStopped();

@JS('momentum.timerFinished')
external void browserTimerFinished();

/// Leaves the address bar alone. A reload then opens the app like a fresh
/// start, which carries on with a running timer.
void setUpBrowser() => setUrlStrategy(null);

InstallPlace? browserInstallPlace() => InstallPlace.values.asNameMap()[_installPlace];

/// Makes the browser's back button work like the one on Android. [goBack]
/// returns false when there is nothing left to go back to.
void onBrowserBack(Future<bool> Function() goBack) {
  _onBack = (() => goBack().then((handled) => handled.toJS).toJS).toJS;
}
