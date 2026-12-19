import SwiftUI

struct SearchMovie: View {
    var movies: [Movie]
    @State private var searchText = ""

    var results: [Movie] {
        if searchText.isEmpty {
            return movies
        } else {
            return movies.filter { $0.title.lowercased().contains(searchText.lowercased()) }
        }
    }

    var body: some View {
        NavigationStack {
            List(results) { movie in
                HStack {
                    Image(movie.poster)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 60, height: 80)
                        .clipped()
                        .cornerRadius(8)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(movie.title)
                            .font(.headline)
                        Text(movie.genre)
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                }
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search movies")
        }
    }
}

let movies = [
    Movie(title: "Avengers", genre: "Action", rating: "8.5", color: .red, poster: "avengers", description: "Test", year: "2018", duration: "2h 29m", tomato: "85%", longDescription: "Test"),
    Movie(title: "Batman", genre: "Action", rating: "9.0", color: .orange, poster: "batman", description: "Test", year: "2008", duration: "2h 32m", tomato: "94%", longDescription: "Test")
]
