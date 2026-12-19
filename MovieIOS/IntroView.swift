import SwiftUI

struct IntroView: View {
    var body: some View {
        ZStack {
            Color.red
                .ignoresSafeArea()

            VStack(spacing: 15) {
                Image(systemName: "film")
                    .font(.system(size: 80))
                    .foregroundStyle(.white)

                Text("MovieIOS")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    IntroView()
}
