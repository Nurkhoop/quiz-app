import SwiftUI

struct FlashcardListView: View {
    @EnvironmentObject var vm: FlashcardsViewModel
    @State private var showCreate = false
    @State private var query = ""
    @State private var selectedCategory: FlashcardCategory? = nil
    @State private var selectedLevel: StudyLevel? = nil
    @State private var sortByTerm = true

    private var filtered: [Flashcard] {
        vm.flashcards
            .filter { card in
                (query.isEmpty || card.term.localizedCaseInsensitiveContains(query) || card.definition.localizedCaseInsensitiveContains(query))
                && (selectedCategory == nil || card.category == selectedCategory)
                && (selectedLevel == nil || card.level == selectedLevel)
            }
            .sorted { a, b in
                if sortByTerm {
                    return a.term.localizedCaseInsensitiveCompare(b.term) == .orderedAscending
                } else {
                    return a.createdAt < b.createdAt
                }
            }
    }

    var body: some View {
        VStack {
            HStack {
                TextField("Search", text: $query)
                    .textFieldStyle(.roundedBorder)
                Menu {
                    Picker("Category", selection: Binding(get: {
                        selectedCategory ?? .none
                    }, set: { newValue in
                        selectedCategory = newValue == .none ? nil : newValue
                    })) {
                        Text("All Categories").tag(FlashcardCategory?.none)
                        ForEach(FlashcardCategory.allCases) { cat in
                            Text(cat.displayName).tag(Optional(cat))
                        }
                    }

                    Picker("Level", selection: Binding(get: {
                        selectedLevel ?? .none
                    }, set: { newValue in
                        selectedLevel = newValue == .none ? nil : newValue
                    })) {
                        Text("All Levels").tag(StudyLevel?.none)
                        ForEach(StudyLevel.allCases) { lvl in
                            Text(lvl.displayName).tag(Optional(lvl))
                        }
                    }

                    Toggle("Sort by Term", isOn: $sortByTerm)
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .padding(8)
                        .background(.quaternary, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
            }
            .padding(.horizontal)
            .padding(.top)

            List {
                ForEach(filtered) { card in
                    NavigationLink(value: card) {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(card.term).font(.headline)
                                Spacer()
                                if card.isFavorite {
                                    Image(systemName: "star.fill").foregroundStyle(.yellow)
                                }
                            }
                            Text(card.definition)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(2)
                            HStack(spacing: 8) {
                                Label(card.category.displayName, systemImage: "tag")
                                Label(card.level.displayName, systemImage: "chart.bar.xaxis")
                            }
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }
                .onDelete { indexSet in
                    vm.delete(at: indexSet, in: filtered)
                }
            }
            .listStyle(.insetGrouped)
        }
        .navigationTitle("Flashcards")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showCreate = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                }
            }
        }
        .navigationDestination(for: Flashcard.self) { card in
            FlashcardDetailView(card: card)
        }
        .sheet(isPresented: $showCreate) {
            FlashcardFormView(mode: .create, card: nil)
        }
    }
}
