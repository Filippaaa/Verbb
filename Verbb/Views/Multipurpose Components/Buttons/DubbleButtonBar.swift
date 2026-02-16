import SwiftUI

struct DoubleButtonBar: View {

    let text1: String
    let text2: String
    let action1: () -> Void
    let action2: () -> Void
    let disabled: Bool

    var body: some View {
        HStack(spacing: 20){
            Text(text1)
                .foregroundColor(Color.lilac)
                .frame(width: smallButtonWidth, height: smallButtonHeight)
                .background(.white)
                .cornerRadius(30)
                .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
                .onTapGesture {
                    action1()
                }

            Text(text2)
                .foregroundColor(disabled ? Color.middleGray : .white)
                .frame(width: smallButtonWidth, height: smallButtonHeight)
                .background(disabled ? .white : Color.lilac)
                .cornerRadius(20)
                .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
                .onTapGesture {
                    action2()
                }
        }
    }
}


#Preview {
        DoubleButtonBar(text1: "Delete", text2: "Next", action1: {}, action2: {} , disabled: false)
}
