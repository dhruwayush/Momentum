import XCTest

@testable import Runner

class DailyReminderTests: XCTestCase {
  private var calendar = Calendar(identifier: .gregorian)

  override func setUp() {
    calendar.timeZone = TimeZone(identifier: "America/New_York")!
  }

  private func date(_ day: Int, _ hour: Int, _ minute: Int = 0, month: Int = 3) -> Date {
    calendar.date(
      from: DateComponents(year: 2026, month: month, day: day, hour: hour, minute: minute))!
  }

  private func days(_ now: Date, lastStart: Date? = nil) -> [Int] {
    DailyReminder.times(minutes: 9 * 60 + 30, now: now, lastStart: lastStart, calendar: calendar)
      .map { $0.day! }
  }

  func testFirstReminderIsTodayIfThereIsStillTime() {
    XCTAssertEqual(days(date(10, 9, 29)).prefix(3), [10, 11, 12])
  }

  func testFirstReminderIsTomorrowOnceTheTimeHasPassed() {
    XCTAssertEqual(days(date(10, 9, 30)).first, 11)
  }

  func testTodayIsSkippedAfterAStart() {
    XCTAssertEqual(days(date(10, 8), lastStart: date(10, 7)).first, 11)
    XCTAssertEqual(days(date(10, 8), lastStart: date(9, 23)).first, 10)
  }

  func testOneADayAtTheSameTimeWhenTheClocksChange() {
    // The clocks go forward on 8 March.
    let times = DailyReminder.times(
      minutes: 9 * 60 + 30, now: date(6, 23, 59), lastStart: nil, calendar: calendar)
    XCTAssertEqual(times.prefix(4).map { $0.day! }, [7, 8, 9, 10])
    XCTAssertEqual(times.count, DailyReminder.days)
    XCTAssertEqual(Set(times.map { "\($0.month!)-\($0.day!)" }).count, times.count)
    XCTAssertTrue(times.allSatisfy { $0.hour == 9 && $0.minute == 30 })
  }

  func testRemindersLeaveRoomForTheTimer() {
    XCTAssertLessThan(DailyReminder.days, 64)
  }
}

class RecentTasksTests: XCTestCase {
  func testTasksSurviveTheTripThroughTheirAddress() {
    for task in ["Going out", "Call mum & dad? 50% #1 + more/less", "घर साफ करना", "🧹"] {
      XCTAssertEqual(RecentTasks.task(from: RecentTasks.url(for: task)), task)
    }
  }

  func testOtherAddressesAreIgnored() {
    for url in ["momentum://task", "momentum://task?name=%20", "momentum://other?name=x", "https://task?name=x"] {
      XCTAssertNil(RecentTasks.task(from: URL(string: url)!), url)
    }
  }

  func testLongNamesAreCut() {
    let url = RecentTasks.url(for: String(repeating: "a", count: 5000))
    XCTAssertEqual(RecentTasks.task(from: url)?.count, 200)
  }

  func testTheAppAndItsWidgetShareTheirTasks() {
    XCTAssertNotNil(
      FileManager.default.containerURL(
        forSecurityApplicationGroupIdentifier: "group.com.dhruwayush.momentum"))
  }
}

class ResourceTests: XCTestCase {
  func testTheSoundIsInTheApp() {
    XCTAssertNotNil(Bundle.main.url(forResource: "chime", withExtension: "wav"))
  }
}
