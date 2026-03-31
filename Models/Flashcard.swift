import Foundation

struct Flashcard: Identifiable, Hashable, Codable {
    var id: UUID
    var term: String
    var definition: String
    var createdAt: Date
    var category: FlashcardCategory
    var level: StudyLevel
    var isFavorite: Bool

    init(
        id: UUID = UUID(),
        term: String,
        definition: String,
        createdAt: Date = Date(),
        category: FlashcardCategory = .general,
        level: StudyLevel = .beginner,
        isFavorite: Bool = false
    ) {
        self.id = id
        self.term = term
        self.definition = definition
        self.createdAt = createdAt
        self.category = category
        self.level = level
        self.isFavorite = isFavorite
    }
}
