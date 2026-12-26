import Foundation
import UserNotifications

/// One optional reminder a day. It is skipped on days with a start.
///
/// iOS cannot decide at the last moment whether to show a notification, so each
/// day gets its own, and a start takes away today's. They are renewed whenever
/// the app is opened. Someone who does not open it for 60 days hears no more.
enum DailyReminder {
  /// iOS keeps at most 64 notifications, and the timer needs one.
  static let days = 60
  private static let minutesKey = "momentum.reminder.minutes"
  private static let lastStartKey = "momentum.reminder.lastStart"
  private static let ids = (0..<days).map { "reminder-\($0)" }
  private static let defaults = UserDefaults.standard

  /// Turns the reminder on for `minutes` after midnight, or off if nil.
  static func set(minutes: Int?) {
    if let minutes {
      defaults.set(minutes, forKey: minutesKey)
    } else {
      defaults.removeObject(forKey: minutesKey)
    }
    schedule()
  }

  static func startedToday() {
    defaults.set(Date(), forKey: lastStartKey)
    schedule()
  }

  /// Sets the coming reminders. Safe to call at any time.
  static func schedule() {
    Notifications.center.removePendingNotificationRequests(withIdentifiers: ids)
    guard let minutes = defaults.object(forKey: minutesKey) as? Int else { return }

    let content = UNMutableNotificationContent()
    content.title = "What are you avoiding?"
    content.body = "Two minutes is enough to start."
    content.sound = .default
    let times = times(
      minutes: minutes, now: Date(), lastStart: defaults.object(forKey: lastStartKey) as? Date)
    for (id, time) in zip(ids, times) {
      Notifications.center.add(
        UNNotificationRequest(
          identifier: id,
          content: content,
          trigger: UNCalendarNotificationTrigger(dateMatching: time, repeats: false)))
    }
  }

  /// The next reminders, in the phone's own time wherever it is by then.
  static func times(
    minutes: Int, now: Date, lastStart: Date?, calendar: Calendar = .current
  ) -> [DateComponents] {
    let today = calendar.dateComponents([.hour, .minute], from: now)
    let isPast = today.hour! * 60 + today.minute! >= minutes
    let hasStarted = lastStart.map { calendar.isDate($0, inSameDayAs: now) } ?? false
    let first = isPast || hasStarted ? 1 : 0
    return (first..<first + days).map { day in
      let date = calendar.date(byAdding: .day, value: day, to: now)!
      var time = calendar.dateComponents([.year, .month, .day], from: date)
      time.hour = minutes / 60
      time.minute = minutes % 60
      return time
    }
  }
}
