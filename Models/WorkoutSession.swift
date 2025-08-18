import Foundation
import SwiftData

@Model
final class WorkoutSession {
    var id: UUID
    var date: Date
    var exercisesPerformed: [ExercisePerformed]
    var createdAt: Date
    
    init(date: Date = Date()) {
        self.id = UUID()
        self.date = date
        self.exercisesPerformed = []
        self.createdAt = Date()
    }
}

@Model
final class ExercisePerformed {
    var id: UUID
    var exercise: Exercise
    var sets: [SetEntry]
    var notes: String
    var createdAt: Date
    
    init(exercise: Exercise, notes: String = "") {
        self.id = UUID()
        self.exercise = exercise
        self.sets = []
        self.notes = notes
        self.createdAt = Date()
    }
} 