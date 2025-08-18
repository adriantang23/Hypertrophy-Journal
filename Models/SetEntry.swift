import Foundation
import SwiftData

@Model
final class SetEntry {
    var id: UUID
    var reps: Int
    var weight: Double
    var note: String
    var exercisePerformed: ExercisePerformed?
    var createdAt: Date
    
    init(reps: Int, weight: Double, note: String = "") {
        self.id = UUID()
        self.reps = reps
        self.weight = weight
        self.note = note
        self.createdAt = Date()
    }
} 