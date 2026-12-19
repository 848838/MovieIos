import SwiftUI

struct BookingConfirmed: View {
    var title: String
    var time: String
    var seats: String
    var total: Int
    var goHome: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.green)

            Text("Payment Done")
                .font(.title)
                .bold()

            Text("Your booking is confirmed")
                .foregroundStyle(.gray)

            VStack(spacing: 14) {
                HStack {
                    Text("Movie").foregroundStyle(.gray)
                    Spacer()
                    Text(title).bold()
                }
                HStack {
                    Text("Showtime").foregroundStyle(.gray)
                    Spacer()
                    Text(time).bold()
                }
                HStack {
                    Text("Seats").foregroundStyle(.gray)
                    Spacer()
                    Text(seats).bold()
                }
                HStack {
                    Text("Payment").foregroundStyle(.gray)
                    Spacer()
                    Text("UPI (demo)").bold()
                }
                HStack {
                    Text("Amount paid").foregroundStyle(.gray)
                    Spacer()
                    Text("₹\(total)").bold()
                }
            }
            .padding()
            .background(Color.gray.opacity(0.15))
            .cornerRadius(15)
            .padding(.horizontal, 20)

            Spacer()
        }
        .padding(.top, 60)
        .navigationBarBackButtonHidden(true)
        .safeAreaInset(edge: .bottom) {
            Button("Explore More"){
                goHome()
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.red)
            .cornerRadius(12)
            .padding(.horizontal, 20)
            .background(.background)
        }
        
    }
}

#Preview {
    BookingConfirmed(title: "Avengers", time: "10 AM", seats: "3, 15", total: 350, goHome: {})
}
