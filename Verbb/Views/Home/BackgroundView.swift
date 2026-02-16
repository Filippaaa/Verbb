import SwiftUI

struct BackgroundView: View {
    
    var body: some View {
        
        Image("Background_1")
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: UIScreen.main.bounds.width)
            .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    BackgroundView()
}
