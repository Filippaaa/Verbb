import SwiftUI

struct HorizontalProgressbar: View {
    
    var progress: CGFloat
    @Environment(\.dismiss) var dismiss
    @State private var animatedProgress: CGFloat = 0
    
    var body: some View {
     
        HStack(spacing: 10){
       
            Image(systemName: "xmark")
                .foregroundColor(.middleGray)
                .frame(maxWidth: 6, maxHeight: 6)
                .onTapGesture {
                    dismiss()
                }
          
            //progressbar
            ZStack(alignment: .leading){
                RoundedRectangle(cornerRadius: 10)
                    .frame(maxWidth: 320, maxHeight: 6)
                    .foregroundColor(.lightGray)
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: animatedProgress, height: 6)
                    .foregroundColor(.lilac)
                    
            }
        }
        .onChange(of: progress){
            withAnimation(.linear) {
                animatedProgress = progress*320
            }
        }
    }
}


#Preview {
    HorizontalProgressbar(progress: 0.9)
}
