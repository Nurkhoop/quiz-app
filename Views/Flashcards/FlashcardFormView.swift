import SwiftUI

struct FlashcardFormView: View {
    enum Mode { case create, edit }

    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var vm: FlashcardsViewModel

    let mode: Mode
    let card: Flashcard?

    @State private var term: String = ""
    @State private var definition: String = ""
    @State private var createdAt: Date = Date()
    @State private var category: FlashcardCategory = .general
    @State private var level: StudyLevel = .beginner
    @State private var isFavorite: Bool = false

    var isValid: Bool {
        !term.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !definition.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Main") {
                    TextField("Term", text: $term)
                    TextEditor(text: $definition)
                        .frame(minHeight: 120)
                    DatePicker("Created At", selection: $createdAt, displayedComponents: .date)
                }

                Section("Classification") {
                    Picker("Category", selection: $category) {
                        ForEach(FlashcardCategory.allCases) { cat in
                            Text(cat.displayName).tag(cat)
                        }
                    }
                    Picker("Level", selection: $level) {
                        ForEach(StudyLevel.allCases) { lvl in
                            Text(lvl.displayName).tag(lvl)
                        }
                    }
                    Toggle("Favorite", isOn: $isFavorite)
                }

                Section {
                    Button(mode == .create ? "Create" : "Save Changes") {
                        withAnimation {
                            if mode == .create {
                                vm.create(term: term, definition: definition, createdAt: createdAt, category: category, level: level, isFavorite: isFavorite)
                            } else if let card {
                                vm.update(card, term: term, definition: definition, createdAt: createdAt, category: category, level: level, isFavorite: isFavorite)
                            }
                            dismiss()
                        }
                    }
                    .disabled(!isValid)
                }
            }
            .navigationTitle(mode == .create ? "New Flashcard" : "Edit Flashcard")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
            .onAppear {
                if let card, mode == .edit {
                    term = card.term
                    definition = card.definition
                    createdAt = card.createdAt
                    category = card.category
                    level = card.level
                    isFavorite = card.isFavorite
                }
            }
        }
    }
}
