# SwiftUI Movie App Tutorial

This is a complete step-by-step tutorial for building a SwiftUI movie listing app using modern Swift techniques. The app demonstrates the MVVM (Model-View-ViewModel) pattern with async/await networking.

## Project Structure

```
SwiftUIMovieApp/
├── Movie.swift           # Data model
├── MovieService.swift    # Networking layer
├── MovieViewModel.swift  # Business logic layer
├── ContentView.swift     # Main UI and MovieRowView
├── SwiftUIMovieApp.swift # App entry point
└── README.md            # This file
```

## Step-by-Step Breakdown

### Step 1: Create the Movie model (Movie.swift)

**What is a Model?**
A Model in iOS development represents the data layer of your application. It defines the structure of your data and how it should be stored, retrieved, and manipulated. In SwiftUI apps, models are typically structs that conform to protocols like Codable for JSON parsing.

**Key Features:**
- Conforms to `Codable` for JSON serialization/deserialization
- Conforms to `Identifiable` for use with SwiftUI's List/ForEach
- Uses `CodingKeys` to map JSON keys to Swift properties
- Includes sample data for testing and previews

### Step 2: Build Networking using async/await (MovieService.swift)

**What is URLSession with async/await?**
URLSession is Apple's networking framework that allows you to make HTTP requests. With Swift 5.5+, we can use async/await to write asynchronous code that looks synchronous. This makes networking code cleaner and easier to read than the old completion handler approach.

**Key Features:**
- Uses modern `async/await` syntax
- Implements proper error handling with custom error types
- Singleton pattern for shared service instance
- JSON decoding with key conversion strategy
- Helper functions for building image URLs

### Step 3: Create the ViewModel (MovieViewModel.swift)

**What is ObservableObject?**
ObservableObject is a protocol that makes your class observable by SwiftUI views. When properties marked with @Published change, the views that use this object will automatically update. This is the core of SwiftUI's reactive programming model.

**Key Features:**
- Conforms to `ObservableObject` protocol
- Uses `@Published` properties to trigger view updates
- Implements `@MainActor` for UI updates on main thread
- Manages loading states (idle, loading, success, error)
- Handles async operations and error propagation
- Encapsulates business logic separate from UI

### Step 4: Build the UI (ContentView.swift)

**What is SwiftUI Structure?**
SwiftUI uses a declarative syntax to build user interfaces. Views are created by combining smaller views and declaring how they should look and behave. The @StateObject attribute creates and manages the lifecycle of an ObservableObject.

**Key Features:**
- Uses `@StateObject` to manage ViewModel lifecycle
- Implements different UI states for loading, success, and error
- Uses `AsyncImage` for efficient image loading
- Responsive layout with `LazyVStack` for performance
- Proper error handling with retry functionality
- Clean, modular architecture with separate views

## Best Practices Demonstrated

1. **Separation of Concerns**: Each component has a clear responsibility
   - Model: Data structure
   - Service: Networking
   - ViewModel: Business logic and state management
   - View: Presentation and user interaction

2. **Modern Swift Conventions**:
   - Async/await for networking
   - Property wrappers (@StateObject, @Published)
   - Protocol-oriented programming
   - Error handling with Result types

3. **UI/UX Considerations**:
   - Loading states for better user experience
   - Error handling with user-friendly messages
   - Placeholder images during loading
   - Responsive layout

4. **Performance**:
   - Lazy loading with LazyVStack
   - Efficient image loading with AsyncImage
   - Proper memory management with weak references

## How to Use This Code

1. Replace `YOUR_API_KEY_HERE` in MovieService.swift with your actual The Movie Database API key
2. Run the project in Xcode
3. The app will fetch and display popular movies from the API

## API Setup

To use this app with real data:
1. Sign up at [The Movie Database (TMDb)](https://www.themoviedb.org/)
2. Get your API key from your account settings
3. Replace `YOUR_API_KEY_HERE` in MovieService.swift with your actual API key

## Key SwiftUI Concepts Covered

- **@StateObject**: Creates and manages ObservableObject instances
- **@Published**: Triggers view updates when values change
- **@MainActor**: Ensures UI updates happen on main thread
- **AsyncImage**: Efficiently loads and displays remote images
- **NavigationView/NavigationStack**: Handles navigation between views
- **LazyVStack**: Efficiently loads views as needed
- **ForEach**: Creates dynamic lists from collections
- **EnvironmentObject**: Passes data down the view hierarchy

This tutorial provides a solid foundation for building SwiftUI apps with modern Swift patterns and best practices!