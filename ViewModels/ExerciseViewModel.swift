import Foundation
import SwiftData
import SwiftUI

@MainActor
class ExerciseViewModel: ObservableObject {
    @Published var currentExercise: Exercise?
    @Published var currentExercisePerformed: ExercisePerformed?
    @Published var reps: String = ""
    @Published var weight: String = ""
    @Published var note: String = ""
    @Published var isLoading = false
    
    private let modelContext: ModelContext
    private let workoutViewModel: WorkoutViewModel
    
    init(modelContext: ModelContext, workoutViewModel: WorkoutViewModel) {
        self.modelContext = modelContext
        self.workoutViewModel = workoutViewModel
    }
    
    func setCurrentExercise(_ exercise: Exercise) {
        currentExercise = exercise
        note = workoutViewModel.getLastNote(for: exercise)
    }
    
    func addSet() {
        guard let exercise = currentExercise,
              let session = workoutViewModel.currentSession,
              let repsInt = Int(reps),
              let weightDouble = Double(weight) else { return }
        
        // Find or create ExercisePerformed for this exercise in current session
        if let existingExercisePerformed = session.exercisesPerformed.first(where: { $0.exercise.id == exercise.id }) {
            currentExercisePerformed = existingExercisePerformed
        } else {
            let newExercisePerformed = ExercisePerformed(exercise: exercise, notes: note)
            session.exercisesPerformed.append(newExercisePerformed)
            modelContext.insert(newExercisePerformed)
            currentExercisePerformed = newExercisePerformed
        }
        
        // Add the set
        workoutViewModel.addSetToExercise(currentExercisePerformed!, reps: repsInt, weight: weightDouble, note: note)
        
        // Clear input fields
        reps = ""
        weight = ""
    }
    
    func clearInputs() {
        reps = ""
        weight = ""
        note = ""
    }
} 