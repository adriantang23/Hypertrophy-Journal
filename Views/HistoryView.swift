import SwiftUI
import SwiftData

struct HistoryView: View {
    let exercise: Exercise
    @Environment(\.modelContext) private var modelContext
    @StateObject private var workoutViewModel: WorkoutViewModel
    @State private var sessions: [WorkoutSession] = []
    
    init(exercise: Exercise) {
        self.exercise = exercise
        self._workoutViewModel = StateObject(wrappedValue: WorkoutViewModel(modelContext: ModelContext(try! ModelContainer(for: WorkoutSession.self))))
    }
    
    var body: some View {
        VStack {
            if sessions.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "clock.arrow.circlepath")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                    
                    Text("No Workout History")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text("Complete your first workout to see history")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
            } else {
                List {
                    ForEach(sessions) { session in
                        Section(header: Text(formatDate(session.date))) {
                            if let exercisePerformed = session.exercisesPerformed.first(where: { $0.exercise.id == exercise.id }) {
                                VStack(alignment: .leading, spacing: 8) {
                                    if !exercisePerformed.notes.isEmpty {
                                        Text("Notes: \(exercisePerformed.notes)")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    
                                    ForEach(exercisePerformed.sets) { set in
                                        HStack {
                                            Text("\(set.reps) reps")
                                                .font(.headline)
                                            
                                            Spacer()
                                            
                                            Text("\(set.weight, specifier: "%.1f") lbs")
                                                .font(.headline)
                                                .foregroundColor(.blue)
                                            
                                            if !set.note.isEmpty {
                                                Spacer()
                                                Text(set.note)
                                                    .font(.caption)
                                                    .foregroundColor(.secondary)
                                                    .italic()
                                            }
                                        }
                                        .padding(.vertical, 2)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("\(exercise.name) History")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            workoutViewModel.modelContext = modelContext
            sessions = workoutViewModel.getLastThreeSessions(for: exercise)
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

#Preview {
    HistoryView(exercise: Exercise(name: "Bench Press"))
        .modelContainer(for: [Split.self, Exercise.self, WorkoutSession.self, SetEntry.self])
} 