import Foundation

enum FlashcardCategory: String, CaseIterable, Codable, Identifiable {
    case general, science, history, language, technology, custom
    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .general: return "General"
        case .science: return "Science"
        case .history: return "History"
        case .language: return "Language"
        case .technology: return "Technology"
        case .custom: return "Custom"
        }
    }
}
