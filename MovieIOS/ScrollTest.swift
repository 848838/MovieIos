import SwiftUI

struct ScrollTest: View {
    let foods = [
        ("Popcorn", "popcorn.fill"),
        ("Coke", "cup.and.saucer.fill"),
        ("Nachos", "triangle.fill"),
        ("Burger", "fork.knife"),
        ("Pizza", "circle.lefthalf.filled"),
        ("Fries", "takeoutbag.and.cup.and.straw.fill")
    ]

    var body: some View {
           ScrollView(.horizontal, showsIndicators: false) {
               HStack(spacing: 15) {
                   ForEach(foods, id: \.0) { food in
                       VStack(spacing: 8) {
                           Image(systemName: food.1)
                               .font(.system(size: 30))
                           Text(food.0)
                               .font(.caption)
                       }
                       .frame(width: 80, height: 90)
                       .background(Color.orange.opacity(0.2))
                       .cornerRadius(12)
                   }
               }
               .padding(.horizontal)
           }
       }
   }


#Preview {
    ScrollTest()
}
