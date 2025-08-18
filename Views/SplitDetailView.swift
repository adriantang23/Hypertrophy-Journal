import SwiftUI
import SwiftData

struct SplitDetailView: View {
    let split: Split
    @Environment(\.modelContext) private var modelContext
    @StateObject private var workoutViewModel: WorkoutViewModel
    @State private var showingAddExercise = false
    @State private var newExerciseName = ""
    @State private var isWorkoutActive = false
    
    init(split: Split) {
        self.split = split
        self._workoutViewModel = StateObject(wrappedValue: WorkoutViewModel(modelContext: ModelContext(try! ModelContainer(for: WorkoutSession.self))))
    }
    
    var body: some View {
        VStack {
            if split.exercises.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "figure.strengthtraining.traditional")
                        .font(.system(size: 50))
                        .foregroundColor(.orange)
                    
                    Text("No Exercises Yet")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text("Add exercises to this split to start working out")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    
                    Button("Add Exercise") {
                        showingAddExercise = true
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            } else {
                List {
                    ForEach(split.exercises) { exercise in
                        NavigationLink(destination: ExerciseLogView(exercise: exercise)) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(exercise.name)
                                    .font(.headline)
                                
                                if !exercise.notes.isEmpty {
                                    Text("Last note: \(exercise.notes.last ?? "")")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                        .lineLimit(1)
                                }
                            }
                        }
                    }
                }
            }
            
            if !split.exercises.isEmpty {
                VStack(spacing: 15) {
                    if isWorkoutActive {
                        Button("End Workout") {
                            workoutViewModel.endWorkout()
                            isWorkoutActive = false
                        }
                        .buttonStyle(.bordered)
                        .foregroundColor(.red)
                    } else {
                        Button("Start Workout") {
                            workoutViewModel.startWorkout()
                            isWorkoutActive = true
                        }
                        .buttonStyle(.borderedProminent)
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding()
            }
        }
        .navigationTitle(split.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingAddExercise = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddExercise) {
            NavigationStack {
                VStack(spacing: 20) {
                    Text("Add Exercise")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    TextField("Exercise Name", text: $newExerciseName)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)
                    
                    HStack(spacing: 15) {
                        Button("Cancel") {
                            showingAddExercise = false
                            newExerciseName = ""
                        }
                        .buttonStyle(.bordered)
                        
                        Button("Add") {
                            if !newExerciseName.isEmpty {
                                // Add exercise to split
                                let newExercise = Exercise(name: newExerciseName, split: split)
                                split.exercises.append(newExercise)
                                modelContext.insert(newExercise)
                                
                                do {
                                    try modelContext.save()
                                } catch {
                                    print("Error saving: \(error)")
                                }
                                
                                newExerciseName = ""
                                showingAddExercise = false
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(newExerciseName.isEmpty)
                    }
                }
                .padding()
                .navigationTitle("New Exercise")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
        .onAppear {
            workoutViewModel.modelContext = modelContext
        }
    }
}

#Preview {
    SplitDetailView(split: Split(name: "Push Day"))
        .modelContainer(for: [Split.self, Exercise.self, WorkoutSession.self, SetEntry.self])
} 