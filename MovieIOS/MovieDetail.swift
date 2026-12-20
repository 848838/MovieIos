import SwiftUI

struct MovieDetail : View {

    var title: String
    var genre: String
    var rating: String
    var color : Color
    var poster : String
    var description :String
    var year: String
    var duration: String
    var tomato: String
    var longDescription: String

    @Binding var bookings: [Booking]
    var goHome: () -> Void
    @State private var selectedTime = "10 AM"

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

                Text("Showtimes")
                    .font(.headline)
                    .padding(.horizontal, 20)

                HStack {
                    ForEach(["11 AM", "5 PM", "7 PM"], id: \.self) { time in
                        Button(time) {
                            selectedTime = time
                        }
                        .padding()
                        .background(selectedTime == time ? color : Color.gray.opacity(0.2))
                        .foregroundStyle(selectedTime == time ? .white : .primary)
                        .cornerRadius(10)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .ignoresSafeArea(edges: .top)
        .safeAreaInset(edge: .bottom) {
            NavigationLink("Book Ticket") {
                ShowtimesView(title: title, bookings: $bookings
                ,
                              goHome: goHome
                )
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(color)
            .cornerRadius(12)
            .padding(.horizontal, 20)
            .background(.background)
            
        }
        .toolbar(.hidden, for: .tabBar)

    }
}

#Preview {
    MovieDetail(title: "Avengers", genre: "Action", rating: "8.5", color: .red, poster: "avengers", description: "Test", year: "2018", duration: "2h 29m", tomato: "85%", longDescription: "Test long text", bookings: .constant([]) , goHome: { })
}
