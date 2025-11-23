//
//  MovieService.swift
//  SwiftUIMovieApp
//

import Foundation

// MARK: - What is URLSession with async/await?
/*
 URLSession is Apple's networking framework that allows you to make HTTP requests.
 With Swift 5.5+, we can use async/await to write asynchronous code that looks synchronous.
 This makes networking code cleaner and easier to read than the old completion handler approach.
 
 The async/await syntax allows us to write asynchronous code that looks like synchronous code,
 making it easier to reason about and reducing callback hell.
 */

// MARK: - API Error Handling
enum MovieAPIError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError:
            return "Failed to decode data"
        }
    }
}

// MARK: - Movie Service
class MovieService {
    // The MovieDB API key - in a real app, this should be stored securely
    private let apiKey = "YOUR_API_KEY_HERE" // Replace with your actual API key
    private let baseURL = "https://api.themoviedb.org/3"
    
    // Create a shared instance of the service
    static let shared = MovieService()
    
    private init() {}
    
    // MARK: - Fetch Popular Movies
    /*
     This function fetches popular movies from The Movie Database API.
     It uses async/await to handle the asynchronous network request.
     */
    func fetchPopularMovies() async throws -> [Movie] {
        // Construct the URL for the API request
        guard let url = URL(string: "\(baseURL)/movie/popular?api_key=\(apiKey)&language=en-US&page=1") else {
            throw MovieAPIError.invalidURL
        }
        
        // Make the network request using URLSession
        let (data, response) = try await URLSession.shared.data(from: url)
        
        // Check if we got a valid HTTP response
        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw MovieAPIError.noData
        }
        
        // Decode the JSON response into our Movie array
        do {
            // The API returns a dictionary with a "results" key containing the movies
            let jsonResult = try JSONSerialization.jsonObject(with: data) as? [String: Any]
            let resultsData = try JSONSerialization.data(withJSONObject: jsonResult?["results"] ?? [])
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase // Convert snake_case to camelCase
            let movies = try decoder.decode([Movie].self, from: resultsData)
            
            return movies
        } catch {
            throw MovieAPIError.decodingError
        }
    }
    
    // MARK: - Fetch Movie by ID
    func fetchMovie(by id: Int) async throws -> Movie {
        guard let url = URL(string: "\(baseURL)/movie/\(id)?api_key=\(apiKey)&language=en-US") else {
            throw MovieAPIError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw MovieAPIError.noData
        }
        
        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            let movie = try decoder.decode(Movie.self, from: data)
            return movie
        } catch {
            throw MovieAPIError.decodingError
        }
    }
    
    // MARK: - Image URL Helper
    func buildImageURL(path: String?, size: String = "w500") -> URL? {
        guard let path = path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/\(size)\(path)")
    }
}