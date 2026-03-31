import Foundation
import CoreData

final class CoreDataFlashcardsRepository: FlashcardsRepository {
    private let stack: CoreDataStack

    init(stack: CoreDataStack) {
        self.stack = stack
    }

    func fetchAll() async throws -> [Flashcard] {
        try await stack.context.perform {
            let request: NSFetchRequest<FlashcardEntity> = FlashcardEntity.fetchRequest()
            request.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: true)]
            let entities = try self.stack.context.fetch(request)
            return entities.map { $0.toModel() }
        }
    }

    func create(_ card: Flashcard) async throws {
        try await stack.context.perform {
            let entity = FlashcardEntity(context: self.stack.context)
            entity.update(from: card)
            try self.stack.saveContext()
        }
    }

    func update(_ card: Flashcard) async throws {
        try await stack.context.perform {
            let request: NSFetchRequest<FlashcardEntity> = FlashcardEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", card.id as CVarArg)
            if let entity = try self.stack.context.fetch(request).first {
                entity.update(from: card)
                try self.stack.saveContext()
            }
        }
    }

    func delete(id: UUID) async throws {
        try await stack.context.perform {
            let request: NSFetchRequest<FlashcardEntity> = FlashcardEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
            if let entity = try self.stack.context.fetch(request).first {
                self.stack.context.delete(entity)
                try self.stack.saveContext()
            }
        }
    }

    func deleteAll() async throws {
        try await stack.context.perform {
            let fetch: NSFetchRequest<NSFetchRequestResult> = FlashcardEntity.fetchRequest()
            let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetch)
            try self.stack.context.execute(deleteRequest)
            try self.stack.saveContext()
        }
    }
}
