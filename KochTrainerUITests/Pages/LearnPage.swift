import XCTest

/// Page object for the Learn (home) screen.
/// Provides navigation to training modes and access to home screen elements.
final class LearnPage: BasePage {

    // MARK: Lifecycle

    init(app: XCUIApplication) {
        self.app = app
    }

    // MARK: Internal

    let app: XCUIApplication

    // MARK: - Element Accessors

    var view: XCUIElement {
        element(id: "learn-view")
    }

    var earTrainingButton: XCUIElement {
        button(id: "learn-ear-training-start-button")
    }

    var receiveTrainingButton: XCUIElement {
        button(id: "learn-receive-training-start-button")
    }

    var sendTrainingButton: XCUIElement {
        button(id: "learn-send-training-start-button")
    }

    // MARK: - Wait Helpers

    /// Wait for Learn page to load.
    @discardableResult
    func waitForPage(timeout: TimeInterval = 5) -> Self {
        _ = view.waitForExistence(timeout: timeout)
        return self
    }

    // MARK: - Navigation Actions

    /// Navigate to Ear Training.
    @discardableResult
    func goToEarTraining() -> EarTrainingPage {
        _ = earTrainingButton.waitForExistence(timeout: 5)
        earTrainingButton.tap()
        return EarTrainingPage(app: app)
    }

    /// Navigate to Receive Training.
    @discardableResult
    func goToReceiveTraining() -> ReceiveTrainingPage {
        _ = receiveTrainingButton.waitForExistence(timeout: 5)
        receiveTrainingButton.tap()
        return ReceiveTrainingPage(app: app)
    }

    /// Navigate to Send Training.
    @discardableResult
    func goToSendTraining() -> SendTrainingPage {
        _ = sendTrainingButton.waitForExistence(timeout: 5)
        sendTrainingButton.tap()
        return SendTrainingPage(app: app)
    }

    // MARK: - Assertions

    /// Assert Learn page is displayed.
    func assertDisplayed() {
        assertExists(id: "learn-view", message: "Learn view should be displayed")
    }
}
