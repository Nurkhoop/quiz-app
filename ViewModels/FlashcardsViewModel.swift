import Foundation
import Combine

@MainActor
final class FlashcardsViewModel: ObservableObject {
    enum UIState {
        case idle
        case loading
        case error(String)
    }

    @Published private(set) var flashcards: [Flashcard] = []
    @Published var uiState: UIState = .idle

    private let repository: FlashcardsRepository

    init(repository: FlashcardsRepository) {
        self.repository = repository
        Task { await load() }
    }

    func load() async {
        uiState = .loading
        do {
            let items = try await repository.fetchAll()
            flashcards = items.sorted(by: { $0.createdAt < $1.createdAt })
            uiState = .idle
        } catch {
            uiState = .error(error.localizedDescription)
        }
    }

    func create(term: String, definition: String, createdAt: Date, category: FlashcardCategory, level: StudyLevel, isFavorite: Bool) {
        Task {
            let new = Flashcard(term: term, definition: definition, createdAt: createdAt, category: category, level: level, isFavorite: isFavorite)
            do {
                try await repository.create(new)
                await load()
            } catch {
                uiState = .error(error.localizedDescription)
            }
        }
    }

    func update(_ card: Flashcard, term: String, definition: String, createdAt: Date, category: FlashcardCategory, level: StudyLevel, isFavorite: Bool) {
        Task {
            let updated = Flashcard(id: card.id, term: term, definition: definition, createdAt: createdAt, category: category, level: level, isFavorite: isFavorite)
            do {
                try await repository.update(updated)
                await load()
            } catch {
                uiState = .error(error.localizedDescription)
            }
        }
    }

    func delete(_ card: Flashcard) {
        Task {
            do {
                try await repository.delete(id: card.id)
                await load()
            } catch {
                uiState = .error(error.localizedDescription)
            }
        }
    }

    func delete(at indexSet: IndexSet, in filtered: [Flashcard]) {
        Task {
            do {
                for index in indexSet {
                    try await repository.delete(id: filtered[index].id)
                }
                await load()
            } catch {
                uiState = .error(error.localizedDescription)
            }
        }
    }

    func toggleFavorite(_ card: Flashcard) {
        update(card, term: card.term, definition: card.definition, createdAt: card.createdAt, category: card.category, level: card.level, isFavorite: !card.isFavorite)
    }

    func importFromAPI() async {
        uiState = .loading
        do {
            let imported = try await APIClient.shared.fetchTriviaFlashcards(amount: 10)
            for card in imported {
                try await repository.create(card)
            }
            await load()
        } catch {
            uiState = .error(error.localizedDescription)
        }
    }
}
