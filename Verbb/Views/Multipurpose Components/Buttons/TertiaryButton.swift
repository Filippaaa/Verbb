import SwiftUI

//FIXME: not used
struct TertiaryButton: View {

    var text: String
    
    var body: some View {
        Text(text)
            .foregroundColor(.white)
            .frame(width: custWidth, height: 74)
            .background(Color.lilac)
            .cornerRadius(10)
            .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
    }
}


#Preview {
        TertiaryButton(text: "Button")
}
