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
            Color.clear
                .frame(height: 130)
                .overlay {
                    Image(poster)
                        .resizable()
                        .scaledToFill()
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
    let genres = ["All", "Action", "Sci-Fi", "Drama"]
    let movies = [
        Movie(title: "Avengers", genre: "Action", rating: "8.5", color: .red, poster: "avengers", description: "Earth's heroes team up to stop a huge alien attack.", year: "2018", duration: "2h 29m", tomato: "85%", longDescription: "When the Mad Titan Thanos comes to collect the Infinity Stones, the Avengers must join forces with new allies. Together they fight across Earth and space to protect half of all life in the universe."),
        Movie(title: "Inception", genre: "Sci-Fi", rating: "8.8", color: .blue, poster: "inception", description: "A thief enters people's dreams to steal their secrets.", year: "2010", duration: "2h 28m", tomato: "87%", longDescription: "A skilled thief steals secrets by entering people's dreams. He is offered one last job: plant an idea in a target's mind. To do it, his team must go dream within a dream, where time and danger grow at every level."),
        Movie(title: "Interstellar", genre: "Sci-Fi", rating: "8.7", color: .purple, poster: "interstellar", description: "Astronauts travel through space to find a new home for humans.", year: "2014", duration: "2h 49m", tomato: "73%", longDescription: "Earth is dying and food is running out. A former pilot joins a team of astronauts who travel through a wormhole to search distant planets for a new home, while his daughter waits for him back on Earth."),
        Movie(title: "Batman", genre: "Action", rating: "9.0", color: .orange, poster: "batman", description: "A masked hero fights crime to protect Gotham City.", year: "2008", duration: "2h 32m", tomato: "94%", longDescription: "Batman faces his greatest test when a chaotic criminal called the Joker spreads fear across Gotham City. The hero must decide how far he will go to stop him, and what it will cost the city he protects."),
        Movie(title: "Joker", genre: "Drama", rating: "8.4", color: .green, poster: "joker", description: "A lonely man slowly turns into a dangerous criminal.", year: "2019", duration: "2h 02m", tomato: "68%", longDescription: "A struggling clown lives with his mother and dreams of making people laugh. Ignored and mistreated by society, he slowly loses his grip and becomes the violent figure the city comes to fear."),
        Movie(title: "Dune", genre: "Sci-Fi", rating: "8.0", color: .brown, poster: "dune", description: "A young man fights for control of a desert planet.", year: "2021", duration: "2h 35m", tomato: "83%", longDescription: "A gifted young heir travels with his family to the dangerous desert planet Arrakis, the only source of a precious spice. When betrayal strikes, he must survive and unite the people of the desert.")
    ]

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
                            MovieDetail(title: movie.title, genre: movie.genre, rating: movie.rating, color: movie.color, poster: movie.poster, description: movie.description, year: movie.year, duration: movie.duration, tomato: movie.tomato, longDescription: movie.longDescription, bookings: $bookings, goHome: { stackID = UUID() })
                        } label: {
                            MovieCard(title: movie.title, genre: movie.genre, rating: movie.rating, color: movie.color, poster: movie.poster, description: movie.description)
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
