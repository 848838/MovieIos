import SwiftUI

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let genre: String
    let rating: String
    let color: Color
    let poster: String
    let description: String
    let year: String
    let duration: String
    let tomato: String
    let longDescription: String
    let cast: [Cast]
}
struct Cast: Identifiable {
    let id = UUID()
    let name: String
    let photo: String   // a web link (URL) as text
}
