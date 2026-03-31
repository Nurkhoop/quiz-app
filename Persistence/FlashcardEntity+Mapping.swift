import Foundation
import CoreData

extension FlashcardEntity {
    func update(from model: Flashcard) {
        id = model.id
        term = model.term
        definition = model.definition
        createdAt = model.createdAt
        category = model.category.rawValue
        level = model.level.rawValue
        isFavorite = model.isFavorite
    }

    func toModel() -> Flashcard {
        Flashcard(
            id: id ?? UUID(),
            term: term ?? "",
            definition: definition ?? "",
            createdAt: createdAt ?? Date(),
            category: FlashcardCategory(rawValue: category ?? "") ?? .general,
            level: StudyLevel(rawValue: level ?? "") ?? .beginner,
            isFavorite: isFavorite
        )
    }
}
