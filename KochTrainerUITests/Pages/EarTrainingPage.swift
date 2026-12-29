import XCTest

/// Page object for ear training UI tests.
/// Extends TrainingPage with dit/dah input and level display accessors.
/// Ear training plays a pattern and the user reproduces it with dit/dah buttons.
final class EarTrainingPage: TrainingPage, MorseInputPage {

    // MARK: - Ear Training Specific Elements

    /// Dit button for tapping short tones.
    var ditButton: XCUIElement {
        button(id: "send-dit-button")
    }

    /// Dah button for tapping long tones.
    var dahButton: XCUIElement {
        button(id: "send-dah-button")
    }

    // MARK: - Waiting for Audio

    /// Wait until input is accepted (buttons become active).
    @discardableResult
    func waitForInputReady(timeout: TimeInterval = 5) -> Self {
        // Wait for dit button to be hittable
        _ = ditButton.waitForExistence(timeout: timeout)
        return self
    }

    // MARK: - Combined Actions

    /// Reproduce a pattern after hearing it.
    /// Waits for input to be ready, then inputs the pattern.
    @discardableResult
    func reproducePattern(_ pattern: String, timeout: TimeInterval = 5) -> Self {
        _ = waitForInputReady(timeout: timeout)
        _ = inputPattern(pattern)
        return self
    }

    /// Wait for feedback to appear after pattern submission.
    @discardableResult
    func waitForFeedback(timeout: TimeInterval = 5) -> Self {
        // Wait until feedback appears rather than sleeping
        _ = feedbackCorrect.waitForExistence(timeout: timeout)
            || feedbackIncorrect.waitForExistence(timeout: 0.1)
        return self
    }
}
