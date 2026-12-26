import UserNotifications

enum Notifications {
  static let center = UNUserNotificationCenter.current()

  /// Whether notifications are allowed. iOS only asks the user the first time.
  static func ask(_ done: @escaping (Bool) -> Void) {
    center.requestAuthorization(options: [.alert, .sound]) { allowed, _ in
      DispatchQueue.main.async { done(allowed) }
    }
  }

  static func dismissDelivered() {
    center.removeAllDeliveredNotifications()
  }
}
