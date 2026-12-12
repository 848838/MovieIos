import SwiftUI

struct SeatSelection: View {
    var title: String
    var time: String
    @State private var selectedSeats: [Int] = []
    @State private var showConfirm = false
    @Binding var bookings : [Booking]
    @Environment(\.dismiss) private var dismiss

    let soldSeats = [4, 6, 2, 9]
    let columns = Array(repeating: GridItem(.flexible()), count: 6)

    func price(for seat: Int) -> Int {
        if seat <= 12 {
            return 150
        } else if seat <= 18 {
            return 200
        } else {
            return 250
        }
    }

    var totalPrice: Int {
        var total = 0
        for seat in selectedSeats {
            total = total + price(for: seat)
        }
        return total
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Screen this side")
                .foregroundStyle(.gray)

            HStack(spacing: 20) {
                HStack {
                    Image(systemName: "chair.fill").foregroundStyle(.gray)
                    Text("Free")
                }
                HStack {
                    Image(systemName: "chair.fill").foregroundStyle(.red)
                    Text("Selected")
                }
                HStack {
                    Image(systemName: "chair.fill").foregroundStyle(.black)
                    Text("Sold")
                }
            }
            .font(.caption)

            Text(title + " at " + time)

                .font(.headline)
                .foregroundStyle(.gray)

            LazyVGrid(columns: columns, spacing: 15) {
                ForEach(1...30, id: \.self) { seat in
                    VStack(spacing: 2) {
                        Image(systemName: "chair.fill")
                            .font(.title)
                            .foregroundStyle(soldSeats.contains(seat) ? .black : (selectedSeats.contains(seat) ? .red : .gray))

                        Text("₹\(price(for: seat))")
                            .font(.caption2)
                            .foregroundStyle(.gray)
                    }
                    .onTapGesture {
                        if soldSeats.contains(seat) {
                            return
                        }
                        if selectedSeats.contains(seat) {
                            selectedSeats.removeAll { $0 == seat }
                        } else {
                            selectedSeats.append(seat)
                        }
                    }
                }
            }
            .padding()

            Text("Seats selected: \(selectedSeats.count)")
                .font(.headline)

            Text("Total Price: \(totalPrice)")
                .font(.headline)

            Text("Seats: \(selectedSeats.sorted().map { String($0) }.joined(separator: ", "))")
                .foregroundStyle(.gray)

            Spacer()
        }
        .safeAreaInset(edge: .bottom) {
            Button("Confirm Booking") {
                showConfirm = true
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(selectedSeats.isEmpty ? Color.gray : Color.red)
            .cornerRadius(12)
            .padding(.horizontal)
            .disabled(selectedSeats.isEmpty)
        }
        .navigationTitle(title)
        .alert("Booking Confirmed 🎉", isPresented: $showConfirm) {
            Button("OK", role: .cancel) {
                let seatText = selectedSeats.sorted().map { String($0) }.joined(separator: ", ")
                let ticket = Booking(movie: title, time: time, seats: seatText, total: totalPrice)
                bookings.append(ticket)
                selectedSeats = []
                dismiss()
            }
        } message: {
            Text("Seats: \(selectedSeats.sorted().map { String($0) }.joined(separator: ", ")). Total: ₹\(totalPrice)")
        }
    }
}

#Preview {
    NavigationStack {
        SeatSelection(title: "Avengers", time: "10 AM", bookings: .constant([]))

    }
}
