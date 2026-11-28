import SwiftUI

struct PrimaryButton: View {
    
    var text: String
    var action: () -> Void
    
    var body: some View {
        Text(text)
            .foregroundColor(.white)
            .frame(width: bigButtonWidth, height: smallButtonHeight)
            .background(Color.lilac)
            .cornerRadius(30)
            .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
            .onTapGesture { action() }
    }
}


#Preview {
    PrimaryButton(text: "Button",
                  action: {
                print("Button tapped")
            }
    )
}
