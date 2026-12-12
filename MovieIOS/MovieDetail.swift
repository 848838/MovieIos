import SwiftUI


struct MovieDetail : View {
    
    var title: String
    var genre: String
    var rating: String
    var color : Color
    var poster : String
    var description :String
    @Binding var bookings: [Booking]
    @State private var selectedTime = "10 AM"
    var body: some View {
        
        ScrollView {
            VStack(alignment:.leading,  spacing: 12) {
                Image(poster)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 450)
                    .clipped()
                    .frame(maxWidth: .infinity)

                Text(title)
                    .font(.system(size: 39))
                    .bold()
                    .padding(.horizontal, 20)

                Text(genre)
                    .foregroundStyle(color)
                    .padding(.horizontal, 20)
                    .font(.system(size: 19))

                HStack {
                    ForEach(["10 AM", "2 PM", "6 PM"], id: \.self) { time in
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
            Text(description)
                .font(.system(size: 20))
                .padding(.horizontal, 20)
        }
        .ignoresSafeArea(edges: .top)
        .safeAreaInset(edge:.bottom){
            NavigationLink("Book Ticket"){
                SeatSelection(title: title , time: selectedTime , bookings: $bookings)
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(color)
            .cornerRadius(12)
            .padding(.horizontal, 20)
        }
        }

    }

#Preview {
    MovieDetail(title: "Avengers", genre: "Action", rating: "8.5", color: .red, poster: "avengers", description: "Test", bookings: .constant([]))
}
