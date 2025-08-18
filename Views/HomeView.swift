import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @StateObject private var splitViewModel: SplitViewModel
    @State private var showingAddSplit = false
    @State private var newSplitName = ""
    
    init() {
        // This will be properly initialized when the view loads
        self._splitViewModel = StateObject(wrappedValue: SplitViewModel(modelContext: ModelContext(try! ModelContainer(for: Split.self))))
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                if splitViewModel.splits.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "dumbbell.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.blue)
                        
                        Text("No Workout Splits Yet")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Create your first workout split to get started")
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                        
                        Button("Create Split") {
                            showingAddSplit = true
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else {
                    List {
                        ForEach(splitViewModel.splits) { split in
                            NavigationLink(destination: SplitDetailView(split: split)) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(split.name)
                                        .font(.headline)
                                    
                                    Text("\(split.exercises.count) exercises")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .onDelete(perform: deleteSplits)
                    }
                }
            }
            .navigationTitle("Setwise")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddSplit = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSplit) {
                NavigationStack {
                    VStack(spacing: 20) {
                        Text("Create New Split")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        TextField("Split Name", text: $newSplitName)
                            .textFieldStyle(.roundedBorder)
                            .padding(.horizontal)
                        
                        HStack(spacing: 15) {
                            Button("Cancel") {
                                showingAddSplit = false
                                newSplitName = ""
                            }
                            .buttonStyle(.bordered)
                            
                            Button("Create") {
                                if !newSplitName.isEmpty {
                                    splitViewModel.createSplit(name: newSplitName)
                                    newSplitName = ""
                                    showingAddSplit = false
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(newSplitName.isEmpty)
                        }
                    }
                    .padding()
                    .navigationTitle("New Split")
                    .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
        .onAppear {
            // Reinitialize with proper model context
            splitViewModel.modelContext = modelContext
            splitViewModel.fetchSplits()
        }
    }
    
    private func deleteSplits(offsets: IndexSet) {
        for index in offsets {
            splitViewModel.deleteSplit(splitViewModel.splits[index])
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [Split.self, Exercise.self, WorkoutSession.self, SetEntry.self])
} 