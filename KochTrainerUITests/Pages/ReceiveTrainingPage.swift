import XCTest

/// Page object for receive training UI tests.
/// Extends TrainingPage with keyboard input simulation and feedback verification.
final class ReceiveTrainingPage: TrainingPage {

    // MARK: - Keyboard Input

    /// Type a character using keyboard input.
    /// In receive training, users hear Morse and type the letter.
    @discardableResult
    func typeCharacter(_ char: Character) -> Self {
        app.typeText(String(char))
        return self
    }

}
