import XCTest

/// Page object for the MorseQSO session screen.
/// Handles QSO session interaction including keying and completion.
final class MorseQSOPage: BasePage {

    // MARK: Lifecycle

    init(app: XCUIApplication) {
        self.app = app
    }

    // MARK: Internal

    let app: XCUIApplication

    // MARK: - Status Bar Elements

    var statusBar: XCUIElement {
        element(id: "qso-status-bar")
    }

    var endButton: XCUIElement {
        button(id: "qso-end-button")
    }

    // MARK: - Input Area Elements

    var inputArea: XCUIElement {
        element(id: "qso-input-area")
    }

    var ditButton: XCUIElement {
        button(id: "qso-dit-button")
    }

    var dahButton: XCUIElement {
        button(id: "qso-dah-button")
    }

    // MARK: - Completed View Elements

    var completedView: XCUIElement {
        element(id: "qso-completed-view")
    }

    var doneButton: XCUIElement {
        button(id: "qso-done-button")
    }

    // MARK: - State Detection

    /// Check if session is completed.
    var isCompleted: Bool {
        completedView.exists || doneButton.exists
    }

    // MARK: - Wait Helpers

    /// Wait for the session to start.
    @discardableResult
    func waitForSession(timeout: TimeInterval = 10) -> Self {
        _ = statusBar.waitForExistence(timeout: timeout)
        return self
    }

    /// Wait for user turn to begin.
    @discardableResult
    func waitForUserTurn(timeout: TimeInterval = 30) -> Self {
        // Wait for either the input area or keying view to appear
        let predicate = NSPredicate(format: "exists == true")
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: inputArea)
        _ = XCTWaiter.wait(for: [expectation], timeout: timeout)
        return self
    }

    // MARK: - Input Actions

    /// Tap the dit button.
    @discardableResult
    func tapDit() -> Self {
        _ = ditButton.waitForExistence(timeout: 3)
        ditButton.tap()
        return self
    }

    /// Tap the dah button.
    @discardableResult
    func tapDah() -> Self {
        _ = dahButton.waitForExistence(timeout: 3)
        dahButton.tap()
        return self
    }

    /// End the QSO session early.
    @discardableResult
    func endSession() -> Self {
        if endButton.waitForExistence(timeout: 2) {
            endButton.tap()
        }
        return self
    }

    // MARK: - Assertions

    /// Assert session has started.
    func assertSessionStarted() {
        XCTAssertTrue(statusBar.exists, "Status bar should be visible")
    }

    /// Assert dit/dah buttons are visible.
    func assertInputButtonsVisible() {
        XCTAssertTrue(ditButton.exists, "Dit button should be visible")
        XCTAssertTrue(dahButton.exists, "Dah button should be visible")
    }
}
