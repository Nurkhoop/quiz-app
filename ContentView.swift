import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var flashcardsVM: FlashcardsViewModel
    @EnvironmentObject private var settingsVM: SettingsViewModel

    var body: some View {
        TabView {
            NavigationStack { HomeView() }
                .tabItem { Label("Home", systemImage: "house.fill") }

            NavigationStack { FlashcardListView() }
                .tabItem { Label("Flashcards", systemImage: "square.on.square") }

            NavigationStack { SettingsView() }
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
        }
        .tint(.indigo)
    }
}
