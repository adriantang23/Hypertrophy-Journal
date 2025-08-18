import Foundation
import SwiftData
import SwiftUI

@MainActor
class SplitViewModel: ObservableObject {
    @Published var splits: [Split] = []
    @Published var isLoading = false
    
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchSplits()
    }
    
    func fetchSplits() {
        isLoading = true
        do {
            let descriptor = FetchDescriptor<Split>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
            splits = try modelContext.fetch(descriptor)
        } catch {
            print("Error fetching splits: \(error)")
        }
        isLoading = false
    }
    
    func createSplit(name: String) {
        let newSplit = Split(name: name)
        modelContext.insert(newSplit)
        save()
        fetchSplits()
    }
    
    func addExercise(to split: Split, name: String) {
        let newExercise = Exercise(name: name, split: split)
        split.exercises.append(newExercise)
        modelContext.insert(newExercise)
        save()
        fetchSplits()
    }
    
    func deleteSplit(_ split: Split) {
        modelContext.delete(split)
        save()
        fetchSplits()
    }
    
    private func save() {
        do {
            try modelContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
} 