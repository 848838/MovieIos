import SwiftUI

struct CounterTest: View {
    @State var count = 0

    var body: some View {
        VStack(spacing: 20) {
            Text("Count: \(count)")
                .font(.largeTitle)

            Button("Add 1") {
                count = count + 1
            }
        }
    }
}

#Preview {
    CounterTest()
}
