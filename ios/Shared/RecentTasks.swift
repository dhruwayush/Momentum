import Foundation

/// What the app and its widget share.
enum RecentTasks {
  private static let key = "tasks"
  private static let maxLength = 200
  private static let defaults = UserDefaults(suiteName: "group.com.dhruwayush.momentum")

  /// Newest first.
  static var saved: [String] {
    get { defaults?.stringArray(forKey: key) ?? [] }
    set { defaults?.set(newValue, forKey: key) }
  }

  /// Opens the app on the first step for `task`.
  static func url(for task: String) -> URL {
    var url = URLComponents()
    url.scheme = "momentum"
    url.host = "task"
    url.queryItems = [URLQueryItem(name: "name", value: task)]
    return url.url!
  }

  static func task(from url: URL) -> String? {
    guard url.scheme == "momentum", url.host == "task" else { return nil }
    let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems
    let name = items?.first { $0.name == "name" }?.value?
      .trimmingCharacters(in: .whitespacesAndNewlines)
    guard let name, !name.isEmpty else { return nil }
    return String(name.prefix(maxLength))
  }
}
