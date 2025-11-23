//
//  MovieViewModel.swift
//  SwiftUIMovieApp
//

import Foundation
import SwiftUI

// MARK: - What is ObservableObject?
/*
 ObservableObject is a protocol that makes your class observable by SwiftUI views.
 When properties marked with @Published change, the views that use this object will automatically update.
 This is the core of SwiftUI's reactive programming model.
 
 @MainActor ensures that UI-related updates happen on the main thread,
 which is required for all UI updates in iOS.
 */

// MARK: - Loading and Error States
enum LoadingState {
    case idle        // Initial state
    case loading     // Loading data
    case success     // Data loaded successfully
    case error(String) // Error occurred with message
}

// MARK: - Movie View Model
@MainActor
class MovieViewModel: ObservableObject {
    // Published properties that trigger view updates when changed
    @Published var movies: [Movie] = []
    @Published var loadingState: LoadingState = .idle
    @Published var errorMessage: String = ""
    
    // Service instance to handle network requests
    private let movieService = MovieService.shared
    
    // MARK: - Fetch Movies Function
    func fetchMovies() async {
        // Update loading state
        loadingState = .loading
        
        do {
            // Fetch movies from the service
            let fetchedMovies = try await movieService.fetchPopularMovies()
            
            // Update the movies array and loading state
            movies = fetchedMovies
            loadingState = .success
        } catch {
            // Handle any errors that occurred during the fetch
            errorMessage = error.localizedDescription
            loadingState = .error(error.localizedDescription)
        }
    }
    
    // MARK: - Get Image URL Helper
    func getImageURL(path: String?, size: String = "w500") -> URL? {
        return movieService.buildImageURL(path: path, size: size)
    }
    
    // MARK: - Get Movie Detail
    func getMovieDetail(movieId: Int) async -> Movie? {
        do {
            let movie = try await movieService.fetchMovie(by: movieId)
            return movie
        } catch {
            print("Error fetching movie detail: \(error)")
            return nil
        }
    }
}

// MARK: - Preview Provider
struct MovieViewModel_Previews: PreviewProvider {
    static var previews: some View {
        // Create a preview instance with sample data
        let viewModel = MovieViewModel()
        viewModel.movies = Movie.sampleMovies
        viewModel.loadingState = .success
        
        return ContentView()
            .environmentObject(viewModel)
    }
}