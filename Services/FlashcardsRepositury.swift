import Foundation

protocol FlashcardsRepository {
    func fetchAll() async throws -> [Flashcard]
    func create(_ card: Flashcard) async throws
    func update(_ card: Flashcard) async throws
    func delete(id: UUID) async throws
    func deleteAll() async throws
}

// Simple in-memory repo for previews/testing
final class InMemoryFlashcardsRepository: FlashcardsRepository {
    private var storage: [UUID: Flashcard]

    init(seed: [Flashcard] = []) {
        self.storage = Dictionary(uniqueKeysWithValues: seed.map { ($0.id, $0) })
    }

    func fetchAll() async throws -> [Flashcard] {
        Array(storage.values)
    }

    func create(_ card: Flashcard) async throws {
        storage[card.id] = card
    }

    func update(_ card: Flashcard) async throws {
        storage[card.id] = card
    }

    func delete(id: UUID) async throws {
        storage[id] = nil
    }

    func deleteAll() async throws {
        storage.removeAll()
    }
}
