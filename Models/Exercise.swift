import Foundation
import SwiftData

@Model
final class Exercise {
    var id: UUID
    var name: String
    var notes: [String]
    var split: Split?
    var workoutSessions: [WorkoutSession]?
    var createdAt: Date
    
    init(name: String, split: Split? = nil) {
        self.id = UUID()
        self.name = name
        self.notes = []
        self.split = split
        self.workoutSessions = []
        self.createdAt = Date()
    }
} 