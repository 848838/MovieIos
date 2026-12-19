import SwiftUI

struct ShowtimesView: View {
    var title: String
    @Binding var bookings: [Booking]
    var goHome: () -> Void
    @State private var selectedDate = "19"
    @State private var selectedFilter = "All"
    let days = [
        ("SAT", "19"), ("SUN", "20"), ("MON", "21"),
        ("TUE", "22"), ("WED", "23"), ("THU", "24"), ("FRI", "25")
    ]
    let filters = ["All", "Cancellable", "3D", "Dolby", "₹0 - ₹400"]
    
    
    let cinemas = [
        ("PVR: Vegas Dwarka", ["01:05 PM", "01:25 PM", "04:30 PM", "04:50 PM", "07:55 PM", "08:15 PM"]),
        ("Cinepolis: Pacific NSP2", ["12:55 PM", "01:25 PM", "02:20 PM", "04:20 PM", "05:40 PM"]),
        ("G3S Cinemas: Rohini", ["03:00 PM", "09:00 PM"])
    ]
    let timeColumns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 3)

    var body: some View {
        VStack(alignment: .leading) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 0) {
                    ForEach(days, id: \.1) { day in
                        VStack(spacing: 4) {
                            Text(day.0)
                                .font(.caption)
                            Text(day.1)
                                .font(.title2)
                                .bold()
                            Text("DEC")
                                .font(.caption2)
                        }
                        
                        
                        .frame(width: 70, height: 80)
                        .foregroundStyle(selectedDate == day.1 ? .white : .primary)
                        .background(selectedDate == day.1 ? Color.red : Color.clear)
                        .onTapGesture {
                            selectedDate = day.1
                        }
                    }
                }
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(filters, id: \.self) { filter in
                        Text(filter)
                            .font(.subheadline)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .foregroundStyle(selectedFilter == filter ? .white : .primary)
                            .background(selectedFilter == filter ? Color.red : Color.gray.opacity(0.15))
                            .clipShape(Capsule())
                            .onTapGesture {
                                selectedFilter = filter
                            }
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 10)
            }

            Spacer()
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    ForEach(cinemas, id: \.0) { cinema in
                        VStack(alignment: .leading, spacing: 12) {
                            Text(cinema.0)
                                .font(.headline)

                            LazyVGrid(columns: timeColumns, spacing: 10) {
                                ForEach(cinema.1, id: \.self) { time in
                                    NavigationLink {
                                        SeatSelection(title: title, time: time, bookings: $bookings, goHome: goHome)
                                    } label: {
                                        Text(time)
                                            .font(.subheadline)
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, 12)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 6)
                                                    .stroke(Color.green, lineWidth: 1)
                                            )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
        
        
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ShowtimesView(title: "Avengers", bookings: .constant([]), goHome: { })
    }
}
