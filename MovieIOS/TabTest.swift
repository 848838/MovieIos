import SwiftUI

struct TabTest: View {
    var body: some View {
        TabView {
            Text("Home page")
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            Text("Bookings page")
                .tabItem {
                    Image(systemName: "ticket")
                    Text("Bookings")
                }
        }
    }
}

#Preview {
    TabTest()
}
