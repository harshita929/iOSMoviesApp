//
//  ContentView.swift
//  SwiftUIMovieApp
//

import SwiftUI

// MARK: - What is SwiftUI Structure?
/*
 SwiftUI uses a declarative syntax to build user interfaces.
 Views are created by combining smaller views and declaring how they should look and behave.
 The @StateObject attribute creates and manages the lifecycle of an ObservableObject.
 */

// MARK: - Main Content View
struct ContentView: View {
    // Create and manage the view model instance
    @StateObject private var viewModel = MovieViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                // Header
                Text("Popular Movies")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding()
                
                // Handle different loading states
                switch viewModel.loadingState {
                case .idle:
                    // Initial state - show loading indicator
                    loadingView
                case .loading:
                    // Loading state - show spinner
                    loadingView
                case .success:
                    // Success state - show movie list
                    movieListView
                case .error(let message):
                    // Error state - show error message
                    errorView(message: message)
                }
            }
            .navigationTitle("Movies")
            .onAppear {
                Task {
                    await viewModel.fetchMovies()
                }
            }
        }
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        VStack {
            ProgressView("Loading movies...")
                .progressViewStyle(CircularProgressViewStyle())
                .scaleEffect(1.5)
            Text("Fetching the latest popular movies")
                .foregroundColor(.secondary)
                .padding(.top)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Movie List View
    private var movieListView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.movies) { movie in
                    MovieRowView(movie: movie)
                }
            }
            .padding(.horizontal)
        }
    }
    
    // MARK: - Error View
    private var errorView: (String) -> some View = { message in
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundColor(.orange)
                .symbolRenderingMode(.hierarchical)
            
            Text("Oops! Something went wrong")
                .font(.headline)
            
            Text(message)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Button("Retry") {
                Task {
                    await viewModel.fetchMovies()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Movie Row View
struct MovieRowView: View {
    let movie: Movie
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Movie poster
            AsyncImage(url: MovieService.shared.buildImageURL(path: movie.posterPath)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .overlay {
                        Image(systemName: "film")
                            .font(.title)
                            .foregroundColor(.gray)
                    }
            }
            .frame(width: 80, height: 120)
            .clipped()
            .cornerRadius(8)
            
            // Movie details
            VStack(alignment: .leading, spacing: 4) {
                Text(movie.title)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(movie.overview)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
                
                HStack {
                    // Rating
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", movie.voteAverage))
                            .font(.caption)
                    }
                    
                    Spacer()
                    
                    // Release date
                    Text(movie.releaseDate.prefix(4)) // Just the year
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// MARK: - Preview Provider
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}