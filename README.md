# Setwise - Minimalist Workout Companion

A minimalist iOS workout companion app for lifters, built with SwiftUI and SwiftData.

## Features

### MVP Features
- ✅ Create workout splits (name + exercises)
- ✅ Start workout sessions from a split
- ✅ Log sets (reps, weight, optional notes)
- ✅ Display last session notes when starting exercises
- ✅ View last 3 sessions for any exercise
- ✅ Local data storage using SwiftData

### Technical Stack
- **UI Framework**: SwiftUI
- **Navigation**: NavigationStack
- **State Management**: ObservableObject
- **Data Persistence**: SwiftData (iOS 17+)
- **Architecture**: MVVM with ViewModels

## Project Structure

```
Setwise/
├── SetwiseApp.swift           # App entry point
├── Models/                    # Data models
│   ├── Split.swift           # Workout splits
│   ├── Exercise.swift        # Individual exercises
│   ├── WorkoutSession.swift  # Workout sessions
│   └── SetEntry.swift        # Set data
├── ViewModels/               # State management
│   ├── SplitViewModel.swift  # Split operations
│   ├── WorkoutViewModel.swift # Workout session management
│   └── ExerciseViewModel.swift # Exercise logging
├── Views/                    # SwiftUI screens
│   ├── HomeView.swift        # Main screen with splits
│   ├── SplitDetailView.swift # Split details & exercises
│   ├── ExerciseLogView.swift # Set logging interface
│   └── HistoryView.swift     # Exercise history
├── Services/
│   └── StorageService.swift  # Data persistence
└── Resources/                # Assets & theming
    └── Colors.swift          # App color scheme
```

## Navigation Flow

```
Home → Split Detail → Start Workout → Exercise Log → History
```

## Data Models

### Split
- `id`: Unique identifier
- `name`: Split name (e.g., "Push Day", "Pull Day")
- `exercises`: Array of exercises in this split
- `createdAt`: Creation timestamp

### Exercise
- `id`: Unique identifier
- `name`: Exercise name
- `notes`: Array of notes from previous sessions
- `split`: Reference to parent split
- `workoutSessions`: Sessions where this exercise was performed

### WorkoutSession
- `id`: Unique identifier
- `date`: Session date
- `exercisesPerformed`: Array of exercises with their sets
- `createdAt`: Creation timestamp

### SetEntry
- `reps`: Number of repetitions
- `weight`: Weight used (in lbs)
- `note`: Optional note for the set
- `exercisePerformed`: Reference to parent exercise performance

## Setup Instructions

1. **Requirements**: iOS 17.0+ (for SwiftData support)
2. **Open Project**: Open `Setwise.xcodeproj` in Xcode
3. **Build & Run**: Select your target device and run the app
4. **First Launch**: Create your first workout split to get started

## Usage

### Creating Workout Splits
1. Tap the "+" button on the home screen
2. Enter a split name (e.g., "Push Day")
3. Tap "Create"

### Adding Exercises
1. Navigate to a split
2. Tap the "+" button in the toolbar
3. Enter exercise name
4. Tap "Add"

### Starting a Workout
1. Navigate to a split with exercises
2. Tap "Start Workout"
3. Select exercises to perform
4. Log your sets with reps, weight, and notes

### Logging Sets
1. Navigate to an exercise
2. Enter reps and weight
3. Add optional notes
4. Tap "Add Set"
5. Repeat for all sets

### Viewing History
1. From any exercise, tap "History" or "View History"
2. See your last 3 workout sessions
3. Review sets, weights, and notes from previous workouts

## Development Notes

- **SwiftData**: Uses the new SwiftData framework for local storage
- **MVVM Architecture**: Clean separation of concerns with ViewModels
- **NavigationStack**: Modern navigation with deep linking support
- **ObservableObject**: Reactive state management throughout the app

## Future Enhancements

- [ ] Workout templates
- [ ] Progress tracking and charts
- [ ] Rest timer
- [ ] Exercise library
- [ ] Export/import functionality
- [ ] Cloud sync
- [ ] Apple Watch companion app

## Contributing

This is an MVP scaffold. Feel free to build upon this foundation to add new features and improvements. 