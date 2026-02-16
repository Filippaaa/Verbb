import SwiftUI

struct QuaternaryButton: View {

    var text: String
    @State var selected: Bool = false

    var body: some View {
        Text(text)
            .foregroundColor(.black)
            .frame(width: custWidth, height: 74)
            .background(selected ? Color.lilac.opacity(0.3): .white)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(selected ? Color.lilac : Color.lightGray, lineWidth: 3)
                    .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
            )
         
           
          
    }
}

