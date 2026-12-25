/// Runs the app's own suggestion engine on the website's home page.
///
/// Compile it from the repository root after changing anything in lib/engine:
///   dart compile js -O2 --csp --no-source-maps -o website/public/engine.js website/engine.dart
library;

import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'package:momentum/engine/generator/starter_generator.dart';

void main() {
  final generator = StarterGenerator();

  Future<JSString> first(String task) async => (await generator.generate(task)).action.toJS;

  Future<JSString> another(String task, JSArray<JSString> seen) async {
    final steps = [for (final step in seen.toDart) step.toDart];
    return (await generator.another(task, seen: steps)).action.toJS;
  }

  Future<JSString> smaller(String task, String step) async =>
      (await generator.makeSmaller(currentAction: step, rawTask: task)).action.toJS;

  final engine = JSObject()
    ..['first'] = ((String task) => first(task).toJS).toJS
    ..['another'] = ((String task, JSArray<JSString> seen) => another(task, seen).toJS).toJS
    ..['smaller'] = ((String task, String step) => smaller(task, step).toJS).toJS
    ..['isSmallest'] = ((String step) => StarterGenerator.isSmallest(step)).toJS;
  globalContext['momentum'] = engine;
}
