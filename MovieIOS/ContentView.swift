import SwiftUI


struct MovieCard: View {
    var title: String
    var genre: String
    var rating: String
    var color : Color
    var poster :String
    var description :String
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(poster)
                .resizable()
                .scaledToFill()
                .frame(height: 90)
                .frame(maxWidth: .infinity)
                .clipped()
                .cornerRadius(7)

            Text(title)
                .font(.system(size: 25))
                .lineLimit(1)
                .bold()

            HStack {
                Text(genre)
                Text("⭐ " + rating)
            }
         
            .padding(.horizontal, 20)
            .foregroundStyle(.gray)
        }
        .padding()
        .background(Color.gray.opacity(0.15))
        .cornerRadius(15)
    }
}
struct ContentView: View {
    @State private var bookings:[Booking] = []
    @State private var searchText = ""
    let movies = [
        Movie(title: "Avengers", genre: "Action", rating: "8.5", color: .red, poster: "avengers", description: "Earth's heroes team up to stop a huge alien attack."),
        Movie(title: "Inception", genre: "Sci-Fi", rating: "8.8", color: .blue, poster: "inception", description: "A thief enters people's dreams to steal their secrets."),
        Movie(title: "Interstellar", genre: "Sci-Fi", rating: "8.7", color: .purple, poster: "interstellar", description: "Astronauts travel through space to find a new home for humans."),
        Movie(title: "Batman", genre: "Action", rating: "9.0", color: .orange, poster: "batman", description: "A masked hero fights crime to protect Gotham City."),
        Movie(title: "Joker", genre: "Drama", rating: "8.4", color: .green, poster: "joker", description: "A lonely man slowly turns into a dangerous criminal."),
        Movie(title: "Dune", genre: "Sci-Fi", rating: "8.0", color: .brown, poster: "dune", description: "A young man fights for control of a desert planet.")
    ]
    let columns = Array(repeating: GridItem(.flexible(), spacing: 15), count: 2)
//    search filter for movies
    var filterMovies : [Movie]{
        if searchText.isEmpty{
            return movies
        }
        else {
            return movies.filter { $0.title.lowercased().contains(searchText.lowercased()) }

        }
    }
      
    var body: some View {
        NavigationStack {
 
            ScrollView {
                Color.red
                    .frame(height: 300)
                    .overlay {
                        Image("batman")
                            .resizable()
                            .scaledToFill()
                            .frame(height: 500)
                            .clipped()
          
                    }
                    .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 30, bottomTrailingRadius: 30))
                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(filterMovies) { movie in
                        NavigationLink {
                            MovieDetail(title: movie.title, genre: movie.genre, rating: movie.rating, color: movie.color, poster: movie.poster, description: movie.description, bookings: $bookings)
                        } label: {
                            MovieCard(title: movie.title, genre: movie.genre, rating: movie.rating, color: movie.color, poster: movie.poster , description: movie.description )
                        }
                        .buttonStyle(.plain)
                    }
             
                }
               
                .padding()


            }
            .ignoresSafeArea(edges: .top)

            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search movies")
            .toolbar {
                NavigationLink {
                    MyBookings(bookings: bookings)
                } label: {
                    Image(systemName: "ticket")
                }
            }
            .tint(.red)
        }
    }
}
#Preview {
    ContentView()
}
