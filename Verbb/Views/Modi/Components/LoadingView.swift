import SwiftUI

struct LoadingView: View {
    
    @State private var isAnimating = false
    
    var body: some View {
        VStack {
            Image("Logo")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: isAnimating ? 100 : 150)
                .opacity(isAnimating ? 0.2 : 1.0)
//            Text("Verbb")
//                .font(.system(size: isAnimating ? 30 : 40 , weight: .bold))
//                .foregroundStyle(Color.lilac)
//                .opacity(isAnimating ? 0.2 : 1.0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
        .onAppear {
            withAnimation(Animation.easeInOut(duration: 1.0).repeatForever()) {
                self.isAnimating = true
            }
        }
    }
}

#Preview {
    LoadingView()
}
