import Foundation

final class SettingsStore {
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var useHaptics: Bool {
        get { defaults.bool(forKey: "useHaptics") }
        set { defaults.set(newValue, forKey: "useHaptics") }
    }

    var reminderEnabled: Bool {
        get { defaults.bool(forKey: "reminderEnabled") }
        set { defaults.set(newValue, forKey: "reminderEnabled") }
    }

    var reminderTime: Date {
        get { (defaults.object(forKey: "reminderTime") as? Date) ?? Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date())! }
        set { defaults.set(newValue, forKey: "reminderTime") }
    }

    var defaultLevel: StudyLevel {
        get {
            let raw = defaults.string(forKey: "defaultLevel") ?? StudyLevel.beginner.rawValue
            return StudyLevel(rawValue: raw) ?? .beginner
        }
        set {
            defaults.set(newValue.rawValue, forKey: "defaultLevel")
        }
    }
}
