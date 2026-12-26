import XCTest

/// Uses the real app on a simulated iPhone, notifications and widget included.
class RunnerUITests: XCTestCase {
  private let app = XCUIApplication()
  private let phone = XCUIApplication(bundleIdentifier: "com.apple.springboard")

  override func setUp() {
    continueAfterFailure = false
  }

  /// The onboarding, a timer that ends while another screen is open, and its
  /// notification.
  func test1TimerTellsYouWhenItEnds() {
    app.launch()
    XCTAssertTrue(find("Say what you're avoiding").waitForExistence(timeout: 60))
    picture("onboarding")
    find("Skip").tap()
    XCTAssertTrue(find("JUST START").waitForExistence(timeout: 10))
    picture("home")
    XCTAssertFalse(find("Keep Momentum on your phone").exists)
    find("Clean").tap()
    find("1 min").tap()
    find("JUST START").tap()
    XCTAssertTrue(find("START 1 MIN").waitForExistence(timeout: 10))
    picture("step")
    find("START 1 MIN").tap()

    let allow = phone.alerts.buttons["Allow"]
    XCTAssertTrue(allow.waitForExistence(timeout: 10))
    picture("permission")
    allow.tap()
    XCTAssertTrue(find("TIME LEFT").waitForExistence(timeout: 10))
    picture("timer")

    XCUIDevice.shared.press(.home)
    let notification = phone.descendants(matching: .any)
      .matching(NSPredicate(format: "label CONTAINS 'You started!'")).firstMatch
    XCTAssertTrue(notification.waitForExistence(timeout: 90))
    picture("notification")
    notification.tap()
    XCTAssertTrue(find("The hardest part is already behind you.").waitForExistence(timeout: 20))
    picture("done")
  }

  func test2ReminderCanBeTurnedOn() {
    app.launch()
    XCTAssertTrue(find("Stats and history").waitForExistence(timeout: 60))
    find("Stats and history").tap()
    let toggle = app.switches.firstMatch
    for _ in 0..<6 where !(toggle.exists && toggle.isHittable) { app.swipeUp() }
    XCTAssertTrue(toggle.waitForExistence(timeout: 5))
    toggle.tap()
    XCTAssertTrue(find("OK").waitForExistence(timeout: 10))
    picture("reminder time")
    find("OK").tap()
    XCTAssertTrue(find("Every day at").waitForExistence(timeout: 10))
    picture("reminder on")
  }

  /// The address behind each task on the widget, with the app closed and open.
  func test3WidgetTasksOpenTheirFirstStep() {
    app.terminate()
    app.open(URL(string: "momentum://task?name=Going%20out")!)
    XCTAssertTrue(find("Put on your shoes.").waitForExistence(timeout: 60))
    app.open(URL(string: "momentum://task?name=Gym")!)
    XCTAssertTrue(find("Pack your gym bag.").waitForExistence(timeout: 20))
    picture("widget task")
  }

  func test4WidgetShowsRecentTasks() throws {
    XCUIDevice.shared.press(.home)
    XCUIDevice.shared.press(.home)
    phone.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.62)).press(forDuration: 2)
    picture("widget 1")
    let edit = phone.buttons["Edit"]
    XCTAssertTrue(edit.waitForExistence(timeout: 10))
    edit.tap()
    let add = phone.buttons["Add Widget"]
    XCTAssertTrue(add.waitForExistence(timeout: 10))
    add.tap()
    let search = phone.searchFields.firstMatch
    XCTAssertTrue(search.waitForExistence(timeout: 20))
    search.tap()
    search.typeText("Momentum")
    sleep(3)
    picture("widget 2")
    let result = phone.descendants(matching: .any)
      .matching(NSPredicate(format: "label BEGINSWITH 'Momentum'")).allElementsBoundByIndex
      .last { $0.isHittable }
    try XCTUnwrap(result).tap()
    sleep(3)
    phone.swipeLeft()
    sleep(2)
    picture("widget 3")
    phone.buttons.matching(NSPredicate(format: "label CONTAINS 'Add Widget'")).firstMatch.tap()
    sleep(2)
    XCUIDevice.shared.press(.home)
    sleep(3)
    picture("widget 4")
    let task = phone.descendants(matching: .any)
      .matching(NSPredicate(format: "label CONTAINS 'Clear desk clutter'")).firstMatch
    XCTAssertTrue(task.waitForExistence(timeout: 20))
    task.tap()
    XCTAssertTrue(find("START 2 MIN").waitForExistence(timeout: 60))
    picture("widget 5")
  }

  private func find(_ text: String) -> XCUIElement {
    app.descendants(matching: .any)
      .matching(NSPredicate(format: "label CONTAINS %@", text)).firstMatch
  }

  private func picture(_ name: String) {
    let picture = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
    picture.name = name
    picture.lifetime = .keepAlways
    add(picture)
  }
}
