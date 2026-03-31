import Foundation
import UIKit

enum APIError: Error, LocalizedError {
    case invalidURL
    case decodingFailed
    case network(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL."
        case .decodingFailed: return "Failed to decode server response."
        case .network(let err): return "Network error: \(err.localizedDescription)"
        }
    }
}

struct TriviaResponse: Codable {
    let results: [TriviaItem]
}

struct TriviaItem: Codable {
    let question: String
    let correct_answer: String
    let category: String
    let difficulty: String
}

final class APIClient {
    static let shared = APIClient()
    private init() {}

    func fetchTriviaFlashcards(amount: Int) async throws -> [Flashcard] {
        guard let url = URL(string: "https://opentdb.com/api.php?amount=\(amount)&type=multiple") else {
            throw APIError.invalidURL
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode(TriviaResponse.self, from: data)
            let now = Date()
            return decoded.results.map { item in
                let lvl: StudyLevel
                switch item.difficulty.lowercased() {
                case "easy": lvl = .beginner
                case "medium": lvl = .intermediate
                case "hard": lvl = .advanced
                default: lvl = .beginner
                }
                let cat = FlashcardCategory(rawValue: item.category.lowercased()) ?? .general
                return Flashcard(
                    term: Self.htmlDecoded(item.question),
                    definition: Self.htmlDecoded(item.correct_answer),
                    createdAt: now,
                    category: cat,
                    level: lvl,
                    isFavorite: false
                )
            }
        } catch let err {
            if err is DecodingError {
                throw APIError.decodingFailed
            } else {
                throw APIError.network(err)
            }
        }
    }

    private static func htmlDecoded(_ string: String) -> String {
        guard let data = string.data(using: .utf8) else { return string }
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        if let attributed = try? NSAttributedString(data: data, options: options, documentAttributes: nil) {
            return attributed.string
        }
        return string
    }
}
