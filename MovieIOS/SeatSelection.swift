import SwiftUI

struct SeatSelection: View {
    var title: String
    @State private var selectedSeats: [Int] = []
    @State private var showConfirm = false
    var time: String
let selectedPrice = 200
    
    let columns = Array(repeating: GridItem(.flexible()), count: 6)

    var body: some View {
        VStack(spacing: 20) {
            Text("Screen this side")
            Text("Showtime: " + time)
                .font(.headline)
                .foregroundStyle(.gray)

            LazyVGrid(columns: columns, spacing: 15) {
                ForEach(1...30, id: \.self) { seat in
                    Image(systemName: "chair.fill")
                        .font(.title)
                        .foregroundStyle(selectedSeats.contains(seat) ? .red : .gray)
                        .onTapGesture {
                            if selectedSeats.contains(seat){
                                selectedSeats.removeAll{$0 == seat}
                            }
                                else{
                                    selectedSeats.append(seat)
                                }
                            }
                        
                }
            }
            .padding()

            Text("Seats selected: \(selectedSeats.count)")
                .font(.headline)
            Text("Total Price: \(selectedSeats.count * selectedPrice)")
                .font(.headline)
            Text("Seats: \(selectedSeats.sorted().map { String($0) }.joined(separator: ", "))")

            Button("Confirm Booking") {
                showConfirm = true
            }
            .font(.headline)
            .foregroundStyle(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(selectedSeats.isEmpty ? Color.gray : Color.red)
            .cornerRadius(12)
            .padding(.horizontal)
            .disabled(selectedSeats.isEmpty)

            Spacer()
        }
        .navigationTitle(title)
        .alert("Booking Confirmed 🎉", isPresented: $showConfirm) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("\(selectedSeats.count) seat(s) booked for \(title)")
        }
    }
}

#Preview {
    NavigationStack {
        SeatSelection(title: "Avengers" , time:"10 AM")
    }
}
