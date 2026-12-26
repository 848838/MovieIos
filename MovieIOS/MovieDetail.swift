import SwiftUI

struct MovieDetail: View {
    var title: String
    var genre: String
    var rating: String
    var color: Color
    var poster: String
    var description: String
    var year: String
    var duration: String
    var tomato: String
    var longDescription: String
    var cast: [Cast]

    @Binding var bookings: [Booking]
    var goHome: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Color.clear
                    .frame(height: 450)
                    .overlay {
                        Image(poster)
                            .resizable()
                            .scaledToFill()
                    }
                    .clipped()

                Text(title)
                    .font(.system(size: 39))
                    .bold()
                    .padding(.horizontal, 20)

                Text(year + " • " + duration + " • " + genre)
                    .foregroundStyle(color)
                    .padding(.horizontal, 20)
                    .font(.system(size: 19))

                HStack(spacing: 15) {
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        Text(rating + "/10")
                            .bold()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.15))
                    .cornerRadius(10)

                    HStack {
                        Image(systemName: "leaf.fill")
                            .foregroundStyle(.red)
                        Text("Tomato " + tomato)
                            .bold()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.15))
                    .cornerRadius(10)
                }
                .padding(.horizontal, 20)

                Text("About")
                    .font(.headline)
                    .padding(.horizontal, 20)

                Text(longDescription)
                    .font(.system(size: 17))
                    .foregroundStyle(.gray)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)

                Text("Cast")
                    .font(.headline)
                    .padding(.horizontal, 20)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(cast) { actor in
                            VStack(spacing: 6) {
                                AsyncImage(url: URL(string: actor.photo)) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Color.gray.opacity(0.3)
                                }
                                .frame(width: 70, height: 70)
                                .clipShape(Circle())

                                Text(actor.name)
                                    .font(.caption)
                                    .lineLimit(1)
                                    .frame(width: 80)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.bottom, 20)
            }
        }
        .ignoresSafeArea(edges: .top)
        .safeAreaInset(edge: .bottom) {
            NavigationLink("Book Ticket") {
                ShowtimesView(title: title, bookings: $bookings, goHome: goHome)
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(color)
            .cornerRadius(12)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(.background)
        }
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    NavigationStack {
        MovieDetail(
            title: "Avengers", genre: "Action", rating: "8.5", color: .red,
            poster: "avengers", description: "Test", year: "2018",
            duration: "2h 29m", tomato: "85%", longDescription: "Test long text",
            cast: [], bookings: .constant([]), goHome: { }
        )
    }
}
