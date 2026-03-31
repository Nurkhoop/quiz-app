import Foundation
import Combine

final class SettingsViewModel: ObservableObject {
    @Published var useHaptics: Bool
    @Published var reminderEnabled: Bool
    @Published var reminderTime: Date
    @Published var defaultLevel: StudyLevel

    private let store: SettingsStore

    init(store: SettingsStore) {
        self.store = store
        self.useHaptics = store.useHaptics
        self.reminderEnabled = store.reminderEnabled
        self.reminderTime = store.reminderTime
        self.defaultLevel = store.defaultLevel
    }

    func save() {
        store.useHaptics = useHaptics
        store.reminderEnabled = reminderEnabled
        store.reminderTime = reminderTime
        store.defaultLevel = defaultLevel
    }

    func resetOnboarding() async {
        await MainActor.run {
            useHaptics = true
            reminderEnabled = false
            reminderTime = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date())!
            defaultLevel = .beginner
            save()
        }
    }
}
