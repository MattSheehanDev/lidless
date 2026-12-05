import Foundation
import Testing
import LidlessCore

struct StatusItemPlacementTests {
    private func freshDefaults() -> UserDefaults {
        let name = "lidless.tests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: name)!
        defaults.removePersistentDomain(forName: name)
        return defaults
    }

    @Test func seedsPositionWhenNoneStored() {
        let defaults = freshDefaults()
        #expect(StatusItemPlacement.seedPreferredPositionIfNeeded(defaults: defaults))
        let key = StatusItemPlacement.preferredPositionKey(for: StatusItemPlacement.autosaveName)
        #expect(defaults.double(forKey: key) == StatusItemPlacement.defaultPreferredPosition)
    }

    @Test func neverOverwritesUserPosition() {
        let defaults = freshDefaults()
        let key = StatusItemPlacement.preferredPositionKey(for: StatusItemPlacement.autosaveName)
        defaults.set(123.0, forKey: key)
        #expect(!StatusItemPlacement.seedPreferredPositionIfNeeded(defaults: defaults))
        #expect(defaults.double(forKey: key) == 123.0)
    }
}
