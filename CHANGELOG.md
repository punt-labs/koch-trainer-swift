# Changelog

All notable changes to Koch CW Trainer will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Agent instructions follow ethos 6.0.0: features use its `build` pipeline,
  spec-covered state changes run `design` first, and recurring failures use
  `diagnose`.
- Agent edits now receive advisory Swift formatting/lint and shell feedback
  through configurable ethos checks, with staged Swift checks and a full
  quality gate at handoff.
- `make check` checks formatting without changing source or regenerating the
  tracked Xcode project. Build and test pipelines now preserve failures on
  macOS Make as well as newer GNU Make versions.
- Linear is the sole issue tracker (Punt Labs team, label `repo:koch`); the
  local beads tracker, its `.envrc` settings, and its agent instructions are
  removed, and the App Store Preparation epic is a Linear project.
- Contributors now find the development prerequisites and optional `.envrc`
  secret setup together in the contributing guide, while the README keeps only
  the build steps.
- Renamed the app to **Koch CW Trainer** across the UI, localizations, and
  documentation, to name the Morse/CW focus directly. No functional change.
- Adopted the Punt Labs canonical `.envrc` and `.gitignore`. `.envrc` now
  loads secrets from Proton Pass with a keyring-to-filesystem fallback and
  sets the repo-local `TMPDIR`; `.gitignore` gains the shared canonical block
  above a `# === Repo-specific ===` marker, with the existing Xcode, LaTeX,
  and quarry entries preserved below it.
- Reformatted the Swift sources so they match the project's `.swiftformat`
  config. `make build` was silently reformatting ~36 files on every run
  because the committed code had drifted from the formatter; the tree is now
  format-clean and `make build` is a no-op on formatting.
- Agent files for handles not on the repo's ethos team were removed. The
  repo now has its own `koch-trainer` team: the gstack roles plus `claude` and
  the specialists CLAUDE.md delegates to (`adb`, `bwk`, `csl`, `dna`, `jms`,
  `jra`, `kth`, `rsc`, `srn`), whose agent files stay.
- Vendor the gstack ethos team under `.punt-labs/ethos/` and set
  `resolution: repo-only`, so a fresh clone resolves its ethos identities
  without the retired team-registry submodule or a global store.

### Fixed

- `make build` and `make test` work on branches whose name contains a hyphen
  (including `main`). The Makefile resolved the simulator by `name=`, which
  xcodebuild could not match for a device named `iPhone 17 Pro - <branch>`,
  so it fell back to an incompatible macOS destination and errored. It now
  resolves the simulator's UDID and targets it by `id=`.
- SwiftFormat and SwiftLint no longer fight each other. SwiftFormat's
  `repeatedGuard` rule merged guard statements and pushed
  `ToneGenerator.startContinuousAudio()` past SwiftLint's 60-line function
  limit; the rule is disabled and the render loop's per-sample DSP is
  extracted into a helper, so the function is within budget and SwiftLint
  reports zero violations.
- SwiftLint no longer scans the repo-local `.tmp/` directory, where Swift
  macro expansions land during a build and produced hundreds of false
  identifier- and type-name violations.
- Claude leads ethos sessions again, and the Swift, build and formal-methods specialists named in CLAUDE.md resolve alongside the vendored gstack team.
- Action pin comments now state the version actually pinned:
  `actions/checkout` was labelled `# v4` on v7.0.1's SHA. The SHA is the
  security control, but the comment is the only part a human reads, so a
  wrong one hides a stale pin from every review. No SHA changed
- `markdownlint-cli2-action` is repinned from an unreleased commit on the
  action's default branch — ahead of every release tag including v24.2.0 —
  to the v24.2.0 release commit, and its `# v22` comment corrected. The
  workflow was already running code past v24.2.0 while the comment claimed
  v22; the pin now names an immutable released artifact rather than a
  moving branch head.

### Added

- `OPENROUTER_API_KEY` wired up in `.envrc` (canonical envrc rollout).

## [1.0.2] - 2026-02-11

### Fixed

- Rapid dit/dah taps no longer overlap—tones are serialized with proper inter-element gaps
- "We Miss You!" notification replaced with neutral "Practice Reminder" copy across all languages
- Streak reminder threshold raised from 3 to 7 days—only nudges users with a meaningful streak at risk
- Welcome-back notification suppressed when a practice-due reminder is already scheduled

## [1.0.1] - 2026-02-03

### Fixed

- Band conditions (noise, fading, interference) now play continuously throughout training sessions instead of resetting between characters
- **Input lag during training**: Timer-driven countdown animation was updating 20×/second on main thread, competing with user input. Now uses SwiftUI's declarative animation (runs on render thread) with single-fire timeout timer.
- **Countdown timer animation**: Timer started at 20% and behaved erratically due to both 0→100% and 100%→0% transitions being animated. Now uses explicit `withAnimation()` only for the countdown, ensuring the timer starts at 100% and smoothly decreases to 0%.
- **Progress bar overflow (>100%)**: Animation from previous character bled into next countdown. Now uses `.id()` modifier to destroy old view (and its animation) before creating fresh view for each new countdown.
- **No audio after pause/resume**: Audio session was not properly ended on pause, causing `startSession()` on resume to no-op. Now calls `endSession()` in pause and `startSession()` in resume per Z spec.
- **Proficiency rings**: Ear training stats incorrectly contributed to character proficiency display. Proficiency now reflects only receive + send (Koch method skills), not ear training.
- **`make run`**: Fixed incorrect bundle ID (`com.kochtrainer.app` → `com.puntlabs.kochtrainer`) and added explicit simulator UDID targeting to avoid ambiguity with multiple booted simulators.
- **Small screen scrolling**: Learn, Practice, Vocabulary, and Results screens now scroll on smaller devices like iPhone 13 mini where content may exceed screen height.

### Changed

- Replaced inconsistent `print()` statements with `os.Logger` for consistent logging behavior
- **Learn screen**: Moved Ear Training below Receive and Send to reflect its role as a supplementary activity for dit/dah recognition, not a primary learning activity.

## [1.0.0] - 2026-02-01

### Added

- **Accessibility compliance**: VoiceOver labels with spoken Morse patterns ("dit dah" instead of ".-"), accessibility hints on training buttons, Dynamic Type support with `@ScaledMetric`, hidden decorative elements, and automated `performAccessibilityAudit()` tests
- **Privacy manifest** (PrivacyInfo.xcprivacy): Declares UserDefaults API usage and no data collection
- **Notification usage description**: Explains why practice reminders and streak alerts are sent
- **Export compliance flag**: Marks app as using no non-exempt encryption
- **Internationalization (i18n)**: Full localization infrastructure with support for 6 languages
  - English (US) - base language
  - English (UK) - spelling variants (practise vs practice)
  - German (de)
  - French (fr)
  - Spanish (es)
  - Italian (it)
- Pluralization support via stringsdict for proper singular/plural handling
- Locale-aware number formatting for decimal values

### Fixed

- Software keyboard no longer covers dit/dah buttons on Send Training, Ear Training, QSO, and Vocabulary screens

### Changed

- Minimum deployment target raised to iOS 17.0
- Bundle identifier changed to com.puntlabs.kochtrainer

### Technical

- 1,041 tests (973 unit + 68 UI)
- SwiftLint warnings reduced to 0

## [0.9.0] - 2026-01-24

### Added

- **Ear Training Mode**: New training mode for pattern recognition—hear Morse audio and reproduce the pattern using dit/dah buttons. Progression by pattern length (1-5 elements) rather than Koch order.
- **Training Flow UI Tests**: Comprehensive UI test coverage for Receive, Send, and Ear training flows using page object pattern
- **Data Migration Safety**: Progress data is now protected with rolling backups and graceful degradation. If data becomes corrupted, the app recovers from backups instead of losing all progress. Schema versioning enables safe future updates.
- **Pause and Resume Training**: Paused sessions persist and automatically restore when returning to training (within 24 hours)
- Character proficiency indicators showing per-character accuracy as circular progress rings
- VoiceOver accessibility labels for proficiency percentages
- **VoiceOver training feedback**: Announces correct/incorrect responses, timeouts, level-ups, and session completion during training
- **Morse QSO Training**: Practice QSO conversations by keying dit/dah responses while listening to AI transmissions with progressive text reveal
- **Number support (0-9)**: Morse code patterns for digits (ITU standard), enabling callsigns (e.g., W5ABC) and RST reports (e.g., 599) to play correctly
- **Answer CQ mode**: AI calls CQ first, user responds—more realistic practice flow
- **AI text hide toggle**: Hide received text during QSO to practice copying by ear
- **Real-time WPM display**: See your keying speed during QSO training turns
- **QSO style progression**: First Contact (beginner) → Signal Report → Contest → Rag Chew
- **Session history view**: Review past practice sessions in Settings
- **Acknowledgments view**: Third-party licenses and credits in Settings
- **License view**: Full MIT license text in Settings

### Changed

- Character grid cells now use circular backgrounds for visual consistency
- QSO text reveal now syncs with audio playback (character appears as it plays)
- **Realistic QSB fading**: Band conditions fading now uses filtered random noise instead of predictable sine wave, better simulating real ionospheric conditions
- **Pink noise for QRN**: Atmospheric noise now uses pink noise filter for more realistic HF band simulation
- **Continuous band audio**: Background noise plays continuously with half-duplex radio behavior (noise fades during transmission)

### Fixed

- **Accessibility identifier inheritance**: Training view elements now correctly expose their own identifiers in the accessibility tree (fixed by adding `.accessibilityElement(children: .contain)` to container views)
- Custom and Vocabulary sessions no longer affect Learn mode spaced repetition schedule
- CI workflow now uses iPhone 16 Pro simulator (available on GitHub runners)
- SwiftFormat/SwiftLint configuration alignment for multi-line conditions
- **Notification timezone bug**: Preferred reminder time now preserves local hour/minute across timezone changes
- **Vocabulary receive auto-submit**: Answers now submit automatically when typed character count matches the expected word length, matching Learn mode behavior
- **Secondary button tap targets**: Outlined buttons (Next Character, etc.) now respond to taps across the entire button surface, not just near the text

## [0.7.0] - 2026-01-19

### Added

- **Koch Method Training**: Progressive character learning following the Koch method order (K, M, R, S, U, A, P, T, L, O, W, I, N, J, E, F, Y, V, G, Q, Z, H, B, C, D, X)
- **Receive Training**: Listen to Morse code and identify characters with immediate feedback
- **Send Training**: Key dit/dah patterns using on-screen paddles or keyboard (F/J keys)
- **Character Introduction**: Audio preview of each character's pattern before training sessions
- **Separate Progress Tracking**: Independent levels for receive (1-26) and send (1-26) modes
- **Custom Practice**: Select specific characters to practice from the full alphabet grid
- **Vocabulary Training**: Practice common words and phrases (Q-codes, abbreviations, common words)
- **QSO Simulation**: Practice realistic ham radio conversations (Contest and Rag Chew modes)
- **Band Conditions Simulation**: QRN (noise), QSB (fading), and QRM (interference) audio effects
- **Streak Tracking**: Daily practice streaks with personal best tracking
- **Spaced Repetition**: Adaptive practice intervals based on performance
- **Practice Reminders**: Local notifications for practice due dates and streak protection
- **Configurable Audio**: Adjustable tone frequency (400-800 Hz) and effective speed (10-18 WPM)
- **Dark Mode Support**: Full support for iOS light and dark appearance modes

### Technical

- SwiftUI-based iOS app
- XcodeGen for project configuration
- SwiftLint and SwiftFormat for code quality
- GitHub Actions CI pipeline


[1.0.1]: <https://github.com/punt-labs/koch-trainer-swift/compare/v1.0.0...v1.0.1>
[1.0.0]: <https://github.com/punt-labs/koch-trainer-swift/compare/v0.9.0...v1.0.0>
[0.9.0]: <https://github.com/punt-labs/koch-trainer-swift/compare/v0.7.0...v0.9.0>
[0.7.0]: <https://github.com/punt-labs/koch-trainer-swift/releases/tag/v0.7.0>
