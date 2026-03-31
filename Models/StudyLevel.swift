import Foundation

enum StudyLevel: String, CaseIterable, Codable, Identifiable {
    case beginner, intermediate, advanced
    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .beginner: return "Beginner"
        case .intermediate: return "Intermediate"
        case .advanced: return "Advanced"
        }
    }
}
