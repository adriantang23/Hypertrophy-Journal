import Foundation
import SwiftData
import SwiftUI

@MainActor
class WorkoutViewModel: ObservableObject {
    @Published var currentSession: WorkoutSession?
    @Published var isLoading = false
    
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func startWorkout() {
        currentSession = WorkoutSession()
        modelContext.insert(currentSession!)
        save()
    }
    
    func endWorkout() {
        currentSession = nil
    }
    
    func addExerciseToSession(_ exercise: Exercise, notes: String = "") {
        guard let session = currentSession else { return }
        
        let exercisePerformed = ExercisePerformed(exercise: exercise, notes: notes)
        session.exercisesPerformed.append(exercisePerformed)
        modelContext.insert(exercisePerformed)
        save()
    }
    
    func addSetToExercise(_ exercisePerformed: ExercisePerformed, reps: Int, weight: Double, note: String = "") {
        let setEntry = SetEntry(reps: reps, weight: weight, note: note)
        setEntry.exercisePerformed = exercisePerformed
        exercisePerformed.sets.append(setEntry)
        modelContext.insert(setEntry)
        save()
    }
    
    func getLastNote(for exercise: Exercise) -> String {
        // Get the most recent note from the last session
        let descriptor = FetchDescriptor<WorkoutSession>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        
        do {
            let sessions = try modelContext.fetch(descriptor)
            for session in sessions {
                if let exercisePerformed = session.exercisesPerformed.first(where: { $0.exercise.id == exercise.id }) {
                    return exercisePerformed.notes
                }
            }
        } catch {
            print("Error fetching workout sessions: \(error)")
        }
        
        return ""
    }
    
    func getLastThreeSessions(for exercise: Exercise) -> [WorkoutSession] {
        let descriptor = FetchDescriptor<WorkoutSession>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        
        do {
            let allSessions = try modelContext.fetch(descriptor)
            let sessionsWithExercise = allSessions.filter { session in
                session.exercisesPerformed.contains { $0.exercise.id == exercise.id }
            }
            return Array(sessionsWithExercise.prefix(3))
        } catch {
            print("Error fetching workout sessions: \(error)")
            return []
        }
    }
    
    private func save() {
        do {
            try modelContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
} 