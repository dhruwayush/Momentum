import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeWidgetProvider = Provider<HomeWidget>((ref) => const HomeWidget());

/// The widget on the phone's home screen (see RecentTasksWidget.kt and
/// RecentTasksWidget.swift).
class HomeWidget {
  static const channel = MethodChannel('momentum/widget');

  const HomeWidget();

  /// Shows [tasks] on the widget.
  Future<void> show(List<String> tasks) => _call('show', {'tasks': tasks});

  /// Calls [open] with each task tapped on the widget, including the one that
  /// opened the app.
  Future<void> listen(void Function(String task) open) async {
    channel.setMethodCallHandler((call) async {
      if (call.method == 'openTask') open(call.arguments as String);
    });
    final task = await _call<String>('launchTask');
    if (task != null) open(task);
  }

  void stopListening() => channel.setMethodCallHandler(null);

  Future<T?> _call<T>(String method, [Map<String, Object>? arguments]) async {
    try {
      return await channel.invokeMethod<T>(method, arguments);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}
