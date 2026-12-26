import AudioToolbox
import UIKit
import UserNotifications

/// Tells the user when the timer ends: with a sound if the app is open, or a
/// notification if the phone is locked, another app is open, or this one was
/// closed.
enum TimerAlarm {
  static let notificationId = "timer"
  private static let sound = "chime.wav"
  private static var endsAt = Date.distantPast

  private static let chime: SystemSoundID = {
    var id: SystemSoundID = 0
    if let url = Bundle.main.url(forResource: sound, withExtension: nil) {
      AudioServicesCreateSystemSoundID(url as CFURL, &id)
    }
    return id
  }()

  /// Keeps the screen on and sets the notification.
  static func start(endsAt: Date, taskName: String) {
    self.endsAt = endsAt
    UIApplication.shared.isIdleTimerDisabled = true
    DailyReminder.startedToday()

    let left = endsAt.timeIntervalSinceNow
    guard left > 0 else { return }
    let content = UNMutableNotificationContent()
    content.title = "Time’s up. You started!"
    content.body =
      taskName.isEmpty
      ? "Tap to stop here or keep going." : "\(taskName): tap to stop here or keep going."
    content.sound = UNNotificationSound(named: UNNotificationSoundName(sound))
    content.interruptionLevel = .timeSensitive
    Notifications.center.add(
      UNNotificationRequest(
        identifier: notificationId,
        content: content,
        trigger: UNTimeIntervalNotificationTrigger(timeInterval: left, repeats: false)))
  }

  static func stop() {
    UIApplication.shared.isIdleTimerDisabled = false
    // When the time has run out, the app stops its timer just before the
    // notification is due. The user may need it: the phone can be locked.
    if endsAt.timeIntervalSinceNow > 1 {
      Notifications.center.removePendingNotificationRequests(withIdentifiers: [notificationId])
    }
  }

  /// Plays the sound, unless the notification did or is about to.
  static func timeUp() {
    let isOpen = UIApplication.shared.applicationState != .background
    let isJustNow = endsAt.timeIntervalSinceNow > -3
    if isOpen && isJustNow { return play() }
    Notifications.center.getNotificationSettings { settings in
      if settings.authorizationStatus != .authorized { DispatchQueue.main.async(execute: play) }
    }
  }

  /// Also vibrates. Quiet in silent mode, like a notification.
  private static func play() {
    AudioServicesPlayAlertSound(chime)
  }
}
