import SwiftUI

struct ShowtimesView: View {
    var title: String
    
    
    @State private var selectedDate = "19"
    @State private var selectedFilter = "All"
    let days = [
        ("SAT", "19"), ("SUN", "20"), ("MON", "21"),
        ("TUE", "22"), ("WED", "23"), ("THU", "24"), ("FRI", "25")
    ]
    let filters = ["All", "Cancellable", "3D", "Dolby", "₹0 - ₹400"]
    
    
    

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
        }
        
        
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ShowtimesView(title: "Avengers")
    }
}
