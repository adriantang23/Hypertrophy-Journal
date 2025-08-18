import SwiftUI
import SwiftData

struct ExerciseLogView: View {
    let exercise: Exercise
    @Environment(\.modelContext) private var modelContext
    @StateObject private var workoutViewModel: WorkoutViewModel
    @StateObject private var exerciseViewModel: ExerciseViewModel
    @State private var showingHistory = false
    
    init(exercise: Exercise) {
        self.exercise = exercise
        self._workoutViewModel = StateObject(wrappedValue: WorkoutViewModel(modelContext: ModelContext(try! ModelContainer(for: WorkoutSession.self))))
        self._exerciseViewModel = StateObject(wrappedValue: ExerciseViewModel(modelContext: ModelContext(try! ModelContainer(for: WorkoutSession.self)), workoutViewModel: WorkoutViewModel(modelContext: ModelContext(try! ModelContainer(for: WorkoutSession.self)))))
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Last note from previous session
            if !exerciseViewModel.note.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Last Session Note")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .textCase(.uppercase)
                    
                    Text(exerciseViewModel.note)
                        .font(.body)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            // Set logging form
            VStack(spacing: 20) {
                Text("Log Set")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                VStack(spacing: 15) {
                    HStack {
                        Text("Reps:")
                            .font(.headline)
                        Spacer()
                        TextField("0", text: $exerciseViewModel.reps)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.numberPad)
                            .frame(width: 100)
                    }
                    
                    HStack {
                        Text("Weight (lbs):")
                            .font(.headline)
                        Spacer()
                        TextField("0.0", text: $exerciseViewModel.weight)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.decimalPad)
                            .frame(width: 100)
                    }
                    
                    HStack {
                        Text("Note:")
                            .font(.headline)
                        Spacer()
                        TextField("Optional note", text: $exerciseViewModel.note)
                            .textFieldStyle(.roundedBorder)
                    }
                }
                
                Button("Add Set") {
                    exerciseViewModel.addSet()
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
                .disabled(exerciseViewModel.reps.isEmpty || exerciseViewModel.weight.isEmpty)
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)
            
            // History button
            Button("View History") {
                showingHistory = true
            }
            .buttonStyle(.bordered)
            .frame(maxWidth: .infinity)
            
            Spacer()
        }
        .padding()
        .navigationTitle(exercise.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("History") {
                    showingHistory = true
                }
            }
        }
        .sheet(isPresented: $showingHistory) {
            NavigationStack {
                HistoryView(exercise: exercise)
            }
        }
        .onAppear {
            workoutViewModel.modelContext = modelContext
            exerciseViewModel.modelContext = modelContext
            exerciseViewModel.setCurrentExercise(exercise)
        }
    }
}

#Preview {
    ExerciseLogView(exercise: Exercise(name: "Bench Press"))
        .modelContainer(for: [Split.self, Exercise.self, WorkoutSession.self, SetEntry.self])
} 