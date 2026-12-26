import SwiftUI


struct MovieCard: View {
    var title: String
    var genre: String
    var rating: String
    var color : Color
    var poster :String
    var description :String
    var cast: [Cast]
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Color.clear
                .frame(height: 130)
                .overlay {
                    AsyncImage(url: URL(string: poster)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                }
                .clipped()
                .cornerRadius(7)
            Text(title)
                .font(.system(size: 18))
                .lineLimit(1)
                .bold()

            HStack {
                Text(genre)
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                Text(rating)
            }
            .font(.caption)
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
    @State private var selectedGenre = "All"
    @State private var stackID = UUID()
    let movies = allMovies
    let genres = ["All", "Action", "Sci-Fi", "Drama"]
    

    let columns = Array(repeating: GridItem(.flexible(), spacing: 15), count: 2)
    let foods = [
        ("Popcorn", "popcorn.fill", "₹250"),
        ("Coke", "cup.and.saucer.fill", "₹120"),
        ("Nachos", "triangle.fill", "₹200"),
        ("Burger", "fork.knife", "₹180"),
        ("Pizza", "circle.lefthalf.filled", "₹300"),
        ("Fries", "takeoutbag.and.cup.and.straw.fill", "₹150")
    ]

    var filterMovies: [Movie] {
        var result = movies

        if selectedGenre != "All" {
            result = result.filter { $0.genre == selectedGenre }
        }

        if !searchText.isEmpty {
            result = result.filter { $0.title.lowercased().contains(searchText.lowercased()) }
        }

        return result
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                Color.red
                    .frame(height: 400)
                    .overlay {
                        Image("avengers")
                        Image("avengers")
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity)
                            .frame(height: 400)
                            .clipped()
                    }
                    .overlay {
                        LinearGradient(colors: [.clear, .black.opacity(0.7)],
                                       startPoint: .top, endPoint: .bottom)
                    }
                    .overlay(alignment: .bottomLeading) {
                        Text("It All Starts Here")
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                    }
                    .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 30, bottomTrailingRadius: 30))

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(genres, id: \.self) { genre in
                            Button {
                                selectedGenre = genre
                            } label: {
                                Text(genre)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .foregroundStyle(selectedGenre == genre ? .white : .primary)
                                    .background(selectedGenre == genre ? Color.red : Color.gray.opacity(0.2))
                                    .clipShape(Capsule())
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 15)
                }
                Image("adbanner")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 120)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .cornerRadius(15)
                    .padding(.horizontal)
                    .padding(.top, 15)
                
                Text("Food & Beverages")
                    .font(.title3)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top, 15)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(foods, id: \.0) { food in
                            VStack(spacing: 10) {
                                Image(systemName: food.1)
                                    .font(.system(size: 32))
                                    .foregroundStyle(.white)
                                    .frame(width: 70, height: 70)
                                    .background(Color.orange)
                                    .clipShape(Circle())

                                Text(food.0)
                                    .font(.subheadline)
                                    .bold()

                                Text(food.2)
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }
                            .frame(width: 110)
                            .padding(.vertical, 14)
                            .background(Color.white)
                            .cornerRadius(16)
                            .shadow(color: .black.opacity(0.1), radius: 6, y: 3)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }
                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(filterMovies) { movie in
                        NavigationLink {
                            MovieDetail(title: movie.title, genre: movie.genre, rating: movie.rating, color: movie.color, poster: movie.poster, description: movie.description, year: movie.year, duration: movie.duration, tomato: movie.tomato, longDescription: movie.longDescription, cast: movie.cast, bookings: $bookings, goHome: { stackID = UUID() })
                        } label: {
                            MovieCard(title: movie.title, genre: movie.genre, rating: movie.rating, color: movie.color, poster: movie.poster, description: movie.description, cast: movie.cast)
                        }
                        .buttonStyle(.plain)
                    }
                }
                
                .padding()
                Text("Special Credit Card")
                    .font(.title3)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                
                Image("cardoffer")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .cornerRadius(15)
                    .padding(.horizontal)
                    .padding(.top, 15)
                
            }
            .ignoresSafeArea(edges: .top)
            .navigationBarTitleDisplayMode(.inline)

        }
        .id(stackID)

    }
    
}

#Preview {
    TabView {
        Tab("Home", systemImage: "house") {
            ContentView()
        }

        Tab("Bookings", systemImage: "ticket") {
            Text("Bookings page")
        }

        Tab("SearchMovie", systemImage: "magnifyingglass", role: .search) {
            SearchMovie(movies: allMovies)

        }
    }
}
