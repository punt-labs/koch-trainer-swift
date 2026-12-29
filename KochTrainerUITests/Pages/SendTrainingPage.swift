import XCTest

/// Page object for send training UI tests.
/// Extends TrainingPage with dit/dah button accessors, pattern display, and keyboard input.
final class SendTrainingPage: TrainingPage, MorseInputPage {

    // MARK: - Send-Specific Elements

    /// Dit button for tapping short tones.
    var ditButton: XCUIElement {
        button(id: "send-dit-button")
    }

    /// Dah button for tapping long tones.
    var dahButton: XCUIElement {
        button(id: "send-dah-button")
    }

    /// Keyboard hint text.
    var keyboardHint: XCUIElement {
        staticText(id: "send-keyboard-hint")
    }

    // MARK: - Combined Actions

    /// Wait for feedback to appear after pattern submission.
    @discardableResult
    func waitForFeedback(timeout: TimeInterval = 5) -> Self {
        // Wait until feedback appears rather than sleeping
        _ = feedbackCorrect.waitForExistence(timeout: timeout)
            || feedbackIncorrect.waitForExistence(timeout: 0.1)
        return self
    }
}
