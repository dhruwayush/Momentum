import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let messenger = engineBridge.applicationRegistrar.messenger()

    // Called from lib/core/services/timer_alerts.dart
    FlutterMethodChannel(name: "momentum/timer", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        let arguments = call.arguments as? [String: Any]
        switch call.method {
        case "askToNotify":
          Notifications.ask { _ in result(nil) }
        case "started":
          if let endsAt = arguments?["endsAt"] as? NSNumber {
            TimerAlarm.start(
              endsAt: Date(timeIntervalSince1970: endsAt.doubleValue / 1000),
              taskName: arguments?["taskName"] as? String ?? "")
          }
          result(nil)
        case "stopped":
          TimerAlarm.stop()
          result(nil)
        case "finished":
          TimerAlarm.timeUp()
          result(nil)
        default:
          result(FlutterMethodNotImplemented)
        }
      }

    // Called from lib/core/services/daily_reminder.dart
    FlutterMethodChannel(name: "momentum/reminder", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        switch call.method {
        case "turnOn":
          let minutes = (call.arguments as? [String: Any])?["minutes"] as? Int
          Notifications.ask { allowed in
            if allowed { DailyReminder.set(minutes: minutes) }
            result(allowed)
          }
        case "turnOff":
          DailyReminder.set(minutes: nil)
          result(nil)
        default:
          result(FlutterMethodNotImplemented)
        }
      }

    // Called from lib/core/services/home_widget.dart
    WidgetTasks.connect(FlutterMethodChannel(name: "momentum/widget", binaryMessenger: messenger))
  }

  /// A notification that arrives while the app is open. The app already shows
  /// and plays the end of the timer.
  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    let isTimer = notification.request.identifier == TimerAlarm.notificationId
    completionHandler(isTimer ? [] : [.banner, .sound])
  }
}
