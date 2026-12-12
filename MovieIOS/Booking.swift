import Foundation
//we can use import Swift also on the top

struct Booking : Identifiable {
    let id = UUID()
        let movie: String
        let time: String
        let seats: String
        let total: Int
    
}
