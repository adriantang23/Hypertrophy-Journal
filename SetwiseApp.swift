import SwiftUI
import SwiftData

@main
struct SetwiseApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: [Split.self, Exercise.self, WorkoutSession.self, SetEntry.self])
    }
} 