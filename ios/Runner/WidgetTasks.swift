import Flutter
import UIKit
import WidgetKit

/// Gives the home screen widget its tasks, and opens the ones tapped on it.
enum WidgetTasks {
  private static var channel: FlutterMethodChannel?
  /// The task that opened the app, until the app asks for it.
  private static var launchTask: String?
  private static var isListening = false

  static func connect(_ channel: FlutterMethodChannel) {
    self.channel = channel
    isListening = false
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "show":
        show((call.arguments as? [String: Any])?["tasks"] as? [String] ?? [])
        result(nil)
      case "launchTask":
        isListening = true
        result(launchTask)
        launchTask = nil
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  static func open(_ contexts: Set<UIOpenURLContext>) {
    guard let task = contexts.lazy.compactMap({ RecentTasks.task(from: $0.url) }).first else {
      return
    }
    if isListening {
      channel?.invokeMethod("openTask", arguments: task)
    } else {
      launchTask = task
    }
  }

  private static func show(_ tasks: [String]) {
    guard tasks != RecentTasks.saved else { return }
    RecentTasks.saved = tasks
    WidgetCenter.shared.reloadAllTimelines()
  }
}
