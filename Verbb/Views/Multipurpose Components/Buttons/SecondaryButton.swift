import SwiftUI

struct SecondaryButton: View {
    
    var text: String
    var action: () -> Void
    
    var body: some View {
        Text(text)
            .foregroundColor(Color.lilac)
            .frame(width: bigButtonWidth, height: smallButtonHeight)
            .background(.white)
            .cornerRadius(30)
            .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
            .onTapGesture(perform: action)
    }
}


#Preview {
        SecondaryButton(text: "Button", action: {
                    print("Button tapped")
                })
}
