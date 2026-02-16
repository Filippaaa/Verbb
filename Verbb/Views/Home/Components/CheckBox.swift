import SwiftUI

struct Checkbox: View {

   var isSelected: Bool
    
    var body: some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(isSelected ? Color.lilacTransparent : .white)
            .frame(width: 14, height: 14)
            .overlay(
                RoundedRectangle(cornerRadius: 2)
                    .stroke(isSelected ? Color.lilac : .black, lineWidth: isSelected ? 2 : 1)
            )
    }
}


