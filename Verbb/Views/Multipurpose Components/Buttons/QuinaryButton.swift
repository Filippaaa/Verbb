import SwiftUI

struct QuinaryButton: View {
    
    var text: String
    var disabled: Bool
    
    var body: some View {
        Text(text)
            .foregroundColor(disabled ? Color.middleGray : .white)
            .frame(width: smallButtonWidth, height: smallButtonHeight)
            .background(disabled ? .white : Color.lilac)
            .cornerRadius(20)
            .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
    }
}

#Preview {
    QuinaryButton(text: "Button", disabled: false)
}
