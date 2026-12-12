import SwiftUI

struct MyBookings: View {
    var bookings: [Booking]

    var body: some View {
        List(bookings) { ticket in
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Image(systemName: "ticket.fill")
                        .foregroundStyle(.red)
                    Text(ticket.movie)
                        .font(.headline)
                }
                Text("Time: " + ticket.time)
                Text("Seats: " + ticket.seats)
                Text("Total: ₹\(ticket.total)")
            }
        }
        .navigationTitle("My Bookings (\(bookings.count))")
    }
}

#Preview {
    NavigationStack {
        MyBookings(bookings: [
            Booking(movie: "Batman", time: "10 AM", seats: "3, 15", total: 350)
        ])
    }
}
