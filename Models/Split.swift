import Foundation
import SwiftData

@Model
final class Split {
    var id: UUID
    var name: String
    var exercises: [Exercise]
    var createdAt: Date
    
    init(name: String) {
        self.id = UUID()
        self.name = name
        self.exercises = []
        self.createdAt = Date()
    }
} 