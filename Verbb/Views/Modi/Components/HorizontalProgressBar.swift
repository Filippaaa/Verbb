import SwiftUI

struct HorizontalProgressbar: View {
    
    var progress: CGFloat
    @Environment(\.dismiss) var dismiss
    @State private var animatedProgress: CGFloat = 0
    
    var body: some View {
     
        HStack(spacing: 12){
       
            Image(systemName: "xmark")
                .foregroundColor(.middleGray)
                .font(.system(size: 22, weight: .semibold))
                .onTapGesture {
                    dismiss()
                }
          
            ZStack(alignment: .leading){
                RoundedRectangle(cornerRadius: 10)
                    .frame(maxWidth: .infinity, maxHeight: 8)
                    .foregroundColor(.lightGray)
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: animatedProgress, height: 8)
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
