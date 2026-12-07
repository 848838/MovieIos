import SwiftUI

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let genre: String
    let rating: String
    let color: Color
    let poster : String
    var description: String
}


