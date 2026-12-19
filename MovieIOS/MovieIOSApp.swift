import SwiftUI

@main
struct MovieIOSApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Home", systemImage: "house") {
                    ContentView()
                }

                Tab("Bookings", systemImage: "ticket") {
                    Text("Bookings page")
                    
                }

                Tab("SearchMovie", systemImage: "magnifyingglass", role: .search) {
                    Text("Search pages")
                }
            }
        }
    }
}
