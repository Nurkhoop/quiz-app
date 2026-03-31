import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var settings: SettingsViewModel

    var body: some View {
        Form {
            Section("Appearance") {
                Toggle("Use Haptics", isOn: $settings.useHaptics)
                Picker("Default Level", selection: $settings.defaultLevel) {
                    ForEach(StudyLevel.allCases) { lvl in
                        Text(lvl.displayName).tag(lvl)
                    }
                }
            }

            Section("Reminders") {
                Toggle("Daily Reminder", isOn: $settings.reminderEnabled)
                if settings.reminderEnabled {
                    DatePicker("Time", selection: $settings.reminderTime, displayedComponents: .hourAndMinute)
                }
            }

            Section {
                Button("Save Settings") {
                    settings.save()
                }
                Button("Reset Onboarding") {
                    Task { await settings.resetOnboarding() }
                }
            }
        }
        .navigationTitle("Settings")
    }
}
