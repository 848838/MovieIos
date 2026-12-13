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

                Tab("Search", systemImage: "magnifyingglass", role: .search) {
                    Text("Search page")
                }
            }
        }
    }
}
