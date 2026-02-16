import SwiftUI

struct CircularProgressBar: View {
    
    init(numerator: Int, denominator: Int, initialProgress: Double) {
        self.numerator = numerator
        self.denominator = denominator
        self.progress = initialProgress
        self._progress = State(initialValue: initialProgress)

        self.updatedProgress = Double(numerator) / Double(denominator) //'self' used before all stored properties are initialized
    
        
    }
    
    let numerator: Int
    let denominator: Int
    @State var progress: Double
    var updatedProgress: Double
    
    //FIXME: Remove
//    func calculateUpdatedProgress() -> Double {
//        return Double(numerator/denominator)
//    }
//'    func doo() {
//        print("updatedProgress: \(updatedProgress)")
//    }'
    
    var body: some View {
        ZStack{
            Circle()
                .stroke(lineWidth: 20)
                .foregroundStyle(Color.lightGray)
            
            Circle()
                .trim(from: 0.0, to: CGFloat(min(progress, 1.0)))
                .stroke(style: StrokeStyle(lineWidth: 20.0, lineCap: .round, lineJoin: .round))
                .foregroundStyle(Color.lilac)
                .rotationEffect(Angle(degrees: 270))
                .onAppear{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
                        withAnimation(.smooth(duration: 0.9)) {
                            progress = Double(updatedProgress)
                        }
                    }
                }
            
            Text("\(numerator) / \(denominator)")
                .font(.system(size: 50, weight: .semibold))
        }
    }
}

#Preview {
    CircularProgressBar(numerator: 2, denominator: 3, initialProgress: 0.1)
}

