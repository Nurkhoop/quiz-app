import SwiftUI

@main
struct FlashCardAppApp: App {
    private let coreDataStack: CoreDataStack
    private let repository: FlashcardsRepository

    @StateObject private var flashcardsVM: FlashcardsViewModel
    @StateObject private var settingsVM: SettingsViewModel

    init() {
        // Initialize non-SwiftUI properties first
        let stack = CoreDataStack()
        self.coreDataStack = stack
        self.repository = CoreDataFlashcardsRepository(stack: stack)

        // Initialize StateObjects last
        let flashcards = FlashcardsViewModel(repository: self.repository)
        _flashcardsVM = StateObject(wrappedValue: flashcards)

        let settings = SettingsViewModel(store: SettingsStore())
        _settingsVM = StateObject(wrappedValue: settings)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(flashcardsVM)
                .environmentObject(settingsVM)
        }
    }
}
