import XCTest

// MARK: - MorseInputPage

/// Protocol for pages that support Morse code input via dit/dah buttons.
/// Provides shared implementation for pattern input to avoid duplication.
protocol MorseInputPage: BasePage {
    var ditButton: XCUIElement { get }
    var dahButton: XCUIElement { get }
}

extension MorseInputPage {

    // MARK: - Button Actions

    /// Tap the dit button.
    @discardableResult
    func tapDit() -> Self {
        ditButton.tap()
        return self
    }

    /// Tap the dah button.
    @discardableResult
    func tapDah() -> Self {
        dahButton.tap()
        return self
    }

    // MARK: - Pattern Input

    /// Input a Morse pattern using dit/dah buttons.
    /// Pattern should be a string of '.' (dit) and '-' (dah).
    @discardableResult
    func inputPattern(_ pattern: String) -> Self {
        for element in pattern {
            switch element {
            case ".":
                _ = tapDit()
            case "-":
                _ = tapDah()
            default:
                break // Ignore spaces or other characters
            }
            usleep(50000) // 50ms between elements
        }
        return self
    }
}
