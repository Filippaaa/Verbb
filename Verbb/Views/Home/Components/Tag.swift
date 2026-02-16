import SwiftUI

struct Tag: View {

    var text: String
    let action: () -> Void
 
    var body: some View {
        HStack{
            Image(systemName: "xmark")
                .onTapGesture {
                    action()
                }
            Text(text)
                .fixedSize()
            
        }
        .padding()
        .background(Color.lightGray)
        .cornerRadius(30)
    }
}


#Preview {
    Tag(text: "andar", action: {})
}
