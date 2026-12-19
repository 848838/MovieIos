import SwiftUI

struct SeatSelection: View {
    var title: String
    var time: String
    @State private var selectedSeats: [Int] = []
    @State private var showPage = false
    @Binding var bookings : [Booking]
    var goHome: () -> Void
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

    func seatColor(for seat: Int) -> Color {
        if soldSeats.contains(seat) {
            return Color.gray.opacity(0.3)
        } else if selectedSeats.contains(seat) {
            return Color.red
        } else {
            return Color.clear
        }
    }

    func seatBorder(for seat: Int) -> Color {
        if soldSeats.contains(seat) {
            return Color.clear
        } else {
            return Color.green
        }
    }

    var totalPrice: Int {
        var total = 0
        for seat in selectedSeats {
            total = total + price(for: seat)
        }
        return total
    }

    var seatText: String {
        selectedSeats.sorted().map { String($0) }.joined(separator: ", ")
    }

    var body: some View {
        VStack(spacing: 20) {
            VStack(spacing: 6) {
                UnevenRoundedRectangle(bottomLeadingRadius: 60, bottomTrailingRadius: 60)
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 12)
                    .padding(.horizontal, 30)

                Text("SCREEN THIS SIDE")
                    .font(.caption2)
                    .foregroundStyle(.gray)
            }
            .padding(.top, 10)

            HStack(spacing: 20) {
                HStack {
                    RoundedRectangle(cornerRadius: 3)
                        .stroke(Color.green, lineWidth: 1)
                        .frame(width: 16, height: 16)
                    Text("Free")
                }
                HStack {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.red)
                        .frame(width: 16, height: 16)
                    Text("Selected")
                }
                HStack {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 16, height: 16)
                    Text("Sold")
                }
            }
            .font(.caption)

            Text(title + " at " + time)
                .font(.headline)
                .foregroundStyle(.gray)

            LazyVGrid(columns: columns, spacing: 15) {
                ForEach(1...35, id: \.self) { seat in
                    Text("\(seat)")
                        .font(.caption)
                        .frame(width: 40, height: 40)
                        .foregroundStyle(selectedSeats.contains(seat) ? Color.white : Color.primary)
                        .background(seatColor(for: seat))
                        .overlay(
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(seatBorder(for: seat), lineWidth: 1)
                        )
                        .cornerRadius(6)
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

            Spacer()
        }
        .safeAreaInset(edge: .bottom) {
            VStack(spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(selectedSeats.isEmpty ? "No seats selected" : "Seats: " + seatText)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                        Text("₹\(totalPrice)")
                            .font(.title2)
                            .bold()
                    }
                    Spacer()
                }

                Button("Confirm Booking") {
                    let ticket = Booking(movie: title, time: time, seats: seatText, total: totalPrice)
                    bookings.append(ticket)
                    showPage = true
                }
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(selectedSeats.isEmpty ? Color.gray : Color.red)
                .cornerRadius(12)
                .disabled(selectedSeats.isEmpty)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(.background)
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $showPage) {
            BookingConfirmed(
                title: title,
                time: time,
                seats: seatText,
                total: totalPrice,
                goHome: goHome
            )
        }
    }
}

#Preview {
    NavigationStack {
        SeatSelection(title: "Avengers", time: "10 AM", bookings: .constant([]) , goHome: { })
    }
}
