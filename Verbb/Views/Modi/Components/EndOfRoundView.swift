import SwiftUI

struct EndOfRoundView: View {
    
    let actionOne: () async -> Void
    //let actionTwo: () -> Void go Home
    let totalCorrectlyAnswered: Int
    let totalNumberOfVerbs: Int
    var initialProgress: Double
    @Binding var showContinueView: Bool
    let playmode: Playmodi
  
    var body: some View {
        VStack(spacing: 10){
            
           Spacer()
            CircularProgressBar(
                numerator: totalCorrectlyAnswered,
                denominator: totalNumberOfVerbs,
                initialProgress: initialProgress)
                .frame(width: 200, height: 200)
                .padding(.bottom, 26)
               
            
            
            Text("correctly \(playmode == .translation ? "translated" : "conjugated") Verbs. Keep it up!")
                .font(.system(size: 20, weight: .bold))
                .multilineTextAlignment(.center)
                
            Spacer()

                Text("Continue playing")
                    .foregroundColor(.white)
                    .frame(width: custWidth, height: 54)
                    .background(Color.lilac)
                    .cornerRadius(50)
                    .shadow(color: Color.middleGray, radius: 6, x: -1, y: 3)
                    .onTapGesture {
                        Task {
                            await actionOne()
                        }
                    }
        }
        .padding(12)
        .transition(.move(edge: .trailing))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}


#Preview {
    EndOfRoundView(
        actionOne: {},
        totalCorrectlyAnswered: 2,
        totalNumberOfVerbs: 5,
        initialProgress: 0.3,
        showContinueView: .constant(false), playmode: .translation)
}
