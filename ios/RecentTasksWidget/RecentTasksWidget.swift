import SwiftUI
import WidgetKit

/// Home screen widget: opens the app, or a recent task on its first step.
@main
struct RecentTasksWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "RecentTasks", provider: Provider()) { entry in
      RecentTasksView(tasks: entry.tasks)
    }
    .configurationDisplayName("Recent tasks")
    .description("Start a recent task from your home screen.")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

struct Entry: TimelineEntry {
  let date: Date
  let tasks: [String]
}

struct Provider: TimelineProvider {
  func placeholder(in context: Context) -> Entry {
    Entry(date: Date(), tasks: ["Going out", "My essay"])
  }

  func getSnapshot(in context: Context, completion: @escaping (Entry) -> Void) {
    let tasks = RecentTasks.saved
    completion(
      tasks.isEmpty && context.isPreview
        ? placeholder(in: context) : Entry(date: Date(), tasks: tasks))
  }

  /// The app asks for a new one when the tasks change.
  func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> Void) {
    completion(Timeline(entries: [Entry(date: Date(), tasks: RecentTasks.saved)], policy: .never))
  }
}

struct RecentTasksView: View {
  @Environment(\.widgetFamily) private var family
  let tasks: [String]

  private static let background = Color(red: 12 / 255, green: 10 / 255, blue: 9 / 255)
  private static let row = Color(red: 41 / 255, green: 37 / 255, blue: 36 / 255)
  private static let accent = Color(red: 249 / 255, green: 115 / 255, blue: 22 / 255)

  var body: some View {
    // The small size is one button, so it shows and opens the latest task only.
    let isSmall = family == .systemSmall
    let shown = Array(tasks.prefix(isSmall ? 1 : 3))

    let content = VStack(alignment: .leading, spacing: 6) {
      Text("What are you avoiding?")
        .font(.system(size: isSmall ? 17 : 15, weight: .bold))
        .foregroundColor(.white)
        .lineLimit(isSmall ? 3 : 1)
        .minimumScaleFactor(0.8)
      Spacer(minLength: 0)
      if shown.isEmpty {
        Text("Tap to start")
          .font(.system(size: 14, weight: .semibold))
          .foregroundColor(Self.accent)
      }
      ForEach(Array(shown.enumerated()), id: \.offset) { _, task in
        if isSmall {
          label(task)
        } else {
          Link(destination: RecentTasks.url(for: task)) { label(task) }
        }
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    .widgetURL(isSmall ? shown.first.map(RecentTasks.url) : nil)

    if #available(iOSApplicationExtension 17.0, *) {
      content.containerBackground(Self.background, for: .widget)
    } else {
      content.padding().background(Self.background)
    }
  }

  private func label(_ task: String) -> some View {
    Text(task)
      .font(.system(size: 14, weight: .semibold))
      .foregroundColor(.white)
      .lineLimit(1)
      .padding(.horizontal, 10)
      .padding(.vertical, 6)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(Self.row)
      .clipShape(RoundedRectangle(cornerRadius: 9))
  }
}
