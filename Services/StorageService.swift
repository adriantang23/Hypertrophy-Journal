import Foundation
import SwiftData

class StorageService {
    static let shared = StorageService()
    
    private init() {}
    
    // MARK: - Split Operations
    func createSplit(name: String, in context: ModelContext) -> Split {
        let split = Split(name: name)
        context.insert(split)
        saveContext(context)
        return split
    }
    
    func fetchSplits(from context: ModelContext) -> [Split] {
        do {
            let descriptor = FetchDescriptor<Split>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
            return try context.fetch(descriptor)
        } catch {
            print("Error fetching splits: \(error)")
            return []
        }
    }
    
    func deleteSplit(_ split: Split, from context: ModelContext) {
        context.delete(split)
        saveContext(context)
    }
    
    // MARK: - Exercise Operations
    func createExercise(name: String, in split: Split, context: ModelContext) -> Exercise {
        let exercise = Exercise(name: name, split: split)
        split.exercises.append(exercise)
        context.insert(exercise)
        saveContext(context)
        return exercise
    }
    
    func fetchExercises(for split: Split) -> [Exercise] {
        return split.exercises
    }
    
    // MARK: - Workout Session Operations
    func createWorkoutSession(in context: ModelContext) -> WorkoutSession {
        let session = WorkoutSession()
        context.insert(session)
        saveContext(context)
        return session
    }
    
    func fetchWorkoutSessions(from context: ModelContext) -> [WorkoutSession] {
        do {
            let descriptor = FetchDescriptor<WorkoutSession>(sortBy: [SortDescriptor(\.date, order: .reverse)])
            return try context.fetch(descriptor)
        } catch {
            print("Error fetching workout sessions: \(error)")
            return []
        }
    }
    
    func fetchWorkoutSessions(for exercise: Exercise, from context: ModelContext) -> [WorkoutSession] {
        do {
            let descriptor = FetchDescriptor<WorkoutSession>(sortBy: [SortDescriptor(\.date, order: .reverse)])
            let allSessions = try context.fetch(descriptor)
            return allSessions.filter { session in
                session.exercisesPerformed.contains { $0.exercise.id == exercise.id }
            }
        } catch {
            print("Error fetching workout sessions: \(error)")
            return []
        }
    }
    
    // MARK: - Set Entry Operations
    func createSetEntry(reps: Int, weight: Double, note: String, for exercisePerformed: ExercisePerformed, in context: ModelContext) -> SetEntry {
        let setEntry = SetEntry(reps: reps, weight: weight, note: note)
        setEntry.exercisePerformed = exercisePerformed
        exercisePerformed.sets.append(setEntry)
        context.insert(setEntry)
        saveContext(context)
        return setEntry
    }
    
    // MARK: - Utility Methods
    func saveContext(_ context: ModelContext) {
        do {
            try context.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
    
    func getLastNote(for exercise: Exercise, from context: ModelContext) -> String {
        let sessions = fetchWorkoutSessions(for: exercise, from: context)
        for session in sessions {
            if let exercisePerformed = session.exercisesPerformed.first(where: { $0.exercise.id == exercise.id }) {
                return exercisePerformed.notes
            }
        }
        return ""
    }
} 