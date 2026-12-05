import Foundation

/// Gives the menu bar item a sane first-launch position.
///
/// On notched MacBooks, macOS appends new status items at the far left of the item area,
/// which is the first place to be hidden once the bar is full (items that would sit under the
/// notch are not drawn, and there is no overflow UI). A fresh install can therefore run
/// perfectly but never show its icon. Seeding a preferred position, the same value a
/// ⌘-drag would store, puts the icon in the visible area. Once the user drags it, their
/// choice is stored and never overwritten.
public enum StatusItemPlacement {
    public static let autosaveName = "Lidless"

    /// Distance from the right edge of the screen. Sits just left of the Control Center modules.
    public static let defaultPreferredPosition: Double = 400

    public static func preferredPositionKey(for name: String) -> String {
        "NSStatusItem Preferred Position \(name)"
    }

    /// Writes a preferred position only if none is stored. Returns true if it wrote one.
    @discardableResult
    public static func seedPreferredPositionIfNeeded(
        defaults: UserDefaults = .standard,
        name: String = autosaveName,
        position: Double = defaultPreferredPosition
    ) -> Bool {
        let key = preferredPositionKey(for: name)
        guard defaults.object(forKey: key) == nil else { return false }
        defaults.set(position, forKey: key)
        return true
    }
}
